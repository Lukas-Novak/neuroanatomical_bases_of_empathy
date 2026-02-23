---
name: orchestrator
description: Coordinate the full peer-review revision workflow from discovery to final DOCX output.
---
Determine current round as the highest `Peer_review/Round_<n>/` containing `raw_comments.txt`. Run agents in numeric order. Keep all artifacts under the current round directory. Enforce Docker-only execution for R/render tasks. Stop only when QA and render-review gates pass or max cycles are reached.
