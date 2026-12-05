import UIKit

public enum RuntimeLoginIssue: LocalizedError {
    case unavailableConfiguration
    case invalidEndpoint
    case endpointTimedOut
    case configurationReplaced
    case endpointProviderFailed(Error)
    case transportFailed(Error)
    case malformedResponse

    public var errorDescription: String? {
        switch self {
        case .unavailableConfiguration: return "The login service has not been configured."
        case .invalidEndpoint: return "The login address is invalid."
        case .endpointTimedOut: return "Getting the login address timed out. Please try again."
        case .configurationReplaced: return "The login configuration changed. Please try again."
        case .endpointProviderFailed: return "Could not get the login address. Please check your network and try again."
        case .transportFailed: return "Could not sign in. Please try again."
        case .malformedResponse: return "The login service returned an invalid response."
        }
    }
}

@MainActor
public enum RuntimeConfigurationCenter {
    public typealias EndpointProvider = @MainActor () async throws -> URL?

    public struct Settings {
        public let launchImage: UIImage?
        public let loginEndpointProvider: EndpointProvider?
        public let loginEndpointTimeout: TimeInterval
        public let makeLoginViewController: @MainActor () -> UIViewController

        public init(launchImage: UIImage?, loginEndpointProvider: EndpointProvider? = nil,
                    loginEndpointTimeout: TimeInterval = 20,
                    makeLoginViewController: @escaping @MainActor () -> UIViewController) {
            self.launchImage = launchImage
            self.loginEndpointProvider = loginEndpointProvider
            self.loginEndpointTimeout = loginEndpointTimeout
            self.makeLoginViewController = makeLoginViewController
        }
    }

    private static var storedSettings: Settings?
    private(set) public static var configurationIdentifier = UUID()

    public static func configure(_ settings: Settings) {
        storedSettings = settings
        configurationIdentifier = UUID()
    }

    public static func snapshot() -> (Settings, UUID)? {
        guard let storedSettings else {
            return nil
        }
        return (storedSettings, configurationIdentifier)
    }

    public static func requireSettings() -> Settings {
        guard let storedSettings else {
            preconditionFailure("Call RuntimeConfigurationCenter.configure before using the SDK.")
        }
        return storedSettings
    }
}
