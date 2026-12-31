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
            url: "https://github.com/the-alter-office/adgeist-advertiser-ios-sdk/releases/download/1.5.0-qa.1/AdgeistAdvertiserSDK.xcframework.zip",
            checksum: "30124c881e75f3eec5744d7f86ccbad55f3998ae77d43810703701c6bde3a7ea"
        )
    ]
)
