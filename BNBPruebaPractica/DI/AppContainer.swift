import Foundation

/// Simple manual dependency container: builds shared services once and hands out
/// ViewModels wired via constructor injection. No DI framework involved.
@MainActor
final class AppContainer {
    private let locationPermissionService: LocationPermissionServicing
    private let settingsOpener: SystemSettingsOpening

    init(
        locationPermissionService: LocationPermissionServicing? = nil,
        settingsOpener: SystemSettingsOpening? = nil
    ) {
        self.locationPermissionService = locationPermissionService ?? LocationPermissionService()
        self.settingsOpener = settingsOpener ?? UIKitSettingsOpener()
    }

    func makeInfoFormViewModel(router: Routing) -> InfoFormViewModel {
        InfoFormViewModel(
            celularValidator: RuleBasedFieldValidator.celular,
            carnetValidator: RuleBasedFieldValidator.carnet,
            complementoValidator: RuleBasedFieldValidator.complemento,
            locationPermissionService: locationPermissionService,
            settingsOpener: settingsOpener,
            router: router
        )
    }

    func makeAuthenticationIntroViewModel(router: Routing) -> AuthenticationIntroViewModel {
        AuthenticationIntroViewModel(router: router)
    }
}
