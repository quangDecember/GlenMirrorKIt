# GlenMirrorKit

Swift package mirroring curated modules from popular open-source repositories.

## Mirrored Modules

### Firefox (`mozilla-mobile/firefox-ios`)
- **Redux** (from `BrowserKit/Sources/Redux`, with its `Common` dependency)
  - Direct module import:
    ```swift
    import GlenMirrorKit_Firefox_Redux
    ```
  - Umbrella namespace import:
    ```swift
    import GlenMirrorKit

    let store = Firefox.Redux.Store(state: state, reducer: reducer)
    ```
  - See [Sources/Firefox/SYNC.md](Sources/Firefox/SYNC.md) for upstream commit details, licensing (MPL-2.0), and sync steps.

## Installation

Add `GlenMirrorKit` to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/quangDecember/GlenMirrorKIt.git", branch: "main"),
]
```

Then add either `GlenMirrorKit` (umbrella) or `GlenMirrorKit_Firefox_Redux` to your target's dependencies.
