import Testing
@testable import BNBPruebaPractica

@MainActor
struct InfoFormViewModelTests {

    private func makeViewModel(
        locationAuthorization: LocationAuthorization = .authorized,
        requestPermissionResult: LocationAuthorization? = nil
    ) -> (
        viewModel: InfoFormViewModel,
        router: MockRouter,
        locationService: MockLocationPermissionService,
        settingsOpener: MockSettingsOpener
    ) {
        let router = MockRouter()
        let locationService = MockLocationPermissionService(
            currentAuthorization: locationAuthorization,
            requestPermissionResult: requestPermissionResult
        )
        let settingsOpener = MockSettingsOpener()
        let viewModel = InfoFormViewModel(
            celularValidator: RuleBasedFieldValidator.celular,
            carnetValidator: RuleBasedFieldValidator.carnet,
            complementoValidator: RuleBasedFieldValidator.complemento,
            locationPermissionService: locationService,
            settingsOpener: settingsOpener,
            router: router
        )
        return (viewModel, router, locationService, settingsOpener)
    }

    @Test func invalidFieldsBlockSubmissionAndSetErrors() async {
        let (viewModel, router, _, _) = makeViewModel()
        viewModel.carnet = "4123456789"

        await viewModel.didTapSiguiente()

        #expect(viewModel.celularError != nil)
        #expect(router.pushedRoutes.isEmpty)
    }

    @Test func validFieldsWithAuthorizedLocationPushesAuthenticationIntro() async {
        let (viewModel, router, locationService, _) = makeViewModel(locationAuthorization: .authorized)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"

        await viewModel.didTapSiguiente()

        #expect(router.pushedRoutes == [.authenticationIntro])
        #expect(viewModel.locationPrompt == nil)
        #expect(locationService.requestPermissionCallCount == 0)
    }

    @Test func validFieldsWithUndeterminedLocationShowsRequestPrompt() async {
        let (viewModel, router, _, _) = makeViewModel(locationAuthorization: .notDetermined)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"

        await viewModel.didTapSiguiente()

        #expect(viewModel.locationPrompt == .requestPermission)
        #expect(router.pushedRoutes.isEmpty)
    }

    @Test func confirmingRequestPromptGrantedPushesAuthenticationIntro() async {
        let (viewModel, router, locationService, _) = makeViewModel(
            locationAuthorization: .notDetermined,
            requestPermissionResult: .authorized
        )
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"
        await viewModel.didTapSiguiente()

        await viewModel.didConfirmLocationPrompt()

        #expect(locationService.requestPermissionCallCount == 1)
        #expect(router.pushedRoutes == [.authenticationIntro])
        #expect(viewModel.locationPrompt == nil)
    }

    @Test func confirmingRequestPromptDeniedSwitchesToSettingsPrompt() async {
        let (viewModel, router, _, _) = makeViewModel(
            locationAuthorization: .notDetermined,
            requestPermissionResult: .denied
        )
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"
        await viewModel.didTapSiguiente()

        await viewModel.didConfirmLocationPrompt()

        #expect(viewModel.locationPrompt == .settingsRequired)
        #expect(router.pushedRoutes.isEmpty)
    }

    @Test func deniedLocationShowsSettingsPromptAndConfirmingOpensSettings() async {
        let (viewModel, _, _, settingsOpener) = makeViewModel(locationAuthorization: .denied)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"
        await viewModel.didTapSiguiente()
        #expect(viewModel.locationPrompt == .settingsRequired)

        await viewModel.didConfirmLocationPrompt()

        #expect(settingsOpener.openAppSettingsCallCount == 1)
        #expect(viewModel.locationPrompt == nil)
    }

    @Test func complementoCanBeLeftEmptySinceItIsOptional() async {
        let (viewModel, router, _, _) = makeViewModel(locationAuthorization: .authorized)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"

        await viewModel.didTapSiguiente()

        #expect(viewModel.complementoError == nil)
        #expect(router.pushedRoutes == [.authenticationIntro])
    }

    @Test func complementoIsValidatedWhenProvided() async {
        let (viewModel, router, _, _) = makeViewModel(locationAuthorization: .authorized)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"
        viewModel.complemento = "1"

        await viewModel.didTapSiguiente()

        #expect(viewModel.complementoError != nil)
        #expect(router.pushedRoutes.isEmpty)
    }

    @Test func cancelingLocationPromptClearsIt() async {
        let (viewModel, _, _, _) = makeViewModel(locationAuthorization: .notDetermined)
        viewModel.celular = "71234567"
        viewModel.carnet = "4123456789"
        await viewModel.didTapSiguiente()
        #expect(viewModel.locationPrompt != nil)

        viewModel.didCancelLocationPrompt()

        #expect(viewModel.locationPrompt == nil)
    }
}
