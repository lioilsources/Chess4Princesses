#!/usr/bin/env python3
"""Puts a TestFlight build into App Store review, replacing a version that is waiting there.

  python3 tool/asc_submit_review.py 1.0.10 10   # env APP_STORE_CONNECT_API_KEY_PATH (fastlane api_key json)
  --dry-run  only prints the current state

Steps: cancel an open review submission, wait until the version is editable, rename it to the
new version string, attach the build and submit it again. Run from CI (store-submit-ios.yml).
"""
import importlib.util, sys, time
from pathlib import Path

spec = importlib.util.spec_from_file_location("u", Path(__file__).with_name("upload_store_screenshots.py"))
u = importlib.util.module_from_spec(spec)
spec.loader.exec_module(u)
asc = u.asc

OPEN_SUBMISSION = {"READY_FOR_REVIEW", "WAITING_FOR_REVIEW", "IN_REVIEW", "UNRESOLVED_ISSUES"}
LIVE = {"READY_FOR_SALE", "REPLACED_WITH_NEW_VERSION", "REMOVED_FROM_SALE", "DEVELOPER_REMOVED_FROM_SALE"}


def set_release_notes(vid):
    """A new version needs "What's New" in every locale; take it from fastlane metadata."""
    for loc in asc(f"/v1/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50")["data"]:
        locale = loc["attributes"]["locale"]
        f = u.META / "ios" / locale / "release_notes.txt"
        if not f.exists():
            f = u.META / "ios" / "en-US" / "release_notes.txt"
        asc(f"/v1/appStoreVersionLocalizations/{loc['id']}", "PATCH", {"data": {
            "type": "appStoreVersionLocalizations", "id": loc["id"],
            "attributes": {"whatsNew": f.read_text().strip()[:4000]}}})
        print(f"  whatsNew {locale}")


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if len(args) != 2:
        raise SystemExit(__doc__)
    version, build = args
    dry = "--dry-run" in sys.argv

    app = asc(f"/v1/apps?filter[bundleId]={u.BUNDLE}")["data"][0]["id"]
    builds = asc(f"/v1/builds?filter[app]={app}&filter[version]={build}&filter[preReleaseVersion.platform]=IOS")["data"]
    if not builds:
        raise SystemExit(f"build {build} not found")
    b = builds[0]
    print(f"build {build}: {b['attributes']['processingState']}")
    if b["attributes"]["processingState"] != "VALID":
        raise SystemExit("build is not processed yet")

    pending = [v for v in asc(f"/v1/apps/{app}/appStoreVersions?filter[platform]=IOS&limit=20")["data"]
               if v["attributes"]["appStoreState"] not in LIVE]
    if not pending:
        print(f"no version in preparation or review, creating {version}")
        if dry:
            return
        v = asc("/v1/appStoreVersions", "POST", {"data": {
            "type": "appStoreVersions", "attributes": {"platform": "IOS", "versionString": version},
            "relationships": {"app": {"data": {"type": "apps", "id": app}}}}})["data"]
        set_release_notes(v["id"])
    else:
        v = pending[0]
    vid = v["id"]
    print(f"version {v['attributes']['versionString']}: {v['attributes']['appStoreState']}")
    subs = [s for s in asc(f"/v1/reviewSubmissions?filter[app]={app}&filter[platform]=IOS&limit=20")["data"]
            if s["attributes"]["state"] in OPEN_SUBMISSION]
    print("open submissions:", [s["attributes"]["state"] for s in subs])
    if dry:
        return

    for s in subs:
        if s["attributes"]["state"] == "READY_FOR_REVIEW":
            continue
        asc(f"/v1/reviewSubmissions/{s['id']}", "PATCH",
            {"data": {"type": "reviewSubmissions", "id": s["id"], "attributes": {"canceled": True}}})
        print("canceled", s["id"])
    for _ in range(60):
        state = asc(f"/v1/appStoreVersions/{vid}")["data"]["attributes"]["appStoreState"]
        if state in u.EDITABLE:
            break
        time.sleep(10)
    else:
        raise SystemExit(f"version did not become editable: {state}")

    asc(f"/v1/appStoreVersions/{vid}", "PATCH",
        {"data": {"type": "appStoreVersions", "id": vid, "attributes": {"versionString": version}}})
    asc(f"/v1/appStoreVersions/{vid}/relationships/build", "PATCH", {"data": {"type": "builds", "id": b["id"]}})
    print(f"version {version} now uses build {build}")

    sub = next((s for s in subs if s["attributes"]["state"] == "READY_FOR_REVIEW"), None)
    if sub is None:
        time.sleep(5)
        sub = asc("/v1/reviewSubmissions", "POST", {"data": {
            "type": "reviewSubmissions", "attributes": {"platform": "IOS"},
            "relationships": {"app": {"data": {"type": "apps", "id": app}}}}})["data"]
        asc("/v1/reviewSubmissionItems", "POST", {"data": {"type": "reviewSubmissionItems", "relationships": {
            "reviewSubmission": {"data": {"type": "reviewSubmissions", "id": sub["id"]}},
            "appStoreVersion": {"data": {"type": "appStoreVersions", "id": vid}}}}})
    r = asc(f"/v1/reviewSubmissions/{sub['id']}", "PATCH",
            {"data": {"type": "reviewSubmissions", "id": sub["id"], "attributes": {"submitted": True}}})["data"]
    state = asc(f"/v1/appStoreVersions/{vid}")["data"]["attributes"]["appStoreState"]
    print(f"submission {r['attributes']['state']}, version {state}")


if __name__ == "__main__":
    main()
