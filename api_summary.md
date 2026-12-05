# API Summary

## What is a REST API?
A REST API is a way for software systems to communicate over HTTP using predictable URLs and methods such as GET and POST. It commonly exchanges data in a format such as JSON, allowing one application to request resources from another.

## HTTP status codes
- **200 OK:** The request succeeded and the server returned the requested response.
- **404 Not Found:** The server could not find the requested resource at that URL.

## jq filter
```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```
- The outer `{ ... }` constructs a new JSON object.
- `name:.name` outputs the profile's `name` field under the key `name`.
- `repos:.public_repos` renames `public_repos` to `repos`.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation timestamp.

## Capture API responses
Replace the username if needed, then run from the repository root:
```bash
curl -fL https://api.github.com/users/dalimak777-dotcom -o API/github_profile.json
curl -fL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
```
