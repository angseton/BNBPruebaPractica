@testable import BNBPruebaPractica

@MainActor
final class MockLocationPermissionService: LocationPermissionServicing {
    var currentAuthorization: LocationAuthorization
    var requestPermissionResult: LocationAuthorization
    private(set) var requestPermissionCallCount = 0

    init(currentAuthorization: LocationAuthorization, requestPermissionResult: LocationAuthorization? = nil) {
        self.currentAuthorization = currentAuthorization
        self.requestPermissionResult = requestPermissionResult ?? currentAuthorization
    }

    func requestPermission() async -> LocationAuthorization {
        requestPermissionCallCount += 1
        currentAuthorization = requestPermissionResult
        return requestPermissionResult
    }
}
