// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ConcordSDK",
    platforms: [.iOS(.v14)],
    products: [
        .library(name: "ConcordSDK", targets: ["ConcordSDK", "ConcordSDKPrivacy"]),
    ],
    targets: [
        .binaryTarget(
            name: "ConcordSDK",
            url: "https://github.com/concord-tech/concord-ios-sdk/releases/download/v0.1.0/ConcordSDK.xcframework.zip",
            checksum: "644606cd646eb7f8b5aab7a07e016fde88a4a6fc367e7f7003c2b5c6a8dd0094"
        ),
        .target(
            name: "ConcordSDKPrivacy",
            path: "Sources/ConcordSDKPrivacy",
            resources: [.copy("PrivacyInfo.xcprivacy")]
        ),
    ]
)
