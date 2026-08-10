import SwiftUI

/// Owns the navigation stack and the root screen's ViewModel. Built once via
/// `init` so re-renders don't discard the form state (see `AppContainer`).
struct RootView: View {
    let container: AppContainer

    @State private var router: Router
    @State private var infoFormViewModel: InfoFormViewModel

    init(container: AppContainer) {
        self.container = container
        let router = Router()
        _router = State(initialValue: router)
        _infoFormViewModel = State(initialValue: container.makeInfoFormViewModel(router: router))
    }

    var body: some View {
        NavigationStack(path: $router.path) {
            InfoFormView(viewModel: infoFormViewModel)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .authenticationIntro:
                        AuthenticationIntroView(viewModel: container.makeAuthenticationIntroViewModel(router: router))
                    }
                }
        }
    }
}
