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
        remoteBinary("NIMSDK", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMSDK.xcframework.zip", checksum: "88e77b2c246924d0b770d4539417613ff4ce4e0e9d97f3bb89ef03150c857421"),
        remoteBinary("NIMSocketRocket", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMSocketRocket.xcframework.zip", checksum: "876fea9a8af7bb72cd5c4f9791a4f5b2fa262874f4bdc17a675023cc7b834a06"),
        remoteBinary("NIMQuic", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMQuic.xcframework.zip", checksum: "967fcb733fee7769ee3c27badc2b0a40444b04be86b246f28e92df094e954252"),
        remoteBinary("NIMHA", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMHA.xcframework.zip", checksum: "7ef1b13ea01a26a47ecb408d75be370d0c6a0a8aa164d51570b0a581fdd2fb7b"),
        remoteBinary("NIMAWSCore", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMAWSCore.xcframework.zip", checksum: "8098483275f255bede94dae598c9d58da59f0ce2c83c594a2e12f17ad214e1bb"),
        remoteBinary("NIMAWSS3", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMAWSS3.xcframework.zip", checksum: "1ebb86d2758b2e530667a18805aaff20b637136eac726d978dae9eee843e06bd"),
        remoteBinary("NIMQChat", url: "https://yx-web-nosdn.netease.im/package/1798535810144/NIM_iOS_SDK_v9.21.21_7187b04/NIMQChat.xcframework.zip", checksum: "c2bf78f1d1e04a773365565c75b6df83ba39d2e41c84d80f7a218a59eee0c7a2"),
    ]
)
