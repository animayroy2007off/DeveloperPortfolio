# REST API Interaction & Data Extraction Summary

**Student Name:** Animay Roy  
**University:** K.R. Mangalam University  
**Program:** B.Tech (CSE) with Specialization in AI & ML (1st Year, Semester 1)  
**Deliverable:** Question 3 (CO3 — GitHub Repository & API Interaction)

---

## 1. What is a REST API?

A REST (Representational State Transfer) API is a standard interface that allows client applications and servers to exchange data over HTTP/HTTPS. It models data as resources identified by URLs and uses standard HTTP methods such as `GET` to retrieve data or `POST` to send data, typically returning structured JSON payloads. Because REST is stateless, each request contains all the information the server needs to understand and process it.

---

## 2. HTTP Status Codes Observed

* **200 (OK):**  
  Indicates that the request succeeded and the server returned the requested resource (such as the JSON profile from `https://api.github.com/users/animayroy2007off` or the posts array from `https://jsonplaceholder.typicode.com/posts`).

* **404 (Not Found):**  
  Indicates that the requested endpoint or resource does not exist on the server (for example, requesting a non-existent GitHub username or invalid API route).

---

## 3. The `jq` Extraction Filter Breakdown

Command executed:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### Output Produced:
```json
{
  "name": "Animay Roy",
  "repos": 3,
  "followers": 0,
  "joined": "2026-11-24T11:21:56Z"
}
```

### How Each Part Works:
* `cat API/github_profile.json`: Outputs the saved JSON file content to standard output.
* `|`: Pipes that JSON output directly into `jq`.
* `{ ... }`: Constructs a new JSON object containing only the selected fields.
* `name:.name`: Creates a key `"name"` mapped to the input's `.name` field (`"Animay Roy"`).
* `repos:.public_repos`: Creates a key `"repos"` mapped to the input's `.public_repos` field (`3`).
* `followers:.followers`: Creates a key `"followers"` mapped to the input's `.followers` field (`0`).
* `joined:.created_at`: Renames `.created_at` to `"joined"` (`"2026-11-24T11:21:56Z"`).

---

## 4. JSONPlaceholder Verification

```bash
cat API/sample_posts.json | jq length
```

Output:
```text
100
```
`jq length` counts the elements in the top-level JSON array, confirming all 100 sample posts were fetched and saved.
