// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "cordova-plugin-spm-test",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "cordova-plugin-spm-test", targets: ["cordova-plugin-spm-test"])
    ],
    dependencies: [
        .package(url: "https://github.com/apache/cordova-ios.git", branch: "master"),
        .package(url: "https://github.com/kishikawakatsumi/KeychainAccess.git", from: "4.2.2")
    ],
    targets: [
        .target(
            name: "cordova-plugin-spm-test",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "KeychainAccess", package: "KeychainAccess")
            ],
            path: "src/ios"
        )
    ]
)
