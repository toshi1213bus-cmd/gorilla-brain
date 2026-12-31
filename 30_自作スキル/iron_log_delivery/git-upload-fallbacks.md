# Git upload fallbacks and undo

Open this file only when the normal `~/deliver.sh` route cannot run, when duplicate download names appear, or when undoing a delivered version. The normal route and the file-deletion case stay in `SKILL.md`.

## Manual route when deliver.sh, the link or wget fails

- Fall back to the manual route, one single-line command per code block because pasting multiple lines into the Acode terminal drops the newlines and merges them into one broken line: `cd ~/iron-log && git pull`, then `cd ~/iron-log && wget -O deliver.zip "<link>" && unzip -o deliver.zip && rm deliver.zip`, then `git status` as its own separate line so the check gate cannot be skipped, then `git add <explicit file names>`, `git commit -m "vXXX <summary>"` and `git push` as separate pastes.

- If downloading files individually is the only route left, the user opens each in the Acode editor and saves it into TERMINAL PUBLIC → iron-log under the exact delivered name, and the duplicate-name warning below applies to that fallback only.

- A link failure such as a 429 blocks that attempt only: offer the one-line `deliver.sh` route again on the next delivery instead of settling into per-file handovers, and do not send the zip as a chat attachment expecting Acode to open it or the terminal to see the phone Download folder, because neither worked on the device.

## Duplicate download names (fallback only, v217/v218)

- Android renames repeats to `theme (6).css` style names, and saving under that name does not overwrite the original, so status shows Untracked instead of the expected `modified:` lines for exactly the delivered files.

- Before downloading, remind them to delete old delivered names and `(数字)` variants from Download only; those are transport copies, real files live in TERMINAL PUBLIC/iron-log and GitHub, and deleting there deletes the app. A clean Download folder gives exact delivered names.

- Recovery is `mv "theme (6).css" theme.css` in the terminal, one line per file, then re-check status. Never write `git add.` with no space.

## Undoing a delivered version

- Give the one-liner `git revert --no-edit <commit>` then `git push` when the user asks; history is kept.

- Across many versions, do not revert repeatedly: deliver the old file set as a new commit ("v229: v217の状態に戻した" style) under a new sw.js version, never reuse the old, or phone cache mixes them; intervening history stays recoverable.

- A code revert leaves stored records readable because the data format is frozen to added keys only. A revert that crosses a storage migration needs its own check before it is offered.
