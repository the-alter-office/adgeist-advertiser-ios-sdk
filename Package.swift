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
            url: "https://github.com/the-alter-office/adgeist-advertiser-ios-sdk/releases/download/1.5.0/AdgeistAdvertiserSDK.xcframework.zip",
            checksum: "e5b971b6f15fcb727050a1fb003a2fd66d942e5d0c7ae661cc9aa8eceb6a7b16"
        )
    ]
)
