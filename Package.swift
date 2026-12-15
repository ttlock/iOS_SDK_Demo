// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "TTLock",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        // Product name stays TTLock; wrapper target must NOT be named TTLock / TTLockDFU
        // or it shadows the xcframework modules and `import TTLock` sees an empty Swift module.
        .library(name: "TTLock", targets: ["TTLockWrapper"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/NordicSemiconductor/IOS-DFU-Library.git",
            .upToNextMajor(from: "4.14.0")
        ),
    ],
    targets: [
        .binaryTarget(
            name: "TTLockBinary",
            path: "TTLockFrameworks/TTLock.xcframework"
        ),
        .binaryTarget(
            name: "TTLockDFUBinary",
            path: "TTLockFrameworks/TTLockDFU.xcframework"
        ),
        .target(
            name: "TTLockWrapper",
            dependencies: [
                "TTLockBinary",
                "TTLockDFUBinary",
                .product(name: "NordicDFU", package: "IOS-DFU-Library"),
            ],
            path: "Sources/TTLockWrapper",
            // Do not use .unsafeFlags(["-ObjC"]): SwiftPM forbids depending on packages
            // that declare unsafe flags. Apps must add -ObjC themselves (see README).
            linkerSettings: [
                .linkedFramework("CoreBluetooth"),
                .linkedLibrary("z"),
            ]
        ),
    ]
)
