# PullMark

**A native macOS app for people who think in rendered Markdown — for reading docs locally, and for reviewing documentation-heavy pull requests.**

**[pullmark.app](https://pullmark.app)** · [Download](https://github.com/jedijashwa/pullmark/releases/latest/download/PullMark.dmg) · [Releases](https://github.com/jedijashwa/pullmark/releases)

![PullMark rendering an agent-written design spec with three margin notes from the reviewer, shown as signed cards anchored to the passages they challenge, in a window whose sidebar shows local files, a git folder location, and a pull request](https://pullmark.app/img/app-notes.png)

## Why PullMark exists

More and more of what flows through pull requests isn't code — it's *documents*: design docs, decision records, agent and skill definitions, runbooks, READMEs. Reviewing those as walls of `+`/`-` source lines is the wrong altitude. A document is meant to be read the way readers will see it: formatted, with tables as tables and diagrams as diagrams. If you're a visual reader, a source diff of prose actively hides what changed.

PullMark shows Markdown changes as **rendered diffs** — formatted output with just the changed words highlighted — and lets you comment, suggest, and submit a review right there. It authenticates with the GitHub credentials already on your system, so private and organization repos just work.

![PullMark's pull-request overview showing the review decision, reviewer verdicts, a checks capsule, and the conversation as a rendered timeline](https://pullmark.app/img/app-pr.png)

And not every document belongs in a pull request. Agents write serious Markdown now — plans, specs, research write-ups — and a working draft needs feedback before it deserves a commit. **Margin notes** put that feedback in the file itself: read the draft rendered, leave signed notes anchored to the exact blocks, and tell your agent to *"address my notes."* The notes are ordinary HTML comments that stay out of the rendered Markdown, so the agent reads each one where you left it — no commit, no paste-back, no PR. On a long review the notes wait for you: revise or delete earlier ones as the document teaches you more, and nothing reaches the agent until the whole pass agrees with itself. [pullmark.app/uses/agents](https://pullmark.app/uses/agents/) walks the whole loop.

**PullMark is deliberately not a full review client.** It shows only the Markdown files in a PR; for the code parts of a change, your usual review tools remain the right place. Think of it as the reading room next to the workshop.

## Features

- **Local Markdown viewing** — open files or whole folders; folders appear as closeable roots with a live file tree (folders first, single-child chains compressed, new files appear as they land on disk), and files re-render automatically when they change. Relative images render, relative links to other Markdown files open in-app, heading anchors (`#section` links) jump within the page, and external links open in your browser — with a status pill previewing every link destination on hover.
- **GitHub-flavored rendering** — tables (with alignment), task lists, nested/numbered lists, strikethrough, footnotes, alerts/callouts (`> [!NOTE]`), syntax-highlighted code blocks, and Mermaid diagrams. The full construct list is exercised by [docs/kitchen-sink.md](docs/kitchen-sink.md) and asserted in CI by `scripts/render-check.sh`.
- **Click to inspect** — images, Mermaid diagrams, and block formulas open in a focused overlay with pan and zoom (pinch, ⌘-scroll, double-tap, or the floating controls), so complex diagrams aren't stuck at reading-column width. Save As… and Share export exactly what you're inspecting — diagrams as real SVG files, images at original quality.
- **Math and `[toc]`** — `$inline$` and `$$block$$` TeX render through bundled KaTeX, fully offline (prose like `$5 and $10` stays currency), and a paragraph containing just `[toc]` becomes a linked table of contents. `==highlight==`, `~sub~`, and `^sup^` marks render too.
- **Rendered PR diffs** — added, removed, and changed blocks highlighted in place. Changed blocks show a **word-level diff** when the edit is small enough to make sense (falling back to old/new stacked when it isn't). Switch between **inline** and **side-by-side** layout, or drop to the raw *Source Diff*, or preview the final *Result*.
- **Compare any local file with its history** — the toolbar's Compare button (the clock and chevron) diffs the working file against any of its last 25 commits or any branch, rendered with the same word-level highlights PRs get, and the diff keeps up as the file keeps changing — watch an agent's edits land highlighted as they save. **View → Compare with Last Commit** answers "what did I just change?" in one step, and a quiet dot on the button means the file has uncommitted changes. Tucked into the same menu: **Compare Revisions…** freezes both sides between any two refs, and **Compare with File…** diffs against any file on disk (no git required). All of it works from a terminal too: `pullmark --diff` (see the CLI below).
- **PR review comments** — existing review threads appear under the blocks they discuss (outdated threads listed at the end). Hover any block and click the bubble to add your own:
  - **Start a review** collects drafts locally (once a review is going, the button reads **Add review comment**); submit them together (Comment / Approve / Request changes) or leave them on GitHub as a **pending review** to finish later on github.com.
  - **Add single comment** posts a single review comment immediately.
  - **Add a suggestion** pre-fills a ` ```suggestion ` block with the targeted lines so the author can apply your edit with one click on GitHub.
  - The **pencil** next to the bubble opens the block's Markdown source in an editor; your change (plus an optional note) is submitted as a suggestion, now or as part of your review.
- **PR images and links** — repo-relative images in PR files render (fetched at the PR's commit, cached in memory only); repo-relative links to Markdown files open in-app at that commit, other repo links open on GitHub.
- **Stays current** — open PRs are checked every minute; if the branch moves, a banner offers a one-click refresh (your draft comments survive).
- **GitHub Markdown links open in-app** — click a `github.com/…/blob/…` link to a Markdown file and PullMark renders it in place of the browser (first click asks; ⌘-click inverts your default). An always-visible provenance bar reads `owner/repo @ ref · path` with the pinned commit and a way back to GitHub. Relative links inside a remote doc resolve against the repo, Browse Repo Files loads the whole Markdown tree into the sidebar's Locations section (where local folders and repos live side by side), blame and branch compare work there too, and private repos use the credentials PRs already use — nothing fetched ever touches disk.
- **Content width** — Standard (a classic reading measure, the default), Wide, or Full Width, chosen in Settings with illustrated previews or switched mid-read from View → Content Width; applies live to every open document and composes with themes, blame, diffs, and zoom.
- **Navigation** — a navigator-style outline sidebar (toolbar toggle) listing the document's headings with level indentation, **⌘F** find-in-page with match stepping, and **⇧⌘F** search across every file in the sidebar with results grouped by file.
- **Export and share** — **File → Export as PDF…** saves the rendered document as one continuous page; **Export as HTML…** writes a fully self-contained single file (styles inlined, local images embedded); the Share button sends the document (or a PR link) to Mail, Messages, AirDrop, and friends.
- **Copy in two flavors** — **⌘C** copies the selection as rich text that pastes formatted into Google Docs, Slack, and friends; **⌥⌘C** (Copy as Markdown) copies the original Markdown source behind the selection (the whole document when nothing is selected).
- **Edit in place** — click a block's pencil and it becomes an editor inside the rendered page; ⌘↩ or the Save button commits (guarded, versioned), Esc cancels.
- **Source at a keystroke** — **⌥⌘U** (View → Show Markdown Source) temporarily flips the active document to its raw Markdown, syntax-tinted and light/dark aware; press again to return to the rendered view.
- **Windows and tabs** — ⌘N opens an independent window (own sidebar, PRs, and edits); merge windows into native macOS tabs. Opens from Finder or the CLI land in the frontmost window. Drag `.md` files or folders onto any window.
- **A `pullmark` command** — `pullmark README.md`, `pullmark docs/`, `pullmark ~/wt docs/plan.md` (a worktree plus the doc to show), or bare `pullmark` to open the app; `pullmark --help` documents it all. Relative paths resolve against your working directory, and an already-running PullMark opens everything in the frontmost window. Homebrew installs the command automatically; DMG installs add it from Settings → General → Command line.
- **Open Files, with previews** — the sidebar's working set: every file you explicitly open, flat and reorderable. Single-clicking a file inside a Location shows it as a *preview* — one italicized entry that the next click replaces, so browsing never buries you in rows. Double-click (or just start editing) to keep a file open; a setting flips single-click to open fully instead. Browsed GitHub repos preview the same way — one preview per window, local or remote, shown wherever the file lives.
- **Margin notes** *(beta, on by default)* — comment on any local Markdown document the way you would on a PR: hover a block, click the bubble (select text first to quote it), write Markdown. Notes save into the file itself as `<!-- note @you: … -->` HTML comments that stay out of the rendered Markdown — PullMark shows them as signed cards pinned to their spot — so handing feedback to an agent is just "address the notes in the file and delete them as you go." Open Files rows show a note-count chip; the [format is documented](https://pullmark.app/docs/experimental/margin-notes/) so agents can read and write it, and [pullmark.app/uses/agents](https://pullmark.app/uses/agents/) walks the whole loop.
- **Review-request inbox** — PRs awaiting your review sit at the top of the sidebar with unread indicators and a Markdown-file-count badge; refreshed quietly, hideable in Settings, and organizations you don't want to see can be hidden by name.
- **Moved-block detection** — a paragraph relocated verbatim renders once with a quiet "moved" chip instead of red-plus-green noise; only unambiguous relocations qualify.
- **Open Quickly** — **⌘K** jumps to any heading in the current document, any sidebar file, any PR, or a recent — fuzzy-matched.
- **Picks up where you left off** — your files and PRs reopen at launch (Settings-controlled), and long documents restore your reading position. Every PullMark edit is revertible via File → Revert Last Edit.
- **Commit and push** — File → Commit Changes… (⌃⌘K) stages and commits in the active file's repo, with an optional push to origin; on main/master it first offers to create a branch.
- **Word count** — a quiet words · reading-time pill in the corner of rendered documents.
- **Recents** — recently opened files, folders, and pull requests live in **File → Open Recent**, a sidebar section, the Dock icon's menu, and Apple → Recent Items. PR entries show their live status — draft, open, closed, merged, or unavailable (colored GitHub-style icons, kept up to date while you work). A recent whose file has gone missing dims instead of vanishing and revives when the file returns — built for git branch switches and unmounted volumes.
- **Quick Look** — press space on any Markdown file in Finder to see it rendered PullMark-style, in your chosen reading theme (Mermaid degrades to a code block in previews; custom CSS themes fall back to their GitHub base). Prefer raw text? Settings → General can switch previews to **Raw Source**.
- **Uses your existing credentials** — no separate login (see [Authentication](#authentication)).
- **Magnification** — **⌘+** / **⌘−** zoom the document browser-style (text, images, and the content column scale together and reflow to the window), **⌘0** resets, and pinch, ⌘-scroll, or a two-finger double-tap (smart zoom) work on the page directly. The sidebar and outline grow with the reading size, print and export stay at 100%, and the level is remembered across launches.
- **Light & dark mode** — follows the system by default, with a manual switch that restyles everything, Mermaid included.
- **Reading themes** — Editorial (default; serif headers, warm paper), GitHub (the classic github.com look), and Terminal (monospace, phosphor accent), chosen from a Settings window (⌘,) with live preview cards. Each theme adapts to light and dark. Drop `.css` files into the Themes folder (button in Settings) to add your own — they appear as extra preview cards.
- **Built-in updates** — PullMark checks for new releases on launch and periodically. Brew-managed installs get a one-click **Update Now** that upgrades and relaunches in place (other installs get a Download button), and a "What's New" summary shows everything that changed after you update.
- **Blame at reading altitude** — a toolbar toggle draws a quiet gutter beside the rendered document: one avatar per run of blocks last touched by the same commit, with a hover popover (author, relative date, commit headline, SHA chip) and a click-through **line history** panel (`git log -L` for local files; the file's history, split PR-branch vs base, for PR files). Uses GitHub's blame API when the file lives in a GitHub repo (PRs, or local repos with a github.com remote), plain `git blame` otherwise.
- **Front matter as metadata** — YAML front matter renders as a quiet, collapsible key/value table at the top of documents (and Quick Look previews), and rendered diffs show compact old/new tables inside the usual red/green blocks instead of walls of bold prose.
- **Hardened rendering** — a Content-Security-Policy lets only PullMark's own bundled scripts run, so `<script>` tags or `on*=` handlers smuggled into hostile Markdown via raw HTML never execute; the render payload is embedded as non-executing JSON, and Quick Look previews allow no scripts at all.
- **Default-app control** — Settings → General shows which app currently opens `.md` files and makes PullMark the default in one click; if an upgrade ever makes Launch Services drop the binding, PullMark notices and offers to take it back.
- **Eight languages** — the app ships in English, 简体中文, 日本語, Français, Deutsch, Nederlands, Español, and Português (Brasil), following your system language or a per-app choice in Settings → General; [pullmark.app](https://pullmark.app) is available in all eight too, screenshots included.

## Installation

### Homebrew

```sh
brew tap jedijashwa/tap
brew trust jedijashwa/tap    # Homebrew ≥ 6 requires trusting third-party taps
brew install --cask pullmark
```

### Direct download

[**Download PullMark.dmg**](https://github.com/jedijashwa/pullmark/releases/latest/download/PullMark.dmg) (always the latest version), open it, and drag PullMark into Applications. Launching it straight from the disk image also works — PullMark offers to move itself into Applications, then to eject the image and drop the `.dmg` in the Trash. Versioned downloads live on the [releases page](https://github.com/jedijashwa/pullmark/releases).

Either way, PullMark checks for updates and installs them with one click. Releases are signed with a Developer ID and notarized by Apple — no Gatekeeper warnings.

### Build from source

Requirements: **macOS 13+** and a Swift 6 toolchain — either Xcode, or just the [Command Line Tools](https://developer.apple.com/download/all/) (`xcode-select --install`). No other dependencies.

```sh
git clone https://github.com/jedijashwa/pullmark.git
cd pullmark
make app
```

This produces `dist/PullMark.app`. Move it wherever you like (e.g. `/Applications`) and launch it:

```sh
mv dist/PullMark.app /Applications/
open /Applications/PullMark.app
```

> [!NOTE]
> The app is ad-hoc signed (not notarized). If Gatekeeper complains on first launch, right-click the app → **Open** → **Open**, or allow it under **System Settings → Privacy & Security**.

For development:

```sh
make run                    # launch without building an app bundle
make test                   # unit tests
make release VERSION=x.y.z  # maintainers: sign, notarize, release, bump the cask
```

### Running from the command line

Homebrew installs the `pullmark` command automatically; DMG installs get it from
**Settings → General → Install pullmark Command…**, and dev checkouts via
`make install-cli` (add `BIN_DIR=~/bin` to choose the destination). Then,
from any terminal:

```sh
pullmark                                # launch (or focus) the app
pullmark README.md                      # read a file
pullmark ~/notes                        # browse a folder
pullmark ~/wt/feature docs/plan.md      # open a worktree, show one doc
pullmark --diff docs/plan.md            # rendered diff vs the last commit
pullmark --diff=v1.0..main README.md    # the file between two revisions
pullmark --help                         # the full reference
```

Files land in the sidebar's Open Files section; folders — including git
worktrees — become browsable Locations. If PullMark is already running,
everything opens in the frontmost window; a second instance is never
started. Relative paths resolve against the current directory. Full
reference: `pullmark --help` or [pullmark.app/docs/cli](https://pullmark.app/docs/cli/).

Without installing anything, the same is available through `open`:

```sh
open -a PullMark README.md ~/notes
```

The app binary itself also accepts paths (`PullMark.app/Contents/MacOS/PullMark <file-or-dir> ...`), so shell aliases pointing at the executable work too.

### Make PullMark the default app for Markdown

Open **Settings (⌘,) → General** and click **Make PullMark the Default** — the row shows which app currently owns `.md` files. Every Markdown file will then open in PullMark on double-click, and if a later upgrade drops the binding, PullMark offers to reclaim it. (The Finder route still works too: right-click any `.md` file → **Get Info** → **Open with:** → **PullMark** → **Change All…**.)

### Authentication

PR features need a GitHub token for private repos (and for posting comments anywhere). PullMark looks for one in this order — whichever you already have set up wins:

1. **GitHub CLI**: `gh auth token` — if you use [gh](https://cli.github.com), you're done. Otherwise: `brew install gh && gh auth login`.
2. **Git credential helper**: `git credential fill` for `github.com` — the macOS Keychain helper (`osxkeychain`) or any other helper git is configured with.

No credentials at all still works for *reading public repos* (subject to GitHub's lower unauthenticated rate limits).

## Usage

### Local files

- **⌘O** (or the folder toolbar button) opens files or folders. Opening a folder adds every Markdown file in it to the sidebar.
- Files re-render when saved from any editor. Relative images resolve; clicking a relative link to another `.md` file opens it in PullMark.
- You can also drop `.md` files on the Dock icon or use Finder's **Open With → PullMark**.

### Pull requests

1. **⇧⌘O** (or the PR toolbar button), then paste a PR URL — `https://github.com/owner/repo/pull/123` — or the short form `owner/repo#123`.
2. The PR appears in the sidebar with its changed Markdown files; the overview shows the PR description and your in-progress review.
3. Pick a file and choose a view in the toolbar:
   - **Rendered Diff** — formatted output with changes highlighted; toggle *Inline* / *Side by Side* in the adjacent menu.
   - **Source Diff** — the raw patch.
   - **Result** — the file as it will look after merge.
4. Existing review discussions show up beneath the blocks they refer to.

### Commenting and reviewing

- Hover a block in the Rendered Diff and click the speech-bubble button.
- **Add single comment** publishes immediately; **Start a review** (then **Add review comment**) saves drafts locally.
- Drafts live on the PR's overview page: add a summary, then **Submit review** (Comment / Approve / Request changes) — or just walk away: drafts sync to GitHub as a **pending review** you can finish in the browser later.
- GitHub only accepts comments on lines that are part of the diff (changed lines plus nearby context). Commenting on an untouched block far from any change returns an API error — PullMark shows it and keeps your text.

### Appearance

Use the half-circle toolbar menu or the **View** menu to switch between **System / Light / Dark**.

## How the rendered diff works

Markdown files are split into blocks (paragraphs, headings, fenced code, …), old and new versions are aligned with an LCS diff, and each block renders to HTML. Added blocks get a green bar, removed blocks red. A changed block gets a **word-level diff**: changed runs are wrapped in invisible sentinels that survive Markdown rendering and become highlight marks afterward — so a one-word edit shows as one highlighted word in formatted text. When two blocks share too little text (or contain code fences), PullMark falls back to showing old and new in full. Every block keeps its original file line numbers, which is what makes GitHub review comments (`line`/`side`) possible from a rendered view.

## Privacy of fetched content

Nothing fetched from GitHub is written to persistent storage: API calls use an ephemeral session, images are cached in bounded memory only, the web views use non-persistent data stores, and rendered pages live in the system temp directory — which macOS purges on reboot even if the app crashed and never ran again.

## Notes & limitations

- GitHub allows one pending review per user per PR — if you already have one, "Save as Pending" fails until it's submitted or dismissed on github.com.
- Editing is deliberately light: block-level edits on local files (hover a block → pencil) with autosave or ⌘S, suggestion edits on PRs, and File → Commit Changes… for the repo — PullMark is a reader first, not a text editor.
- Quick Look previews render statically: code is highlighted, but Mermaid diagrams appear as code blocks.

## License

[MIT](LICENSE) — third-party rendering assets listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
