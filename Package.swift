// swift-tools-version:5.9
import PackageDescription
let package = Package(
  name: "NestAdsPartnerMoloco",
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(
      name: "NestAdsPartnerMoloco",
      targets: ["NestAdsPartnerMolocoWrapper"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/wisebirds/nestads-partner-ios-sdk-core", from: "1.4.1"),
    .package(url: "https://github.com/moloco/moloco-sdk-ios-spm.git", "4.13.0"..<"5.0.0")
  ],
  targets: [
    .binaryTarget(
      name: "NestAdsPartnerMoloco",
      url: "https://github.com/wisebirds/nestads-partner-ios-sdk-moloco/releases/download/1.2.0/NestAdsPartnerMoloco.xcframework.zip",
      checksum: "2dfcfd74a13441aed2f0b1009bbb9a2a7ae183ea6c0ac7b247885c63af90e85e"
    ),
    .target(
      name: "NestAdsPartnerMolocoWrapper",
      dependencies: [
        "NestAdsPartnerMoloco",
        .product(name: "NestAdsPartnerCore", package: "nestads-partner-ios-sdk-core"),
        .product(name: "MolocoSDK", package: "moloco-sdk-ios-spm")
      ],
      path: "Sources/Wrapper"
    )
  ]
)
