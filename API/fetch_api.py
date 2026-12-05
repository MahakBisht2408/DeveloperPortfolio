#!/usr/bin/env python3
"""
fetch_api.py — REST API Client for DeveloperPortfolio (Q3 - CO3)

Author     : Mahak Bisht (Roll No: 2601010222)
University : K.R. Mangalam University (School of Engineering and Technology)

Fetches live JSON data from the GitHub Users REST API and JSONPlaceholder
public posts API using Python's standard library (urllib.request), prints a
clean console summary, and writes formatted JSON output to API/response.json.
"""

from __future__ import annotations

import json
import sys
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path
from typing import Any


GITHUB_USER = "MahakBisht2408"
GITHUB_API_URL = f"https://api.github.com/users/{GITHUB_USER}"
POSTS_API_URL = "https://jsonplaceholder.typicode.com/posts"
API_DIR = Path(__file__).resolve().parent
GITHUB_OUTPUT_PATH = API_DIR / "github_profile.json"
POSTS_OUTPUT_PATH = API_DIR / "sample_posts.json"
OUTPUT_PATH = API_DIR / "response.json"


def fetch_json(url: str) -> tuple[int, Any]:
    """Fetch JSON data from a URL and return (http_status_code, parsed_json)."""
    request = urllib.request.Request(
        url,
        headers={
            "User-Agent": "DeveloperPortfolio-CSE103-Client/1.0",
            "Accept": "application/vnd.github+json, application/json",
        },
    )
    try:
        with urllib.request.urlopen(request, timeout=15) as response:
            status_code = response.status
            payload = json.loads(response.read().decode("utf-8"))
            return status_code, payload
    except urllib.error.HTTPError as err:
        raise RuntimeError(f"HTTP {err.code} fetching {url}: {err.reason}") from err
    except urllib.error.URLError as err:
        raise RuntimeError(f"Network error fetching {url}: {err.reason}") from err


def main() -> int:
    """Fetch live API data, print console summary, and write response.json."""
    gh_status, gh_data = fetch_json(GITHUB_API_URL)
    posts_status, posts_data = fetch_json(POSTS_API_URL)

    extracted_profile = {
        "name": gh_data.get("name"),
        "login": gh_data.get("login"),
        "bio": gh_data.get("bio"),
        "location": gh_data.get("location"),
        "public_repos": gh_data.get("public_repos"),
        "followers": gh_data.get("followers"),
        "following": gh_data.get("following"),
        "created_at": gh_data.get("created_at"),
        "html_url": gh_data.get("html_url"),
    }

    sample_posts = [
        {"id": post["id"], "userId": post["userId"], "title": post["title"]}
        for post in posts_data[:3]
    ]

    result = {
        "fetched_at_utc": datetime.now(timezone.utc).isoformat(),
        "student": {
            "name": "Mahak Bisht",
            "roll_number": "2601010222",
            "university": "K.R. Mangalam University",
        },
        "github_api": {
            "endpoint": GITHUB_API_URL,
            "http_status": gh_status,
            "profile": extracted_profile,
        },
        "jsonplaceholder_api": {
            "endpoint": POSTS_API_URL,
            "http_status": posts_status,
            "total_posts": len(posts_data),
            "sample_posts": sample_posts,
        },
    }

    if gh_data is not None:
        GITHUB_OUTPUT_PATH.write_text(json.dumps(gh_data, indent=2) + "\n", encoding="utf-8")
    if posts_data is not None:
        POSTS_OUTPUT_PATH.write_text(json.dumps(posts_data, indent=2) + "\n", encoding="utf-8")
    OUTPUT_PATH.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")

    print("=" * 68)
    print("REST API SUMMARY | DeveloperPortfolio (Q3 - CO3)")
    print("=" * 68)
    print(f"GitHub Endpoint   : {GITHUB_API_URL} [HTTP {gh_status}]")
    print(f"  Name            : {extracted_profile['name']}")
    print(f"  Username        : {extracted_profile['login']}")
    print(f"  Public Repos    : {extracted_profile['public_repos']}")
    print(f"  Followers       : {extracted_profile['followers']}")
    print(f"  Account Joined  : {extracted_profile['created_at']}")
    print(f"  Profile URL     : {extracted_profile['html_url']}")
    print("-" * 68)
    print(f"Posts Endpoint    : {POSTS_API_URL} [HTTP {posts_status}]")
    print(f"  Total Posts     : {len(posts_data)}")
    print("  First 3 Titles  :")
    for post in sample_posts:
        print(f"    - [{post['id']}] {post['title']}")
    print("-" * 68)
    print(f"Saved formatted JSON response to: {OUTPUT_PATH}")
    print("=" * 68)
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except RuntimeError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        raise SystemExit(1)
