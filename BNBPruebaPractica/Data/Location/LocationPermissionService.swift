import CoreLocation

/// CoreLocation-backed `LocationPermissionServicing`. Bridges the delegate-based
/// authorization callback into `async/await` via a single in-flight continuation.
@MainActor
final class LocationPermissionService: NSObject, LocationPermissionServicing {
    private let manager: CLLocationManager
    private var pendingContinuation: CheckedContinuation<LocationAuthorization, Never>?

    override init() {
        manager = CLLocationManager()
        super.init()
        manager.delegate = self
    }

    var currentAuthorization: LocationAuthorization {
        Self.map(manager.authorizationStatus)
    }

    func requestPermission() async -> LocationAuthorization {
        guard manager.authorizationStatus == .notDetermined else {
            return currentAuthorization
        }

        return await withCheckedContinuation { continuation in
            pendingContinuation = continuation
            manager.requestWhenInUseAuthorization()
        }
    }

    private static func map(_ status: CLAuthorizationStatus) -> LocationAuthorization {
        switch status {
        case .authorizedAlways, .authorizedWhenInUse:
            return .authorized
        case .denied, .restricted:
            return .denied
        case .notDetermined:
            return .notDetermined
        @unknown default:
            return .notDetermined
        }
    }
}

extension LocationPermissionService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard let continuation = pendingContinuation else { return }
        pendingContinuation = nil
        continuation.resume(returning: Self.map(manager.authorizationStatus))
    }
}
