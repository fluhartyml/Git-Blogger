//
//  GitIssueTracker_DeveloperNotes.swift
//  Git IssueTracker (formerly Git Blogger)
//
//  Developer Notes — Persistent Memory for AI Assistants
//  Created: 2025 OCT 17 (Claude Code)
//

// ============================================================================
// MARK: - PROJECT IDENTITY
// ============================================================================
//
//  Name:           Git IssueTracker (formerly Git Blogger)
//  Bundle ID:      com.MLF.Git-Blogger
//  Platform:       macOS (primary), iOS (stub)
//  Version:        1.0
//  Deployment:     iOS 26.0 / macOS 26.0
//  Language:       Swift 5.0, SwiftUI
//  Location:       /Users/michaelfluharty/Developer/NightGard/Git-Blogger/

// ============================================================================
// MARK: - DESCRIPTION
// ============================================================================
//
//  Self-contained GitHub client for issues and QA. Fetches repos and issues
//  via GitHub API, displays with priority color coding, supports comments,
//  and layers local-only QA tracking (private notes, archive, manual status).
//  Originally "Git Blogger" — pivoted to issue tracking OCT 24 2025.
//  macOS fully functional. iOS is placeholder only.

// ============================================================================
// MARK: - ARCHITECTURE
// ============================================================================
//
//  Git_BloggerApp.swift                    — App entry with SwiftData container
//  Item.swift                              — Minimal SwiftData model (placeholder)
//
//  MacOS/
//    ContentView[macOS].swift (911 lines)  — 3-pane NavigationSplitView: repos/issues/wiki tabs,
//                                            issue detail, comments, repository detail
//    GitHubService.swift (470 lines)       — GitHub API: repos, issues, comments, caching
//    Issue.swift (217 lines)               — Issue model + local QA: privateNotes, isArchived,
//                                            manualStatus, priority color coding
//    Repository.swift (126 lines)          — Full GitHub repo model
//    Comment.swift (46 lines)              — Comment model
//    ConfigManager.swift (137 lines)       — Token + username + data dir, JSON persistence
//    PathSettingsView.swift (151 lines)    — Settings UI: token, paths, folder pickers
//    CommentsView.swift                    — Empty stub (comments in ContentView)
//    IssueEditorView.swift                 — Empty stub
//    EditorView[macOS].swift               — Empty stub
//
//  iOS/
//    ContentView[iOS].swift (188 lines)    — Placeholder: blog post list, stub views

// ============================================================================
// MARK: - KEY FEATURES
// ============================================================================
//
//  Repository Management:
//    - Fetch all user repos (100 per page, sorted by updated)
//    - Name, description, language, star count display
//    - Open on GitHub (NSWorkspace)
//    - Copy clone URL (HTTPS + SSH)
//
//  Issue Tracking:
//    - Fetch all issues across repos (state: "all")
//    - Priority color coding:
//      RED = open + 0 comments (highest priority)
//      YELLOW = open + comments
//      light GREEN = closed
//      dark GREEN = archived
//    - Issue detail: description, labels, metadata
//    - Close/reopen via GitHub API
//
//  Comments:
//    - Fetch and display issue comments
//    - Post new comments
//    - User, timestamp, body display
//
//  Local QA Tracking:
//    - Private notes per issue (local-only, not on GitHub)
//    - Manual status tagging (red/yellow/green)
//    - Archive flag per issue
//    - JSON file caching with local data merge
//
//  Configuration:
//    - GitHub PAT (unencrypted in config.json — warning in UI)
//    - Username, data directory
//    - ~/Library/Application Support/Git Blogger/
//    - Folder pickers for paths

// ============================================================================
// MARK: - EASTER EGG
// ============================================================================
//
//  "Engineered with Claude by Anthropic" — present in developer notes

// ============================================================================
// MARK: - ABOUT THIS APP
// ============================================================================
//
//  Git IssueTracker v1.0
//
//  Engineered with Claude by Anthropic
//  Copyright (c) 2025 Michael Fluharty
//  Licensed under CC BY-SA 4.0
//  Website: https://fluharty.me
//  Contact: michael@fluharty.me

// ============================================================================
// MARK: - SHAKEDOWN CHECKLIST
// ============================================================================
//
//  Settings:
//  [ ] Settings sheet opens
//  [ ] GitHub token saves to config
//  [ ] Username saves to config
//  [ ] Data directory picker works
//  [ ] Config file location displays correctly
//
//  Repositories:
//  [ ] Repos tab fetches repositories from GitHub
//  [ ] Repository list shows name, description, language, stars
//  [ ] Repository detail shows full metadata
//  [ ] Open on GitHub button launches browser
//  [ ] Copy HTTPS clone URL works
//  [ ] Copy SSH clone URL works
//
//  Issues:
//  [ ] Issues tab fetches all issues
//  [ ] Priority color coding: red → yellow → green
//  [ ] Issue detail shows title, body, labels
//  [ ] Close issue button works via API
//  [ ] Reopen issue button works via API
//
//  Comments:
//  [ ] Comments load for selected issue
//  [ ] Post comment works via API
//  [ ] Comment displays user, date, body
//
//  Local QA:
//  [ ] Private notes save locally
//  [ ] Archive toggle works
//  [ ] Manual status tagging works
//  [ ] JSON cache files created in data directory
//  [ ] Cache persists between launches
//  [ ] Local data merges on refresh
//
//  General:
//  [ ] App launches without crash (macOS)
//  [ ] iOS app launches (placeholder)

// ============================================================================
// MARK: - KNOWN ISSUES
// ============================================================================
//
//  - GitHub token stored unencrypted in JSON (warning in UI, no Keychain)
//  - iOS app is purely placeholder (no functionality)
//  - Wiki tab is empty placeholder
//  - 100 items per page limit (no pagination for large repos)
//  - CommentsView, IssueEditorView, EditorView stubs unused
//  - Tests are empty stubs

// ============================================================================
// MARK: - DEVELOPER NOTES LOG
// ============================================================================
//
//  2026 MAR 20 — Developer notes documented with shakedown checklist. (Claude Code)
//  2025 OCT 24 — Pivoted from blogging to issue tracking. (Claude Code)
//  2025 OCT 17 — Project created as Git Blogger. (Claude Code)
//
