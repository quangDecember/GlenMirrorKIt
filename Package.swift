// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "GlenMirrorKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "GlenMirrorKit",
            targets: ["GlenMirrorKit"]
        ),
        .library(
            name: "GlenMirrorKit_Firefox_Redux",
            targets: ["GlenMirrorKit_Firefox_Redux"]
        ),
        .library(
            name: "GlenMirrorKit_Firefox_Common",
            targets: ["GlenMirrorKit_Firefox_Common"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/AliSoftware/Dip.git",
            exact: "7.1.1"
        ),
        .package(
            url: "https://github.com/SwiftyBeaver/SwiftyBeaver.git",
            exact: "2.1.1"
        ),
        .package(
            url: "https://github.com/getsentry/sentry-cocoa.git",
            exact: "9.10.0"
        )
    ],
    targets: [
        .target(
            name: "GlenMirrorKit",
            dependencies: [
                "GlenMirrorKit_Firefox_Redux",
                "GlenMirrorKit_Firefox_Common"
            ],
            path: "Sources/GlenMirrorKit"
        ),
        .target(
            name: "GlenMirrorKit_Firefox_Common",
            dependencies: [
                "Dip",
                "SwiftyBeaver",
                .product(name: "Sentry-Dynamic", package: "sentry-cocoa")
            ],
            path: "Sources/Firefox/Common",
            exclude: [
                "README.md",
                "Logger/README.md"
            ]
        ),
        .target(
            name: "GlenMirrorKit_Firefox_Redux",
            dependencies: ["GlenMirrorKit_Firefox_Common"],
            path: "Sources/Firefox/Redux"
        ),
        .testTarget(
            name: "GlenMirrorKit_Firefox_ReduxTests",
            dependencies: [
                "GlenMirrorKit_Firefox_Redux",
                "GlenMirrorKit_Firefox_Common"
            ],
            path: "Tests/FirefoxReduxTests"
        ),
        .testTarget(
            name: "GlenMirrorKitTests",
            dependencies: [
                "GlenMirrorKit",
                "GlenMirrorKit_Firefox_Redux"
            ],
            path: "Tests/GlenMirrorKitTests"
        )
    ]
)
