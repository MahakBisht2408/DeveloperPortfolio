# REST API Summary & Analysis (Q3 — CO3)

## What Is a REST API?
A **REST (Representational State Transfer) API** is a standardized web architectural interface that enables client applications to communicate with servers over **HTTP/HTTPS** using stateless requests (`GET`, `POST`, `PUT`, `DELETE`) and lightweight structured payloads such as **JSON**. Each resource is addressed via a uniform URL endpoint and returns both a payload and an HTTP status code indicating the outcome.

## Live Endpoint Verification & HTTP Status Codes
Verified against live endpoints using `curl` and `API/fetch_api.py`:

| Endpoint | HTTP Method | Status Code | Meaning & Verified Outcome |
|---|---|---|---|
| `https://api.github.com/users/MahakBisht2408` | `GET` | `200 OK` | Successfully retrieved Mahak Bisht's GitHub profile JSON (`API/github_profile.json`) |
| `https://jsonplaceholder.typicode.com/posts` | `GET` | `200 OK` | Successfully retrieved 100 sample post objects (`API/sample_posts.json`) |
| `https://api.github.com/users/nonexistent_user_mahak_999999` | `GET` | `404 Not Found` | Confirmed standard error response when requesting a nonexistent GitHub username |

### `curl` Verification Commands
```bash
curl -s -o /dev/null -w "valid:%{http_code}\n" https://api.github.com/users/MahakBisht2408
# valid:200

curl -s -o /dev/null -w "posts:%{http_code}\n" https://jsonplaceholder.typicode.com/posts
# posts:200

curl -s -o /dev/null -w "invalid:%{http_code}\n" https://api.github.com/users/nonexistent_user_mahak_999999
# invalid:404
```

## Profile Field Extraction (`jq`)
To extract concise summary fields from `API/github_profile.json`:

```bash
cat API/github_profile.json | jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'
```

**Verified `jq` Output:**
```json
{
  "name": "Mahak Bisht",
  "repos": 9,
  "followers": 0,
  "joined": "2026-08-24T05:46:18Z"
}
```

## Automated Python Fetcher (`API/fetch_api.py`)
`API/fetch_api.py` uses Python's standard `urllib.request` and `json` modules to query both endpoints, validate HTTP `200` responses, save formatted JSON files (`API/github_profile.json`, `API/sample_posts.json`, and combined `API/response.json`), and print a console summary.
