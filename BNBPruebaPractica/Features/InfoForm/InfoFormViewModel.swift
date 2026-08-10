import Foundation

/// Drives the "Ingresa tus datos" step: field sanitation/validation plus the
/// location-permission gate that must pass before moving on.
@Observable
@MainActor
final class InfoFormViewModel {
    enum LocationPrompt: Equatable {
        case requestPermission
        case settingsRequired
    }

    var celular: String = ""
    var carnet: String = ""
    var complemento: String = ""

    var celularError: String?
    var carnetError: String?
    var complementoError: String?

    var locationPrompt: LocationPrompt?
    var isCheckingPermission: Bool = false

    private let celularValidator: FieldValidating
    private let carnetValidator: FieldValidating
    private let complementoValidator: FieldValidating
    private let locationPermissionService: LocationPermissionServicing
    private let settingsOpener: SystemSettingsOpening
    private let router: Routing

    init(
        celularValidator: FieldValidating,
        carnetValidator: FieldValidating,
        complementoValidator: FieldValidating,
        locationPermissionService: LocationPermissionServicing,
        settingsOpener: SystemSettingsOpening,
        router: Routing
    ) {
        self.celularValidator = celularValidator
        self.carnetValidator = carnetValidator
        self.complementoValidator = complementoValidator
        self.locationPermissionService = locationPermissionService
        self.settingsOpener = settingsOpener
        self.router = router
    }

    func celularChanged(to newValue: String) {
        celular = celularValidator.sanitize(newValue)
    }

    func carnetChanged(to newValue: String) {
        carnet = carnetValidator.sanitize(newValue)
    }

    func complementoChanged(to newValue: String) {
        complemento = complementoValidator.sanitize(newValue)
    }

    /// Validates the form and, only if valid, checks/requests location permission
    /// before letting the flow continue — the "validate permission is enabled,
    /// request it before consuming the service" requirement.
    func didTapSiguiente() async {
        guard validateFields() else { return }
        handle(locationPermissionService.currentAuthorization)
    }

    func didConfirmLocationPrompt() async {
        switch locationPrompt {
        case .requestPermission:
            isCheckingPermission = true
            let status = await locationPermissionService.requestPermission()
            isCheckingPermission = false
            handle(status)
        case .settingsRequired:
            settingsOpener.openAppSettings()
            locationPrompt = nil
        case nil:
            break
        }
    }

    func didCancelLocationPrompt() {
        locationPrompt = nil
    }

    private func validateFields() -> Bool {
        let celularResult = celularValidator.validate(celular)
        let carnetResult = carnetValidator.validate(carnet)
        let complementoResult = complementoValidator.validate(complemento)

        celularError = celularResult.errorMessage
        carnetError = carnetResult.errorMessage
        complementoError = complementoResult.errorMessage

        return celularResult.isValid && carnetResult.isValid && complementoResult.isValid
    }

    private func handle(_ status: LocationAuthorization) {
        switch status {
        case .authorized:
            locationPrompt = nil
            router.push(.authenticationIntro)
        case .notDetermined:
            locationPrompt = .requestPermission
        case .denied:
            locationPrompt = .settingsRequired
        }
    }
}
