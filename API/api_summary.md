# API Summary

## What is a REST API?
A REST API lets one program request data from another over HTTP. You send a request to a URL, and the server replies with data, usually JSON. For example, api.github.com/users/dalimak777-dotcom returns my GitHub profile details.

(Reword this in your own words before you submit.)

## HTTP status codes observed
- **200 OK**: the request worked and the server returned the data.
- **404 Not Found**: the URL or resource does not exist, for example a username that is not on GitHub.

## jq filter used
```
cat API/github_profile.json | jq "{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}"
```
- `cat ... |` sends the JSON file into jq.
- `{ ... }` builds a new JSON object with only the fields I want.
- `name:.name` takes the name field and keeps the key name.
- `repos:.public_repos` takes public_repos and renames it repos.
- `followers:.followers` takes the follower count.
- `joined:.created_at` takes the account creation date and renames it joined.

`jq length` on sample_posts.json counts the items in the top-level array (100 posts).
