// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-AF",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-AFSDK", targets: ["MKLoRaWAN-AFSDK"]),
        .library(name: "MKLoRaWAN-AF", targets: ["MKLoRaWAN-AF"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKFilterPagesModule.git", from: "0.0.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/LoRaCommonModule.git", from: "0.1.52"),
        .package(url: "https://github.com/nordicsemi/IOS-DFU-Library.git", from: "4.17.0"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-AFSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-AF/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-AF",
            dependencies: [
                "MKLoRaWAN-AFSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                "MKFilterPagesModule",
                .product(name: "MKLoRaCommonModule", package: "LoRaCommonModule"),
                .product(name: "NordicDFU", package: "ios-dfu-library"),
            ],
            path: "MKLoRaWAN-AF",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/DatabaseManager/LogDatabase"),
                .headerSearchPath("Classes/DatabaseManager/SyncDatabase"),
                .headerSearchPath("Classes/Expand/ReportTimePointCell"),
                .headerSearchPath("Classes/Expand/TextButtonCell"),
                .headerSearchPath("Classes/Expand/TimingModeAddCell"),
                .headerSearchPath("Classes/Functions/ScanTimePointModel"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Controller"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/View"),
                .headerSearchPath("Classes/Functions/BleGatewaySettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/BleGatewaySettingsPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Controller"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Protocol"),
                .headerSearchPath("Classes/Functions/FilterSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/FilterSettingPage/Model"),
                .headerSearchPath("Classes/Functions/FilterSettingPage/View"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model"),
                .headerSearchPath("Classes/Functions/IndicatorSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorSettingPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Controller"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Model"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SelftestPage/Controller"),
                .headerSearchPath("Classes/Functions/SelftestPage/Model"),
                .headerSearchPath("Classes/Functions/SelftestPage/View"),
                .headerSearchPath("Classes/Functions/THSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/THSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
