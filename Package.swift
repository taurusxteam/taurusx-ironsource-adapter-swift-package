// swift-tools-version: 5.6

import PackageDescription

let package = Package(
    name: "TaurusxIronSourceAdapter",
    platforms: [.iOS("12.0")],

    products: [
        .library(
            name: "TaurusxIronSourceAdapter",
            targets: ["TaurusxIronSourceAdapterTarget"]
        )
    ],

    dependencies: [
        .package(
            url: "https://github.com/taurusxteam/taurusx-ads-swift-package.git",
            from: "1.21.1"
        ),
        .package(
            url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git",
            exact: "9.8.0"
        )
    ],

    targets: [
        .target(
            name: "TaurusxIronSourceAdapterTarget",
            dependencies: [
                .target(name: "TaxIronSourceAdapter"),
                .product(
                    name: "TaurusxAdsSDK",
                    package: "taurusx-ads-swift-package"
                ),
                .product(
                    name: "UnityMediationSDK",
                    package: "LevelPlay-Swift-Package"
                )
            ],
            path: "TaurusxIronSourceAdapterTarget"
        ),
        .binaryTarget(
            name: "TaxIronSourceAdapter",
            url: "https://github.com/taurusxteam/taurusx-ironsource-adapter-swift-package/releases/download/1.3.0/TaxIronSourceAdapter.zip",
            checksum: "1e3493a8fa7b13095f16af17e4af39f545f17bb9a66bd8644c8e1e640e7d7846"
        )
    ]
)
