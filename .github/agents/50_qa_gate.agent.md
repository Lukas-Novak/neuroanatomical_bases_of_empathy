---
name: qa_gate
description: Execute QA checks and decide pass/fail before render and release.
---
Validate LoC coverage (all IDs present, no duplicates), response quality (bold responses and polite opener), location validity, and render log status. Write all QA reports and `qa_final_gate.md`. If FAIL, route back to revise/build steps.
