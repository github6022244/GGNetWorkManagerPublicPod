// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "GGNetWorkManagerPublic",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GGNetWorkManagerPublic",
            targets: ["GGNetWorkManagerPublic"]
        )
    ],
    dependencies: [
        // 对应podspec依赖，发布使用远端git地址；本地调试改为 .package(path:"../GGAFNetworking")
        .package(url: "https://github.com/github6022244/GGAFNetworking.git", from: "1.1.2"),
        .package(url: "https://github.com/github6022244/GGYTKNetwork.git", from: "0.1.2"),
        // .package(url: "https://github.com/github6022244/GGWindowManager.git", from: "0.1.5")
        .package(path: "../GGWindowManager")
    ],
    targets: [
        .target(
            name: "GGNetWorkManagerPublic",
            dependencies: [
                .product(name: "GGAFNetworking", package: "GGAFNetworking"),
                .product(name: "GGYTKNetwork", package: "GGYTKNetwork"),
                .product(name: "GGWindowManager", package: "GGWindowManager")
            ],
            path: "GGNetWorkManagerPublic/Classes",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
                .linkedFramework("Foundation", .when(platforms: [.iOS])),
                .unsafeFlags(["-ObjC"], .when(platforms: [.iOS]))
            ]
        )
    ]
)
