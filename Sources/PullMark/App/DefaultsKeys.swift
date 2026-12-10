import Foundation

/// Every UserDefaults key the app persists, in one place. All keys live in
/// the `app.pullmark.PullMark` defaults domain (see CLAUDE.md — the bundle
/// id must not change or these values are orphaned).
enum DefaultsKeys {
    /// Light/Dark/System override (`Appearance` raw value).
    static let appearance = "pm.appearance"
    /// Reading theme for rendered Markdown (`Theme` raw value).
    static let theme = "pm.theme"
    /// Default PR diff layout (`PRFileView.DiffLayout` raw value).
    static let diffLayout = "pm.diffLayout"
    /// Whether the outline sidebar is shown.
    static let outlinePanel = "pm.outlinePanel"
    /// Whether blame annotations are shown on rendered documents.
    static let blame = "pm.blame"
    /// JSON-encoded `[RecentItem]` (metadata only, no file contents).
    static let recents = "pm.recents"
    /// Update banner: version the user dismissed (never re-nag).
    static let dismissedUpdateVersion = "pm.dismissedUpdateVersion"
    /// Last app version that ran (drives the post-update What's New sheet).
    static let lastRunVersion = "pm.lastRunVersion"
    /// The user made PullMark the default Markdown app (drives the
    /// "no longer your default" banner when Launch Services loses the binding).
    static let claimedDefaultHandler = "pm.claimedDefaultHandler"
    /// DMG paths whose eject-and-trash offer the user declined (never re-ask).
    static let dmgCleanupDeclined = "pm.dmgCleanupDeclined"
    /// Quick Look previews render Markdown (true, default) or show the raw
    /// source (false). Mirrored into the shared app-group suite for the appex.
    static let qlRendered = "pm.qlRendered"
    /// Repo roots where the commit sheet should stop asking about
    /// committing directly to main/master.
    static let commitToMainAllowed = "pm.commitToMainAllowed"
    /// Commit sheet: also push to origin after a successful commit.
    static let pushAfterCommit = "pm.pushAfterCommit"
    /// Review-request inbox in the sidebar (default on; hidden when
    /// unauthenticated either way).
    static let inboxEnabled = "pm.inboxEnabled"
    /// Inbox unread tracking: PR id → updatedAt last seen.
    static let inboxSeen = "pm.inboxSeen"
    /// Inbox shows only PRs that touch Markdown (default on) — PullMark
    /// has nothing to render for the rest.
    static let inboxMarkdownOnly = "pm.inboxMarkdownOnly"
    /// Cached inbox Markdown-file counts (PR id → count) and the
    /// updatedAt each was computed for — placeholders that stop the
    /// inbox flashing unfiltered at launch and on refresh.
    static let inboxMDCounts = "pm.inboxMDCounts"
    static let inboxCountStamps = "pm.inboxCountStamps"
    /// Restore the previous session's files and PRs at launch (default on).
    static let restoreSession = "pm.restoreSession"
    /// Persisted session: local file paths + PR refs from last quit.
    static let sessionSnapshot = "pm.sessionSnapshot"
    /// Reading positions: document key → scroll fraction.
    static let readingPositions = "pm.readingPositions"
    /// JSON-encoded `ShortcutOverrides`: the user's keyboard customizations.
    static let shortcutOverrides = "pm.shortcutOverrides"
    /// Settings window: the last-selected tab ("general"/"themes"/"keyboard").
    static let settingsTab = "pm.settingsTab"
    /// Outline panel width in points (the HSplitView divider has no
    /// built-in persistence, unlike the sidebar column).
    static let outlineWidth = "pm.outlineWidth"
    /// A window was full screen at quit — SwiftUI restores frames but not
    /// full-screen state, so the app re-enters it manually at launch.
    static let windowWasFullScreen = "pm.windowWasFullScreen"
    /// Document magnification (WKWebView.pageZoom factor, 1.0 = actual
    /// size). App-wide: every document window reads at the same size.
    static let zoom = "pm.zoom"
    /// Pending review comments GitHub hasn't accepted yet (offline or API
    /// failure): JSON-encoded queues keyed by owner/repo#pr@headSHA — line
    /// anchors are only valid against the head they were authored on.
    static let pendingCommentQueues = "pm.pendingCommentQueues"
    /// In-progress review summary text keyed by owner/repo#pr; cleared when
    /// the review submits or is abandoned.
    static let pendingReviewSummaries = "pm.pendingReviewSummaries"
    /// Click-away drafts from the in-page comment composers, keyed by
    /// PR/head/file plus the page's own draft key — see ComposerDraftStore.
    static let composerDrafts = "pm.composerDrafts"
    /// Sidebar sections: expansion state (default expanded).
    /// What clicking a GitHub Markdown link does: RemoteLinkPolicy rawValue
    /// (absent = ask on first click).
    static let remoteLinkPolicy = "pm.remoteLinkPolicy"
    /// The ask dialog's "Remember my selection" checkbox. Defaults on; an
    /// uncheck persists, so the dialog keeps asking without re-arguing.
    static let remoteLinkRemember = "pm.remoteLinkRemember"
    /// What a single click on a file in a Location does: FolderClickAction
    /// rawValue (absent = preview).
    static let folderClickAction = "pm.folderClickAction"
    /// Experimental tab: alpha-level features are listed (absent = off).
    /// Turning it on confirms the alpha contract first.
    static let showAlphaFeatures = "pm.showAlphaFeatures"
    /// Locations show hidden files and folders (absent = off). Toggled
    /// from Settings and with Finder's ⇧⌘. — every root rescans on flip.
    static let showHiddenFiles = "pm.showHiddenFiles"
    /// Present the What's New sheet automatically after an update
    /// (absent = on). Off swaps in a quiet banner with a What's New
    /// button — the announcement itself can't be disabled.
    static let autoShowWhatsNew = "pm.autoShowWhatsNew"
    /// Experimental (beta): margin-note AUTHORING (hover affordance,
    /// ⌥⌘M, menu items, bubble Edit/Delete). Absent = on (graduated
    /// from alpha in 0.35.0); an explicit false from the alpha era
    /// keeps the feature off. Files containing notes always render
    /// them read-only regardless — notes are a collaboration format,
    /// and silently showing nothing would be the worst outcome for
    /// the receiving side.
    static let marginNotesEnabled = "pm.marginNotesEnabled"
    /// The first-use margin-notes intro was shown (or didn't need to
    /// be: alpha-era users with an explicit enabled choice are seeded
    /// seen at launch, and touching the Settings toggle counts too).
    /// Absent = unseen — the next write action asks first.
    static let marginNotesIntroSeen = "pm.marginNotesIntroSeen"
    /// Author handle written into margin notes ("josh" in
    /// `<!-- note @josh: … -->`). Absent = GitHub login, then macOS
    /// username.
    static let marginNoteAuthor = "pm.marginNoteAuthor"
    /// The PR overview's review threads in the conversation timeline —
    /// every review thread on the PR, including files PullMark doesn't
    /// render, with code excerpts. Absent = on (graduated to
    /// General ▸ Reviewing in 0.34.0).
    static let prDiscussionEnabled = "pm.prDiscussionEnabled"
    /// Whether margin-note bubbles render in documents (default on;
    /// View → Hide Margin Notes flips it app-wide).
    static let marginNotesVisible = "pm.marginNotesVisible"

