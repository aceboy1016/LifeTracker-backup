// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LifeTracker",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "LifeTracker",
            targets: ["LifeTracker"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/firebase/firebase-ios-sdk",
            from: "10.18.0"
        )
    ],
    targets: [
        .target(
            name: "LifeTracker",
            dependencies: [
                .product(name: "FirebaseAuth", package: "firebase-ios-sdk"),
                .product(name: "FirebaseFirestore", package: "firebase-ios-sdk"),
                .product(name: "FirebaseFirestoreSwift", package: "firebase-ios-sdk")
            ]
        )
    ]
)