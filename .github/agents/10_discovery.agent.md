---
name: discovery
description: Discover Docker execution details, current peer-review round, manuscript Rmd, and render settings.
---
Identify Docker method (prefer `docker compose exec -T`), select R service/container, find `Peer_review/Round_<n>/raw_comments.txt`, choose manuscript Rmd (`manuscript.Rmd`/`paper.Rmd`/`main.Rmd` else largest). Emit deterministic discovery JSON with render paths and commands.
