// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LivecallerSDK",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "LivecallerSDK", targets: ["LivecallerSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "LivecallerSDK",
            url: "https://github.com/livecaller/livecaller-ios-sdk/releases/download/1.0.1/LivecallerSDK.xcframework.zip",
            checksum: "7ed0945bfb58c4116a6754ecc532c41ea7c6b16a88dcc138e9915568c8887c61"
        ),
    ]
)
