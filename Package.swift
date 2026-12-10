// swift-tools-version:5.8

import PackageDescription

let package = Package(
    name: "MPVKit",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15)],
    products: [
        .library(
            name: "MPVKit",
            targets: ["_MPVKit"]
        ),
    ],
    targets: [
        .target(
            name: "_MPVKit",
            dependencies: [
                "Libmpv", "_FFmpeg", "Libuchardet", "Libbluray",
                .target(name: "Libluajit", condition: .when(platforms: [.macOS])),
            ],
            path: "Sources/_MPVKit",
            // The licence texts of every component the package links (scripts/licenses.py apple). Every app that
            // links MPVKit embeds them in MPVKit__MPVKit.bundle under licenses/<component>/.
            resources: [.copy("licenses")],
            linkerSettings: [
                .linkedFramework("Accelerate"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreImage"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("Metal"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS, .tvOS])),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg",
            dependencies: [
                "Libavcodec", "Libavdevice", "Libavfilter", "Libavformat", "Libavutil", "Libswresample", "Libswscale",
                "Libssl", "Libcrypto", "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz",
                "MoltenVK", "Libshaderc_combined", "lcms2", "Libplacebo", "Libdovi", "Libunibreak",
                "Libdav1d", "Libuavs3d"
            ],
            path: "Sources/_FFmpeg",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreText"),
                .linkedFramework("Metal"),
                .linkedFramework("Security"),
                .linkedFramework("VideoToolbox"),
                .linkedLibrary("bz2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("expat"),
                .linkedLibrary("resolv"),
                .linkedLibrary("xml2"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),

        //AUTO_GENERATE_TARGETS_BEGIN//

        .binaryTarget(
            name: "Libunibreak",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip",
            checksum: "001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c"
        ),

        .binaryTarget(
            name: "Libfreetype",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip",
            checksum: "f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c"
        ),

        .binaryTarget(
            name: "Libfribidi",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip",
            checksum: "4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743"
        ),

        .binaryTarget(
            name: "Libharfbuzz",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip",
            checksum: "91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b"
        ),

        .binaryTarget(
            name: "Libass",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libass-b694b530893e.xcframework.zip",
            checksum: "b3573eaf3e3c4c979d57cd0da79e3fd0ef18cce32eeffab0748b4993d0c88b71"
        ),

        .binaryTarget(
            name: "Libbluray",
            url: "https://github.com/mpvkit/libbluray-build/releases/download/1.4.0/Libbluray.xcframework.zip",
            checksum: "bc037d34e2b0b5ab7f202fb371f5fb298136cc66fdf406c2172185d06f53f18d"
        ),

        .binaryTarget(
            name: "Libcrypto",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libcrypto-5f80f64dd74d.xcframework.zip",
            checksum: "b1147e8ef1ce59b1cc2ff1096cec9228d74f26dc7b32d99f09e0444fd801211c"
        ),
        .binaryTarget(
            name: "Libssl",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libssl-5f80f64dd74d.xcframework.zip",
            checksum: "a99b6c21e941b960e3de4008ed105319257634060996f362779ad7ecec5b0a72"
        ),

        .binaryTarget(
            name: "Libuavs3d",
            url: "https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-fix/Libuavs3d.xcframework.zip",
            checksum: "bd5256081486d16c51c868d755bf70266c424b54c895269580de44ec6707f789"
        ),

        .binaryTarget(
            name: "Libdovi",
            url: "https://github.com/mpvkit/libdovi-build/releases/download/3.3.2/Libdovi.xcframework.zip",
            checksum: "e693e239808350868e79c5448ef9f02e2716bc822dd8632a41a368a1eae5ca7d"
        ),

        .binaryTarget(
            name: "MoltenVK",
            url: "https://github.com/mpvkit/moltenvk-build/releases/download/1.4.1/MoltenVK.xcframework.zip",
            checksum: "9bd1ca1e4563bacd25d6e55d37b10341d50b2601bc2684bc332188e79daa2b79"
        ),

        .binaryTarget(
            name: "Libshaderc_combined",
            url: "https://github.com/mpvkit/libshaderc-build/releases/download/2025.5.0/Libshaderc_combined.xcframework.zip",
            checksum: "758047b615708575b580eb960a2d083f760a29dc462d6eaa360416c946ce433b"
        ),

        .binaryTarget(
            name: "lcms2",
            url: "https://github.com/mpvkit/lcms2-build/releases/download/2.17.0/lcms2.xcframework.zip",
            checksum: "dc0dce0606f6ab6841a8ec5a6bd4448e2f3ef00661a050460f806c9393dc6982"
        ),

        .binaryTarget(
            name: "Libplacebo",
            url: "https://github.com/mpvkit/libplacebo-build/releases/download/7.351.0-2512/Libplacebo.xcframework.zip",
            checksum: "3b2bd57b82549566963effadf0891a141448d9f89c7d48fca0b8f823b854bac6"
        ),

        .binaryTarget(
            name: "Libdav1d",
            url: "https://github.com/edde746/libdav1d-build/releases/download/1.5.3-neon/Libdav1d.xcframework.zip",
            checksum: "7965ecf274af5448fa830bc1fec4e78257cf1d7509ed1cd95e32023b7bdff965"
        ),

        .binaryTarget(
            name: "Libavcodec",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libavcodec-942b8b6499ce.xcframework.zip",
            checksum: "d0c79b9ed3fa1b5925a3058043aed11d08cf2b2bba4200d08ec740f19a9aebe7"
        ),
        .binaryTarget(
            name: "Libavdevice",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libavdevice-942b8b6499ce.xcframework.zip",
            checksum: "c2d09590eb0fd3275713bee26e4e1dae3a5e2be664a242278e467c1594e8bb68"
        ),
        .binaryTarget(
            name: "Libavformat",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libavformat-942b8b6499ce.xcframework.zip",
            checksum: "4754fed69276e0010ccdd6b0a7d3af8d6506c6654446f7ee2830b33a54a24898"
        ),
        .binaryTarget(
            name: "Libavfilter",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libavfilter-942b8b6499ce.xcframework.zip",
            checksum: "e7a1b9ebbccf3f1fcbe90444f9adb42e6454aab410ed4c2956981a9b66a8254e"
        ),
        .binaryTarget(
            name: "Libavutil",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libavutil-942b8b6499ce.xcframework.zip",
            checksum: "14fe8e2c303c32d30ff69dd5cca79d1574b02766f729de9ff3ff6228282e3e8a"
        ),
        .binaryTarget(
            name: "Libswresample",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libswresample-942b8b6499ce.xcframework.zip",
            checksum: "1ab4e79a1c489f50787cb7af297943db7d78b4f4f81e136f8c0f1565e44cff17"
        ),
        .binaryTarget(
            name: "Libswscale",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libswscale-942b8b6499ce.xcframework.zip",
            checksum: "86339b4fa28ae918ae528268f546c7a64d1f2fb11be30d6884c3e64b2cf1048e"
        ),

        .binaryTarget(
            name: "Libuchardet",
            url: "https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip",
            checksum: "503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7"
        ),

        .binaryTarget(
            name: "Libluajit",
            url: "https://github.com/mpvkit/libluajit-build/releases/download/2.1.0-xcode/Libluajit.xcframework.zip",
            checksum: "8e76f267ee100ff5f3bbde7641b2240566df722241cdf8e135be7ef3d29e237a"
        ),

        .binaryTarget(
            name: "Libmpv",
            url: "https://github.com/CaldwellOne/mpv-build/releases/download/binaries-55ddb54638d0/Libmpv-affa6df17b18.xcframework.zip",
            checksum: "a041af8005b4d557d5206f17e0a83db49e2661b46dbdb490190ce9e7db894451"
        ),
        //AUTO_GENERATE_TARGETS_END//
    ]
)
