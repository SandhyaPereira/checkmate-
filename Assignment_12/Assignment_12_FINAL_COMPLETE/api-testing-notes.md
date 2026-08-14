# API Testing Notes
GET /posts/1: expect HTTP 200 and JSON containing id, title, body, userId.
POST /posts: send title/body/userId; expect HTTP 201 and simulated created response.
API: defined interface for software-to-software requests.
Web service: API exposed over network/web protocols.
JSONPlaceholder simulates writes and does not permanently persist them.
