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
            url: "https://github.com/livecaller/livecaller-ios-sdk/releases/download/1.0.0/LivecallerSDK.xcframework.zip",
            checksum: "0af9746df21645946c836d621a8a7c0104f7a0ae85e7981ddac2347863afd5bc"
        ),
    ]
)
