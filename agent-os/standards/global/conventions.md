## iOS development conventions

- **Project Structure**: Organize by feature/module rather than by file type; group related Views, ViewModels, and Models together
- **Xcode Project Organization**: Keep file system structure in sync with Xcode groups; use folder references for assets
- **Info.plist Management**: Document all custom Info.plist keys and their purposes; use build configurations for environment-specific values
- **Asset Catalogs**: Use asset catalogs for images, colors, and data assets; organize by feature or component
- **Localization**: Use String Catalogs (.xcstrings) or Localizable.strings from the start; never hardcode user-facing strings
- **Build Configurations**: Maintain Debug, Release, and optionally Staging configurations with appropriate settings
- **Version Control**: Use .gitignore appropriate for Xcode projects; never commit user-specific files (*.xcuserstate, UserInterfaceState.xcuserstate)
- **Dependency Management**: Prefer Swift Package Manager over CocoaPods/Carthage for new dependencies; document why each dependency is needed
- **Code Signing**: Use automatic signing for development; configure manual signing for distribution with proper provisioning profiles
- **Environment Configuration**: Use xcconfig files for build settings; never commit sensitive keys or API secrets
- **Scheme Management**: Create shared schemes for CI/CD; use different schemes for different environments
