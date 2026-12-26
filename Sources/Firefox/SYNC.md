# Firefox for iOS (`BrowserKit`) — Sync Guide

`Sources/Firefox/Redux` and `Sources/Firefox/Common` mirror the `Redux` module (and its `Common` dependency) from the `BrowserKit/` folder of <https://github.com/mozilla-mobile/firefox-ios>, alongside the upstream MPL-2.0 `LICENSE`.

| | |
| --- | --- |
| Upstream repo | `mozilla-mobile/firefox-ios` |
| Upstream path | `BrowserKit/` |
| Pinned commit | `b9f06bda55dc68011a794e75a53294532bc6db01` (2026-09-11) |
| License | MPL-2.0 — keep file headers and `Sources/Firefox/LICENSE` intact |

## Local patches

1. `Package.swift` drops `.unsafeFlags(["-enable-testing"])` so SwiftPM allows consuming `GlenMirrorKit` as a remote package.
2. Module imports (and the reflected test module name in `ActionTests.swift`) in `Sources/Firefox/Redux` and `Tests/FirefoxReduxTests` are rewritten to avoid module name collisions:
   - `import Common` → `import GlenMirrorKit_Firefox_Common`
   - `@testable import Redux` → `@testable import GlenMirrorKit_Firefox_Redux`
   - `ReduxTests.` → `GlenMirrorKit_Firefox_ReduxTests.`
3. `Sources/GlenMirrorKit/FirefoxRedux.swift` re-exposes the public `Redux` API under `GlenMirrorKit.Firefox.Redux`.

## How to sync to upstream

```bash
ref=main   # or a tag / commit SHA
tmp=$(mktemp -d)
git clone --depth 1 --branch "$ref" --filter=blob:none --sparse \
  https://github.com/mozilla-mobile/firefox-ios.git "$tmp"
git -C "$tmp" sparse-checkout set BrowserKit
git -C "$tmp" rev-parse HEAD

rsync -a --delete --exclude '.DS_Store' "$tmp/BrowserKit/Sources/Redux/" Sources/Firefox/Redux/
rsync -a --delete --exclude '.DS_Store' "$tmp/BrowserKit/Sources/Common/" Sources/Firefox/Common/
rsync -a --delete --exclude '.DS_Store' "$tmp/BrowserKit/Tests/ReduxTests/" Tests/FirefoxReduxTests/
cp "$tmp/LICENSE" Sources/Firefox/LICENSE

find Sources/Firefox/Redux -name '*.swift' -exec sed -i '' 's/^import Common$/import GlenMirrorKit_Firefox_Common/' {} +
find Tests/FirefoxReduxTests -name '*.swift' -exec sed -i '' \
  -e 's/^import Common$/import GlenMirrorKit_Firefox_Common/' \
  -e 's/^@testable import Redux$/@testable import GlenMirrorKit_Firefox_Redux/' \
  -e 's/ReduxTests\./GlenMirrorKit_Firefox_ReduxTests./g' {} +

cp "$tmp/BrowserKit/Package.swift" "$TMPDIR/BrowserKit-upstream-Package.swift"
rm -rf "$tmp"
```

After syncing:
1. Diff `$TMPDIR/BrowserKit-upstream-Package.swift` against `Package.swift` for `swift-tools-version`, platform minimums, or `Dip` / `SwiftyBeaver` / `sentry-cocoa` version changes.
2. Update `Sources/GlenMirrorKit/FirefoxRedux.swift` if new public symbols were added to `Redux`.
3. Build and test with `xcodebuild test -scheme GlenMirrorKit-Package -destination 'platform=iOS Simulator,name=iPhone 18 Pro'`.
4. Update the pinned commit in the table above.
