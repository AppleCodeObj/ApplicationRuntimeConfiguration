// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "ApplicationRuntimeConfiguration",
    platforms: [.iOS(.v16)],
    products: [.library(name: "ApplicationRuntimeConfiguration", type: .static, targets: ["ApplicationRuntimeConfiguration"])],
    targets: [.target(name: "ApplicationRuntimeConfiguration")]
)
