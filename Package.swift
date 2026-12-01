// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorFacebookAnalytics",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorFacebookAnalytics",
            targets: ["FacebookAnalyticsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(
            name: "facebook-ios-sdk",
            url: "https://github.com/facebook/facebook-ios-sdk.git",
            .upToNextMajor(from: "19.0.1"))
    ],
    targets: [
        .target(
            name: "FacebookAnalyticsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "FacebookCore", package: "facebook-ios-sdk")
            ],
            path: "ios/Sources/FacebookAnalyticsPlugin"),
        .testTarget(
            name: "FacebookAnalyticsPluginTests",
            dependencies: ["FacebookAnalyticsPlugin"],
            path: "ios/Tests/FacebookAnalyticsPluginTests")
    ]
)
