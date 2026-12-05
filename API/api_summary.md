# REST API & `jq` Interaction Summary

**Student Name:** Mahak Bisht  
**Roll Number:** 2601010222  
**Course:** CS Fundamentals & Career Pathways Lab (CSE103) — CO3  

---

## 1. What is a REST API?

A REST (Representational State Transfer) API is a standardized web interface that allows software applications to communicate over HTTP using predictable resource URLs and standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Each client request is stateless and receives a structured response—commonly formatted in JSON—containing the requested data along with an HTTP status code indicating the outcome. This makes it straightforward for scripts, browsers, and mobile apps to fetch and process live data from remote services.

---

## 2. HTTP Status Codes Observed

During API testing with `curl` and Python (`API/fetch_api.py`), two key HTTP status codes were observed:

- **`200 OK`:** Returned by `https://api.github.com/users/MahakBisht2408` and `https://jsonplaceholder.typicode.com/posts`. It indicates that the HTTP `GET` request succeeded and the server returned the requested JSON payload in the response body.
- **`404 Not Found`:** Returned when requesting a nonexistent resource (verified against `https://api.github.com/users/nonexistent_user_404_check_xyz`). It means the server is reachable and understood the request, but no resource exists at the specified endpoint URL.

---

## 3. `jq` Filter Breakdown

### Profile Field Extraction
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
- `{ ... }` — Constructs a new JSON object containing only the selected keys instead of printing the entire raw GitHub user payload.
- `name:.name` — Maps the output key `"name"` to the `.name` field (`"Mahak Bisht"`) from the root JSON object.
- `repos:.public_repos` — Renames `.public_repos` (`9`) to a concise `"repos"` key.
- `followers:.followers` — Extracts `.followers` (`0`) under the `"followers"` key.
- `joined:.created_at` — Renames the ISO-8601 account creation timestamp `.created_at` (`"2026-08-24T05:46:18Z"`) to `"joined"`.

### Array Length Check
```bash
cat API/sample_posts.json | jq length
```
- `length` — Counts the number of elements in the JSON array returned by JSONPlaceholder, printing `100`.

---

## 4. Python Automation Script (`API/fetch_api.py`)

`API/fetch_api.py` uses Python 3's standard library (`urllib.request` and `json`) to query both endpoints, validate HTTP `200` status codes, print a formatted console summary, and save the combined structured JSON to [`API/response.json`](response.json).
