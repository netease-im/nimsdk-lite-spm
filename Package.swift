// swift-tools-version:5.7
import PackageDescription

func remoteBinary(_ name: String, url: String, checksum: String) -> Target {
    .binaryTarget(
        name: name,
        url: url,
        checksum: checksum
    )
}

let commonLinkerSettings: [LinkerSetting] = [
    .linkedFramework("SystemConfiguration"),
    .linkedFramework("AVFoundation"),
    .linkedFramework("CoreTelephony"),
    .linkedFramework("AudioToolbox"),
    .linkedFramework("CoreMedia"),
    .linkedFramework("VideoToolbox"),
    .linkedLibrary("sqlite3"),
    .linkedLibrary("z"),
    .linkedLibrary("c++"),
    .linkedLibrary("resolv"),
]

let package = Package(
    name: "NIMSDK_LITE",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "NIMSDK_LITE", targets: ["NIMSDK_LITE_NOS"]),
        .library(name: "NOS", targets: ["NIMSDK_LITE_NOS"]),
        .library(name: "FCS", targets: ["NIMSDK_LITE_FCS"]),
        .library(name: "QChat", targets: ["NIMSDK_LITE_QChat"]),
        .library(name: "FTS", targets: ["NIMSDK_LITE_FTS"]),
    ],
    targets: [
        .target(
            name: "NIMSDK_LITE_NOS",
            dependencies: [
                "NIMSDK",
                "NIMSocketRocket",
                "NIMQuic",
                "NIMHA"
            ],
            path: "Sources/NOS",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_LITE_FCS",
            dependencies: [
                "NIMSDK",
                "NIMSocketRocket",
                "NIMQuic",
                "NIMHA",
                "NIMAWSCore",
                "NIMAWSS3"
            ],
            path: "Sources/FCS",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_LITE_QChat",
            dependencies: [
                "NIMQChat"
            ],
            path: "Sources/QChat",
            linkerSettings: commonLinkerSettings
        ),
        .target(
            name: "NIMSDK_LITE_FTS",
            dependencies: [
                "NIMDBEx"
            ],
            path: "Sources/FTS",
            linkerSettings: commonLinkerSettings
        ),
        remoteBinary("NIMSDK", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMSDK.xcframework.zip", checksum: "810a59f508bdd807eaf321d6843ea0976fea2c72a41195bdf68c60bdb3e9a798"),
        remoteBinary("NIMSocketRocket", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMSocketRocket.xcframework.zip", checksum: "e0cad6df840001752a99df4b9e21971e6784ad6a846ce2c7c282197a5ce5b2b6"),
        remoteBinary("NIMQuic", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMQuic.xcframework.zip", checksum: "55a8dfb29e7df465da696760c2f908e1ffbad6b3859269f0f49cce03b6f1a7d8"),
        remoteBinary("NIMHA", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMHA.xcframework.zip", checksum: "3c8b5251885beacc003a943cd02099bdbf6d6d80be58e6ec22455153258df12b"),
        remoteBinary("NIMAWSCore", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMAWSCore.xcframework.zip", checksum: "1bf587340cdf31fc80e0c52f83fd2d6193270a65bf4c2c87347d1b3e2e303b47"),
        remoteBinary("NIMAWSS3", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMAWSS3.xcframework.zip", checksum: "20931e406ee4c0cc21e24287bf6be0ea642b86f31b5ef38036ff1d20e291dbdb"),
        remoteBinary("NIMQChat", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMQChat.xcframework.zip", checksum: "08c9c3e081abf8972c2aee0646697e67940f948e7e0eb145503fe7c90e09934a"),
        remoteBinary("NIMDBEx", url: "https://yx-web-nosdn.netease.im/package/1798182531537/NIM_iOS_SDK_v10.11.20_e5b5bfa/NIMDBEx.xcframework.zip", checksum: "6f6555f71b8ad9c24d6f0eae0a3afdb1f2a4f33baa8f1d9775def98d9062fc4a"),
    ]
)
