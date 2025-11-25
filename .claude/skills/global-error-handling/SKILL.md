---
name: global-error-handling
description: "PROACTIVELY USE THIS SKILL whenever writing code that can fail or needs to handle errors gracefully. This skill defines best practices for error handling, user feedback, and system resilience. Use this skill when: writing user-facing error messages (clear, actionable, no technical jargon); validating input at function entry (fail fast with clear errors); creating custom Error enum types with specific cases; implementing do-catch blocks or Result<Success, Failure> types; writing throwing functions (func x() throws); handling errors at appropriate architecture boundaries (not everywhere); designing graceful degradation when non-critical services fail; implementing retry logic for network or external service calls; using exponential backoff for retry timing; ensuring resource cleanup (files, connections) in defer blocks or catch clauses; avoiding generic catch-all error handling; logging errors for debugging while hiding technical details from users. TRIGGER FILES: ANY code that can fail; files with throws, do-catch, Result, Error types; networking code; file I/O; database operations; any code calling external services."
---

## When to use this skill:

- ANY time you write code that can fail
- When writing `throws` functions - define clear error types
- When using `do-catch` - handle errors specifically
- When using `Result<T, Error>` types
- When creating custom `Error` enum types
- When writing error messages for users - be helpful, not technical
- When validating input - fail fast at entry points
- When checking preconditions - use guard with clear messages
- When errors happen at boundaries - handle them there
- When a service fails - design graceful degradation
- When calling external services - add retry logic
- When retrying - use exponential backoff
- When using resources (files, connections) - clean up in `defer`
- When catching errors - avoid generic catch-all
- When logging errors - log details, show users friendly messages
- When deciding where to handle errors - at appropriate boundaries

# Global Error Handling

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global error handling.

## Instructions

For details, refer to the information provided in this file:
[global error handling](../../../agent-os/standards/global/error-handling.md)
