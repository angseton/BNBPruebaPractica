import Foundation

enum LocationAuthorization {
    case notDetermined
    case authorized
    case denied
}

/// Abstraction over CoreLocation so features/tests never talk to `CLLocationManager` directly.
@MainActor
protocol LocationPermissionServicing: AnyObject {
    var currentAuthorization: LocationAuthorization { get }
    /// Triggers the system permission dialog when status is `.notDetermined`.
    /// Returns the resulting status without prompting again otherwise.
    func requestPermission() async -> LocationAuthorization
}
