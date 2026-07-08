// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "WaveAudiOoh",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "WaveAudiOoh", targets: ["WaveAudiOoh"]),
        .executable(name: "WaveAudiOohApp", targets: ["WaveAudiOohApp"])
    ],
    targets: [
        .target(
            name: "WaveAudiOoh",
            resources: [
                .process("MetalShaders/Shaders.metal")
            ]
        ),
        .executableTarget(
            name: "WaveAudiOohApp",
            dependencies: ["WaveAudiOoh"],
            resources: [
                .process("Info.plist")
            ]
        ),
        .testTarget(name: "WaveAudiOohTests", dependencies: ["WaveAudiOoh"])
    ]
)
