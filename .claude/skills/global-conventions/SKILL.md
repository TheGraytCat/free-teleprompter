---
name: global-conventions
description: "PROACTIVELY USE THIS SKILL when organizing iOS projects, configuring Xcode settings, or managing project structure. This skill defines best practices for project organization, build configuration, and development workflow. Use this skill when: organizing files by feature/module rather than file type; structuring Xcode groups to match filesystem; adding entries to Info.plist; organizing images and colors in Asset Catalogs; setting up localization with String Catalogs (.xcstrings) or Localizable.strings; configuring Debug, Release, or Staging build configurations; creating or updating .gitignore for Xcode projects; adding Swift Package Manager dependencies; configuring code signing (automatic for dev, manual for distribution); creating .xcconfig files for build settings; managing environment-specific API keys and secrets (NEVER commit them); setting up shared schemes for CI/CD. TRIGGER FILES: .xcodeproj files, .xcconfig files, Info.plist, .gitignore, Package.swift, project configuration files; also applies when creating new directories or reorganizing project structure."
---

## When to use this skill:

- When creating a new iOS project from scratch
- When organizing files - group by feature, not file type
- When Xcode groups don't match filesystem - fix them
- When adding keys to Info.plist - document why
- When adding images/colors - use Asset Catalogs
- When adding user-facing strings - use localization from start
- When you see hardcoded strings - extract to Localizable
- When setting up build configurations (Debug/Release/Staging)
- When creating or updating .gitignore
- When adding dependencies - prefer Swift Package Manager
- When CocoaPods/Carthage is used - document why SPM wasn't used
- When configuring code signing - automatic for dev, manual for release
- When managing API keys - use .xcconfig, NEVER commit secrets
- When setting up CI/CD - create shared schemes
- When working with project configuration files
- When reorganizing directory structure

# Global Conventions

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global conventions.

## Instructions

For details, refer to the information provided in this file:
[global conventions](../../../agent-os/standards/global/conventions.md)
