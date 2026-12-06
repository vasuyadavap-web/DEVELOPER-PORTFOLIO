#!/usr/bin/env python3
"""Fetch GitHub user profile data using only the Python 3 standard library."""

import json
import sys
import urllib.error
import urllib.request

DEFAULT_URL = "https://api.github.com/users/vasuyadavap-web"


def fetch_github_profile(url: str) -> dict:
    """Request JSON data from the given API endpoint and handle HTTP/URL errors."""
    req = urllib.request.Request(
        url,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "DeveloperPortfolio-Vardaan-2601060034",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=15) as response:
            status = response.status
            body = response.read().decode("utf-8")
            print(f"HTTP Status: {status}")
            return json.loads(body)
    except urllib.error.HTTPError as err:
        print(f"HTTP Error {err.code}: {err.reason} (URL: {url})")
        err_body = err.read().decode("utf-8", errors="replace")
        if err_body:
            try:
                parsed = json.loads(err_body)
                print(f"Message: {parsed.get('message', err_body)}")
            except json.JSONDecodeError:
                print(err_body)
        sys.exit(1)
    except urllib.error.URLError as err:
        print(f"Network Error: {err.reason}")
        sys.exit(1)


def main() -> None:
    """Entry point: fetch and display key GitHub profile fields."""
    target_url = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_URL
    data = fetch_github_profile(target_url)

    print(f"Name         : {data.get('name')}")
    print(f"Public Repos : {data.get('public_repos')}")
    print(f"Followers    : {data.get('followers')}")
    print(f"Created At   : {data.get('created_at')}")


if __name__ == "__main__":
    main()
