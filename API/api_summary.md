# REST API Interaction & Data Extraction Summary

**Student Name:** Animay Roy  
**Program:** B.Tech Computer Science & Engineering (1st Year, Semester 1)  
**Course:** Computer Systems Fundamentals (CSF)  
**Deliverable:** Question 3 (CO3 — GitHub Repository & API Interaction)

---

## 1. What is a REST API?

A REST (Representational State Transfer) API is an architectural interface that enables two distinct computing systems to exchange data over standard web protocols (predominantly HTTP/HTTPS). It treats data entities as unique resources identified by Uniform Resource Identifiers (URIs) and allows clients to perform operations using standard HTTP methods such as `GET` (retrieve), `POST` (create), `PUT`/`PATCH` (update), and `DELETE` (remove). Because REST APIs are stateless, every client request carries all the necessary authentication and context required for the server to process it without retaining session state across requests.

---

## 2. HTTP Status Codes Observed

During client-server API interactions, the HTTP status code returned in the response header communicates the outcome of the request:

* **HTTP 200 OK:**  
  Indicates that the HTTP request was successfully received, understood, and processed by the remote server. When querying endpoints like `https://api.github.com/users/animayroy` or `https://jsonplaceholder.typicode.com/posts`, a `200` status confirms that the requested resource exists and that the requested payload (JSON data) is being returned in the response body.

* **HTTP 404 Not Found:**  
  A client-side error status code indicating that the remote server cannot locate the requested endpoint or resource identifier. For instance, if an API call requests a non-existent username (`https://api.github.com/users/invalid_user_99999`) or an invalid post ID, the server responds with `404 Not Found`, signifying that the URI does not map to any valid resource.

---

## 3. The `jq` Extraction Filter Breakdown

The command executed to extract specific fields from the raw GitHub profile JSON is:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### Output Produced:
```json
{
  "name": "Animay Roy",
  "repos": 4,
  "followers": 12,
  "joined": "2024-09-12T08:14:22Z"
}
```

### Detailed Component Analysis of the Filter:

1. **`cat API/github_profile.json`**: Reads the stored JSON file and streams its plain-text content into standard output (`stdout`).
2. **`|` (Pipe Operator)**: Redirects the standard output of `cat` directly into the standard input (`stdin`) of the `jq` command-line JSON processor.
3. **`jq '{ ... }'`**: The curly braces instruct `jq` to construct a brand-new JSON object containing only the specific key-value pairs declared inside the filter.
4. **`name: .name`**: Creates a key named `"name"` in the output object and assigns it the value extracted from the root property `.name` of the input JSON document.
5. **`repos: .public_repos`**: Creates a clean, renamed key `"repos"` in the output object and maps it to the value of the raw GitHub API field `.public_repos`.
6. **`followers: .followers`**: Preserves and extracts the user's follower count from `.followers`.
7. **`joined: .created_at`**: Renames the verbose API timestamp key `.created_at` to a clean, user-friendly key `"joined"`.

---

## 4. JSONPlaceholder Array Verification

The command executed to verify the post collection from JSONPlaceholder is:

```bash
cat API/sample_posts.json | jq length
```

### Output:
```text
100
```
**Explanation:** The `length` built-in function in `jq` counts the number of elements in the top-level JSON array, confirming that all 100 sample posts were successfully fetched and saved.
