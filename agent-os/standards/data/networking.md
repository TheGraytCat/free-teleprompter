## iOS networking best practices

- **URLSession with Async/Await**: Use URLSession with async/await for cleaner, more readable network code
- **API Client Abstraction**: Create a dedicated API client layer that encapsulates URLSession and endpoint configuration
- **Codable Models**: Define Codable structs for request/response models; use CodingKeys for API field mapping
- **Custom Decoders**: Configure JSONDecoder with appropriate strategies (keyDecodingStrategy, dateDecodingStrategy)
- **Error Handling**: Define custom error types (NetworkError) that wrap URLError and HTTP status codes meaningfully
- **Request Building**: Use URLComponents for building URLs safely; avoid string interpolation for query parameters
- **Authentication**: Implement token refresh logic in an interceptor pattern; store tokens securely in Keychain
- **Retry Logic**: Implement exponential backoff for retryable failures (network unavailable, server errors)
- **Request/Response Logging**: Add debug logging for requests and responses in development builds only
- **Timeout Configuration**: Set appropriate timeoutIntervalForRequest and timeoutIntervalForResource
- **Background Downloads**: Use URLSession background configuration for large file downloads that should continue when app is suspended
- **Caching Strategy**: Configure URLCache appropriately; respect Cache-Control headers for API responses
- **Certificate Pinning**: Implement certificate pinning for sensitive applications using URLSessionDelegate