    static let sidebarLocalExpanded = "pm.sidebar.localExpanded"
    static let sidebarFoldersExpanded = "pm.sidebar.foldersExpanded"
    static let sidebarPRsExpanded = "pm.sidebar.prsExpanded"
    static let sidebarInboxExpanded = "pm.sidebar.inboxExpanded"
    static let sidebarRecentExpanded = "pm.sidebar.recentExpanded"
    static let sidebarPinnedExpanded = "pm.sidebar.pinnedExpanded"
    static let sidebarIssuesExpanded = "pm.sidebar.issuesExpanded"
    /// Followed repositories and per-item unread choices (spec:
    /// github-work §3–§4) — preferences, always restored.
    static let followedRepos = "pm.followedRepos"
    static let workUnreadOverrides = "pm.workUnreadOverrides"
    /// Comma- or space-separated organization logins whose work stays
    /// out of the involvement buckets (spec: github-work §2).
    static let hiddenOrgs = "pm.work.hiddenOrgs"
    /// "type" | "involvement" — how GitHub work groups in the sidebar
    /// (spec: github-work §6).
    static let githubGrouping = "pm.githubGrouping"
    /// The rich editor beta (spec: rich-editor §11) and how its edits
    /// reach disk: "auto" (default) | "manual" (⌘S).
    static let richEditorEnabled = "pm.richEditorEnabled"
    static let editSaveMode = "pm.editSaveMode"
    /// Per-Location images folder override (spec: rich-editor §9):
    /// [root path: root-relative folder].
    static let imagesFolders = "pm.imagesFolders"
    /// Pinned folders and files (spec: pinned-and-session-reopen §4) —
    /// a preference, always restored, never part of the session snapshot.
    static let pinnedEntries = "pm.pinnedEntries"
    /// Set at launch, cleared on a normal quit: still set at the next
    /// launch means the last run ended in a crash, force-quit, or power
    /// loss, and the previous session is offered back (spec §6).
    static let sessionOpen = "pm.sessionOpen"
    /// "branch" | "commit" — which flavor Copy GitHub Link copies by
    /// default (spec: copy-github-link §2). ⌥ in menus copies the other.
    static let githubLinkStyle = "pm.githubLinkStyle"
}
