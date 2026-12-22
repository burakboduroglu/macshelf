# Changelog

All notable changes to MacShelf are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project
follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - 2026-09-02

### Fixed

- Deleting an item works. `delete` ran on a `ModelContext` of its own while the
  objects `@Query` hands back belong to the container's main context, so asking
  a context to delete an object it never registered failed silently. The
  monitor now shares the main context.
- Entries are capped, and re-copying something moves the existing row to the
  top instead of adding a duplicate.
- The store lives in its own directory and reclaims dead SQLite pages at
  launch; a store that had bloated to 6.5 MB came back down to 475 KB.
- Each entry records the app that owned the copy correctly.
- Packaging removes a stale app bundle before writing a new one, and the
  KeyboardShortcuts dependency points at upstream so a clean checkout resolves.

### Changed

- The history list became a copy palette: selecting a row copies it and
  confirms in place, and the popover stays open so several items can be
  collected in one visit.
- The logo was redrawn as a flat mark, and the README rewritten around install,
  use and build.

### Added

- Homebrew installation through the `burakboduroglu/macshelf` tap, and an MIT
  license.

## [0.1.0] - 2026-05-03

### Added

- First release: a menu bar popover holding recent clipboard text and images,
  searchable, navigable from the keyboard, shipped as a styled DMG.

[0.2.0]: https://github.com/burakboduroglu/macshelf/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/burakboduroglu/macshelf/releases/tag/v0.1.0
