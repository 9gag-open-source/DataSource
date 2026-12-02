// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "DataSource",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "DataSource", targets: ["DataSource"]),
    ],
    dependencies: [
        .package(url: "https://github.com/9gag-open-source/ReactiveSwift.git", exact: "6.7.0-9gag1"),
    ],
    targets: [
        .target(
            name: "DataSource",
            dependencies: [
                .product(name: "ReactiveSwift", package: "ReactiveSwift"),
            ],
            path: "DataSource",
            exclude: ["Info.plist", "DataSource.h"]
        ),
    ]
)
