// swift-tools-version:6.2

import Foundation
import PackageDescription

let package = Package(
  name: "Logger",
  defaultLocalization: "en",

  platforms: [
    .macOS(.v15),
    .macCatalyst(.v18),
    .iOS(.v18),
    .tvOS(.v18),
    .watchOS(.v11),
    .custom(
      "Ubuntu", versionString: "22.04"
    ),
  ],

  products: [
    .library(
      name: "Logger",
      targets: ["Logger"]
    ),

    .library(
      name: "LoggerUI",
      targets: ["LoggerUI"]
    ),
  ],

  dependencies: [
    .package(url: "https://github.com/elegantchaos/ChaosTesting.git", from: "2.0.0")
  ],

  targets: [
    .target(
      name: "Logger",
      dependencies: []
    ),

    .target(
      name: "LoggerUI",
      dependencies: [
        "Logger"
      ],
      resources: [
        .process("Resources")
      ]
    ),

    .testTarget(
      name: "LoggerTests",
      dependencies: [
        "Logger",
        "LoggerUI",
        // ChaosTesting's helpers are only used by the SwiftUI-backed tests, which Linux skips.
        .product(
          name: "ChaosTesting", package: "ChaosTesting",
          condition: .when(platforms: [.macOS, .macCatalyst, .iOS, .tvOS, .watchOS])),
      ]
    ),
  ]
)
