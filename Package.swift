// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DeflateKit",
    products: [
        .library(
            name: "DeflateKit",
            targets: ["DeflateKit"],
        ),
    ],
    targets: [
        .systemLibrary(
            name: "CLibdeflate",
            pkgConfig: "libdeflate",
            providers: [
                .brew(["libdeflate"]),
                .apt(["libdeflate-dev"]),
            ],
        ),

        .target(
            name: "DeflateKit",
            dependencies: [
                "CLibdeflate",
            ],
        ),
    ],
    swiftLanguageModes: [.v6]
)
