import Foundation

/// Abstracts "jump to the app's Settings page" so ViewModels stay UIKit-free and testable.
@MainActor
protocol SystemSettingsOpening {
    func openAppSettings()
}
