# halo-bugs

Every bug in Halo, in one place.

## Filing a bug

See [CONTRIBUTING.md](CONTRIBUTING.md) for the details. **Security or privacy problems don't go here**: report them privately (see CONTRIBUTING.md).


Open an issue here and label it `bug`. One bug per issue. Write:

- **What happened**: what you saw, and what you expected instead.
- **Steps**: how to make it happen again. Say if you could not.
- **Build**: the Halo build number (for example 1466) and macOS version.
- **Cause**: only if you know it. Mark a guess as a guess.
- A screenshot or recording, if it shows something words don't.

Bugs found before 2026-12-21 (#1–#874) are in `songjiun10-collab/Halo`. They stay there; new ones go here.

## Discord

Opening or closing a `bug` issue, in this repo or in `songjiun10-collab/Halo`, posts one line to the Discord bug channel:

| Event | Message |
|---|---|
| Opened | 🐞 New bug |
| Closed as completed | ✅ Fixed |
| Closed as not planned | ⚪ Closed |

Close an issue as **completed** only when the fix is in a build. Otherwise close it as **not planned**.

The site worker (`halo.oxyism.com/api/github/issues`) does the posting. It reads only requests GitHub signed. The Discord address is a Cloudflare secret, never in code.

## D1

The live list is the `bugs` table in the `halo-founding` D1 database (same fields as below, plus `updated`). The webhook writes it on every change to an issue: opened, edited, labelled, closed, reopened. An issue that loses its `bug` label, or is deleted, leaves the table.

```sh
npx wrangler d1 execute halo-founding --remote --command "SELECT number, title FROM bugs WHERE status = 'open' ORDER BY created DESC"
```

## The list

| File | What's in it |
|---|---|
| `bugs.json` | Every bug from both repos except security ones, newest first, with its body |
| `bugs.csv` | The same without bodies, for a spreadsheet |

Fields: `repo`, `number`, `title`, `status` (`open`, `fixed`, or `closed` without a fix), `labels`, `created`, `closed`, `url`, and in the JSON `body`.

The files are a snapshot. They don't change when an issue does; D1 does. To refresh them, run this and commit the result:

```sh
tools/export-bugs.sh
```

It needs `gh` (signed in) and `jq`.

## License

Apache License 2.0. See [LICENSE](LICENSE).
