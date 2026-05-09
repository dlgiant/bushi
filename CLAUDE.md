# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project status

This repository is a **stub**. As of this writing it contains only `README.md`, `BACKLOG.md`, `LICENSE`, and this file — there is no source code, no build configuration, and no tests yet. Treat any task as greenfield work and confirm structural decisions with the user before scaffolding.

## Intended scope

Per `README.md`, `bushi` is planned as a **Flutter app** for teaching martial-arts technique step by step. The intended feature set includes:

- Video content
- Diagrams
- Games / interactive practice
- Leaderboard

When the project is scaffolded, expect a standard Flutter layout (`lib/`, `test/`, `pubspec.yaml`, platform folders under `android/`, `ios/`, etc.) unless the user directs otherwise.

## Conventions to follow

- This file's "Project status" and any command/architecture sections must be updated as soon as real code lands. If you scaffold the Flutter project or add tooling, replace the stub notes here with the actual build/test/lint commands and a real architecture overview in the same commit.
- Do not invent commands, dependencies, or architectural patterns in documentation before they exist in the repo.
