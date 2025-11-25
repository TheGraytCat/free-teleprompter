---
name: global-commenting
description: "PROACTIVELY USE THIS SKILL when deciding whether and how to comment code. This skill emphasizes self-documenting code through clear naming and minimal, meaningful comments. Use this skill when: deciding if code needs a comment (prefer clear naming instead); writing comments to explain WHY not WHAT; documenting complex algorithms or business logic that isn't obvious from code; adding /// documentation comments to public APIs; reviewing existing comments for accuracy and relevance; removing outdated comments about old bugs, fixes, or temporary changes; avoiding comments that simply restate what code does; cleaning up commented-out code blocks (delete them); ensuring comments are evergreen and future-relevant. Key principle: Write code so clear it doesn't need comments, then add comments only where they provide value beyond what the code itself communicates. TRIGGER FILES: ALL source code files. This skill applies whenever writing or reviewing any code that contains or might need comments."
---

## When to use this skill:

- ALWAYS when considering whether to add a comment
- When code is complex - consider renaming/restructuring first
- When naming doesn't fully explain - then add a comment
- When explaining WHY something is done a certain way
- When documenting non-obvious business logic
- When adding /// doc comments to public APIs
- When reviewing old comments - verify they're still accurate
- When you see comments about old fixes - DELETE THEM
- When you see comments about temporary solutions - DELETE THEM
- When you see commented-out code - DELETE IT
- When a comment just restates the code - DELETE IT
- When comments reference ticket numbers only - add context or delete
- When writing comments - make them evergreen/timeless
- When refactoring - update or remove stale comments
- When the code speaks for itself - no comment needed

# Global Commenting

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global commenting.

## Instructions

For details, refer to the information provided in this file:
[global commenting](../../../agent-os/standards/global/commenting.md)
