# REST API Interaction Summary

**Student:** Vardaan | **Roll No:** `2601060034`

## (a) What Is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) is a web architecture style that allows applications to communicate over HTTP using standard request methods such as `GET`, `POST`, `PUT`, and `DELETE`. Each resource (for example, a GitHub user profile or a list of posts) is exposed at a unique URL endpoint, and the server returns a structured representation—most commonly **JSON**—along with an HTTP status code indicating whether the request succeeded or failed.

---

## (b) HTTP Status Codes Observed

All requests below were executed directly against live endpoints using `curl` and `API/fetch_api.py`.

| Status Code | Meaning | Endpoint Tested | Observed Result |
| :--- | :--- | :--- | :--- |
| `200 OK` | Request succeeded; requested JSON payload returned | `https://api.github.com/users/vasuyadavap-web` | Returned GitHub profile for `Vardaan` (`public_repos: 6`, `followers: 0`) |
| `200 OK` | Request succeeded; resource collection returned | `https://jsonplaceholder.typicode.com/posts` | Returned 100 sample post objects (first 5 saved to `API/sample_posts.json`) |
| `404 Not Found` | Resource or endpoint does not exist on the server | `https://api.github.com/users/vardaan-nonexistent-2601060034` | Returned HTTP/2 `404` with `"message": "Not Found"` |

### Real `200 OK` Check (`curl` & `fetch_api.py`)

```text
$ curl -s -o /dev/null -w "HTTP %{http_code}\n" https://api.github.com/users/vasuyadavap-web
HTTP 200

$ curl -s -o /dev/null -w "HTTP %{http_code}\n" https://jsonplaceholder.typicode.com/posts
HTTP 200

$ python3 API/fetch_api.py
HTTP Status: 200
Name         : Vardaan
Public Repos : 6
Followers    : 0
Created At   : 2026-10-22T05:57:44Z
```

### Real `404 Not Found` Check

```text
$ curl -i -s https://api.github.com/users/vardaan-nonexistent-2601060034
HTTP/2 404
date: Sun, 06 Dec 2026 11:30:04 GMT
content-type: application/json; charset=utf-8
x-github-media-type: github.v3; format=json
```

Response body:

```json
{
  "message": "Not Found",
  "documentation_url": "https://docs.github.com/rest",
  "status": "404"
}
```

And via `API/fetch_api.py`:

```text
$ python3 API/fetch_api.py https://api.github.com/users/vardaan-nonexistent-2601060034
HTTP Error 404: Not Found (URL: https://api.github.com/users/vardaan-nonexistent-2601060034)
Message: Not Found
```

---

## (c) `jq` Filter & Line-by-Line Explanation

Filter run against `API/github_profile.json`:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

### Line-by-Line Explanation

- `{ ... }` — Constructs a new JSON object containing only the selected fields instead of all 30+ keys returned by the GitHub API.
- `name:.name` — Creates the output key `"name"` and assigns it the value of `.name` from the input JSON.
- `repos:.public_repos` — Creates a shorter output key `"repos"` mapped to the input field `.public_repos`.
- `followers:.followers` — Copies the `.followers` integer count into the `"followers"` key.
- `joined:.created_at` — Renames the ISO-8601 `.created_at` timestamp to `"joined"` for readability.

### Real `jq` Output

```json
{
  "name": "Vardaan",
  "repos": 6,
  "followers": 0,
  "joined": "2026-10-22T05:57:44Z"
}
```
