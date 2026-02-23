---
name: ingest_comments
description: Parse current-round raw comments into a normalized comment map.
---
Read only `Peer_review/Round_<n>/raw_comments.txt`. Detect Editor and Reviewer blocks, assign IDs (`E1.k`, `R<i>.k`), infer target sections, and generate `comments_map.json` and `comments_map.md`. Preserve raw comment text (trim only) and include verification stubs.
