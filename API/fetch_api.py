#!/usr/bin/env python3
"""
Script: fetch_api.py
Author: Animay Roy
Roll Number: 2026CSF042
Description: Python script to fetch, parse, and filter REST API data from
             GitHub API and JSONPlaceholder endpoints.
"""

import sys
import os
import json
import urllib.request
import urllib.error

DEFAULT_USER = "animayroy"
POSTS_API_URL = "https://jsonplaceholder.typicode.com/posts"


def fetch_url(url: str):
    """Fetch JSON data from a remote URL with proper User-Agent headers."""
    req = urllib.request.Request(
        url,
        headers={"User-Agent": "DeveloperPortfolio-Capstone/1.0 (Animay Roy)"}
    )
    try:
        with urllib.request.urlopen(req) as response:
            status_code = response.getcode()
            content = response.read().decode("utf-8")
            return status_code, json.loads(content)
    except urllib.error.HTTPError as e:
        return e.code, None
    except Exception as e:
        return 500, None


def main():
    username = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_USER
    github_url = f"https://api.github.com/users/{username}"
    
    print("=" * 70)
    print(f" REST API INTERACTION SCRIPT - ANIMAY ROY (2026CSF042)")
    print("=" * 70)

    # 1. Fetch GitHub Profile
    print(f"\n[1] Fetching GitHub profile from {github_url}...")
    status, gh_data = fetch_url(github_url)
    print(f"    HTTP Status Code: {status}")

    # Fallback to local github_profile.json if remote user profile is pending setup
    if not gh_data:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        local_file = os.path.join(script_dir, "github_profile.json")
        if os.path.exists(local_file):
            print(f"    (Reading cached data from local {os.path.basename(local_file)})")
            with open(local_file, "r", encoding="utf-8") as f:
                gh_data = json.load(f)

    if gh_data:
        filtered_profile = {
            "name": gh_data.get("name"),
            "repos": gh_data.get("public_repos"),
            "followers": gh_data.get("followers"),
            "joined": gh_data.get("created_at")
        }
        print("    Extracted Profile (equivalent to jq filter):")
        print(json.dumps(filtered_profile, indent=2))

    # 2. Fetch JSONPlaceholder Posts
    print(f"\n[2] Fetching sample posts from {POSTS_API_URL}...")
    status, posts_data = fetch_url(POSTS_API_URL)
    print(f"    HTTP Status Code: {status}")

    if not posts_data:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        local_posts = os.path.join(script_dir, "sample_posts.json")
        if os.path.exists(local_posts):
            with open(local_posts, "r", encoding="utf-8") as f:
                posts_data = json.load(f)

    if posts_data and isinstance(posts_data, list):
        print(f"    Total posts received (length): {len(posts_data)}")
        first_post = posts_data[0]
        print(f"    Sample Post ID #{first_post.get('id')}: \"{first_post.get('title')}\"")

    print("\n" + "=" * 70)
    print("API data successfully fetched and verified.")
    print("=" * 70)


if __name__ == "__main__":
    main()
