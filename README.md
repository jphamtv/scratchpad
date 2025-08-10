# ScratchPad

A minimal SwiftUI/Xcode scratch pad project you can open and run locally to experiment with Swift code and UI.

## Requirements

- Xcode 15 or newer (recommended)
- macOS 14+ (Sonoma) or newer
- Swift 5.9+

## Getting Started

1. Clone the repository
   ```bash
   git clone <your-fork-or-repo-url>
   cd ScratchPad
   ```
2. Open the project in Xcode
   - Open `ScratchPad.xcodeproj`.
3. Select the scheme `ScratchPad`.
4. Choose a run destination:
   - iOS: pick an iPhone simulator (e.g., iPhone 15) and press Run (⌘R).
   - macOS: choose "My Mac" if the target is set up for macOS and press Run (⌘R).

## Code Signing (if building for iOS)

- In Xcode, open `Signing & Capabilities` for the `ScratchPad` target.
- Set your team and ensure a valid bundle identifier for your environment.

## Running Tests

- In Xcode: Product → Test (⌘U).
- Or from terminal:
  ```bash
  xcodebuild -project ScratchPad.xcodeproj -scheme ScratchPad -destination 'platform=iOS Simulator,name=iPhone 15' test
  ```

## Build from Terminal (optional)

```bash
xcodebuild -project ScratchPad.xcodeproj -scheme ScratchPad -destination 'platform=iOS Simulator,name=iPhone 15' build
```

## Notes

- User-specific Xcode files (e.g., `xcuserdata`, `DerivedData`) are ignored via `.gitignore` and are not part of version control.
- If you create additional local files for experimentation, consider adding them to `.gitignore` if they should not be shared.
