---
name: data-networking
description: "PROACTIVELY USE THIS SKILL whenever working with network requests, API calls, or remote data fetching in iOS. This skill defines best practices for URLSession, HTTP communication, and API client architecture. Use this skill when: creating or editing API client classes; writing URLSession data tasks with async/await; building URLs with URLComponents; configuring URLRequest headers and body; parsing JSON responses with JSONDecoder; setting dateDecodingStrategy or keyDecodingStrategy; implementing authentication with Bearer tokens; storing tokens in Keychain; implementing token refresh interceptor logic; adding retry with exponential backoff; logging requests/responses for debugging; setting timeoutIntervalForRequest; implementing background URLSession downloads; configuring URLCache strategies; implementing SSL certificate pinning; creating custom NetworkError types; handling HTTP status codes (200, 400, 401, 404, 500). TRIGGER FILES: Files in Networking/, API/, Services/Network/, or Network/ directories; files named *APIClient.swift, *Service.swift, *NetworkManager.swift, *Endpoint.swift, NetworkError.swift, or any file importing Foundation for URL/URLSession usage."
---

## When to use this skill:

- ANY time you work with URLSession or network requests
- When you see or write `URLSession`, `URLRequest`, or `URL` code
- When creating API client classes or network service layers
- When building URLs with `URLComponents` and query parameters
- When configuring request headers, HTTP methods, or body data
- When using `JSONDecoder` to parse API responses
- When setting `dateDecodingStrategy` or `keyDecodingStrategy`
- When implementing Bearer token authentication
- When storing credentials/tokens securely in Keychain
- When implementing automatic token refresh logic
- When adding retry logic for failed requests
- When implementing exponential backoff for retries
- When adding debug logging for network traffic
- When setting request or resource timeout intervals
- When using background URLSession configurations
- When configuring URLCache for response caching
- When implementing certificate/SSL pinning
- When defining custom `Error` types for network failures
- When handling HTTP status codes in responses
- When working with files in Networking/, API/, Services/ directories

# Data Networking

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle data networking.

## Instructions

For details, refer to the information provided in this file:
[data networking](../../../agent-os/standards/data/networking.md)
