// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "TTLock",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(name: "TTLock", targets: ["TTLock"]),
        .library(name: "TTLockDFU", targets: ["TTLockDFU"]),
    ],
    dependencies: [
        // Matches TTLockDFU.podspec: pod 'iOSDFULibrary', '~> 4.14.0'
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
            name: "TTLock",
            dependencies: ["TTLockBinary"],
            path: "Sources/TTLock",
            linkerSettings: [
                .linkedFramework("CoreBluetooth"),
                // Matches TTLock.podspec: s.xcconfig OTHER_LDFLAGS -ObjC
                .unsafeFlags(["-ObjC"]),
            ]
        ),
        .target(
            name: "TTLockDFU",
            dependencies: [
                "TTLock",
                "TTLockDFUBinary",
                .product(name: "NordicDFU", package: "IOS-DFU-Library"),
            ],
            path: "Sources/TTLockDFU",
            linkerSettings: [
                .linkedFramework("CoreBluetooth"),
                .linkedLibrary("z"),
                // Matches TTLockDFU.podspec: s.xcconfig OTHER_LDFLAGS -ObjC
                .unsafeFlags(["-ObjC"]),
            ]
        ),
    ]
)