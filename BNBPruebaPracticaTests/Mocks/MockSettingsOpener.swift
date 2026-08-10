@testable import BNBPruebaPractica

@MainActor
final class MockSettingsOpener: SystemSettingsOpening {
    private(set) var openAppSettingsCallCount = 0

    func openAppSettings() {
        openAppSettingsCallCount += 1
    }
}
