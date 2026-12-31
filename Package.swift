// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "AdgeistAdvertiserSDK",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AdgeistAdvertiserSDK",
            targets: ["AdgeistAdvertiserSDK"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "AdgeistAdvertiserSDK",
            url: "https://github.com/the-alter-office/adgeist-advertiser-ios-sdk/releases/download/1.5.0-beta.1/AdgeistAdvertiserSDK.xcframework.zip",
            checksum: "77a9710824f0d7e6b50c7d8b21d500e35006c5e890bf66073d3f58bcd716cc1c"
        )
    ]
)
