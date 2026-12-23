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
            url: "https://github.com/the-alter-office/adgeist-advertiser-ios-sdk/releases/download/0.0.12-beta.5/AdgeistAdvertiserSDK.xcframework.zip",
            checksum: "b84a63d9ccf6a6141202c6ee9c7ab2880b50e40e6dcf56eded1261e195dd38d9"
        )
    ]
)
