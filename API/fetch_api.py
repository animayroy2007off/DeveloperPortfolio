#!/usr/bin/env python3
"""
Script: fetch_api.py
Author: Animay Roy
Program: 1st Year, Semester 1 (K.R. Mangalam University)
Description: Fetches GitHub user profile and JSONPlaceholder posts using requests,
             saves JSON responses, and prints extracted summary fields.
"""

import json
import os
import requests

GITHUB_USERNAME = "animayroy2007off"
GITHUB_API_URL = f"https://api.github.com/users/{GITHUB_USERNAME}"
POSTS_API_URL = "https://jsonplaceholder.typicode.com/posts"

BASE_DIR = os.path.dirname(os.path.abspath(__file__))


def main():
    # 1. Fetch GitHub Profile (Task B1 & B2)
    gh_resp = requests.get(GITHUB_API_URL, timeout=10)
    print(f"GitHub API Status: {gh_resp.status_code}")

    if gh_resp.status_code == 200:
        gh_data = gh_resp.json()
        with open(os.path.join(BASE_DIR, "github_profile.json"), "w", encoding="utf-8") as f:
            json.dump(gh_data, f, indent=2)

        filtered = {
            "name": gh_data.get("name"),
            "repos": gh_data.get("public_repos"),
            "followers": gh_data.get("followers"),
            "joined": gh_data.get("created_at"),
        }
        print("Extracted GitHub Fields:")
        print(json.dumps(filtered, indent=2))

    # 2. Fetch JSONPlaceholder Posts (Task B3)
    posts_resp = requests.get(POSTS_API_URL, timeout=10)
    print(f"\nJSONPlaceholder API Status: {posts_resp.status_code}")

    if posts_resp.status_code == 200:
        posts_data = posts_resp.json()
        with open(os.path.join(BASE_DIR, "sample_posts.json"), "w", encoding="utf-8") as f:
            json.dump(posts_data, f, indent=2)
        print(f"Total posts fetched: {len(posts_data)}")


if __name__ == "__main__":
    main()
