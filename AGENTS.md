# KennedyJohnson (GitHub profile README)

`README.md` is shown on https://github.com/KennedyJohnson. It is a short intro plus one bullet per project.

## Commands
- Checks (also CI): `cd ~/Documents/Github/KennedyJohnson && bash scripts/check.sh` — checks links and project-bullet format, and runs the portfolio's offline profile-sync check when that repo sits next to this one.

## Rules
- Keep it in sync with the portfolio site (`~/Documents/Github/KennedyJohnson.github.io/docs/index.html`): same project names, same order, same headline numbers. When a project is added, renamed or its metrics change, update both.
- Every number must match the project's own README or live site. Check it there; don't round or invent.
- Each bullet: bold repo link, one or two plain sentences on what it does and the key result, then the live-site link in parentheses.
- No build step. Check the render on GitHub after pushing.
- The social media data story (Fourteen Years of Being Fed) is on the portfolio but deliberately NOT in this README (privacy). Don't add it.

Done when: `bash scripts/check.sh` passes and changed bullets match the portfolio's project names, order and numbers.
