# Peer Review Guardrails

## Execution
- Run all R execution and rendering inside Docker only (`docker compose exec -T ...` preferred, else `docker exec ...`).
- Use repository helper wrappers when available (e.g., container exec scripts).

## Input Convention
- Current round is highest `Peer_review/Round_<n>/` containing `raw_comments.txt`.
- Authoritative comment source is `Peer_review/Round_<n>/raw_comments.txt` only.
- Older rounds are history/context only, not active input content.

## Canonical Response Artifact
- Canonical response file is `Peer_review/Round_<n>/List_of_Changes.md`.
- ID format must be deterministic: Editor `E1.k`, Reviewer `R<i>.k`.
- Responses must appear as `**Response:** **...**` (full response text bold).
- Group comments by section in fixed order:
  1. Abstract
  2. Introduction / Background
  3. Methods
  4. Results
  5. Discussion
  6. Conclusion
  7. References / Supplementary
  8. General
- For applied manuscript changes, include italic evidence quotes with bold verbatim excerpt.

## Render and Review Loop
- Required loop: render GitHub MD -> review rendered MD -> fix -> repeat until no substantive concerns or max cycles reached.
- After MD review passes, render final DOCX in Docker.
- Keep all outputs/logs/state under `Peer_review/Round_<n>/`.
