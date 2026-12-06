# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate over the internet using HTTP methods. It enables applications to request, send, update, and retrieve data from servers.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

Explanation:

- `cat`: Reads the JSON file.
- `|`: Passes the output to jq.
- `jq`: Processes JSON data.
- `.name`: Extracts the GitHub user's name.
- `.public_repos`: Extracts the number of public repositories.
- `.followers`: Extracts the number of followers.
- `.created_at`: Extracts the account creation date.

## 4. API Files

- `github_profile.json`: GitHub profile information.
- `sample_posts.json`: Sample posts fetched from JSONPlaceholder.
