import Foundation

/// Terminal screen of this demo flow — reached only after the info form and
/// location-permission gate both succeed.
@Observable
@MainActor
final class AuthenticationIntroViewModel {
    private let router: Routing

    init(router: Routing) {
        self.router = router
    }

    func didTapSiguiente() {
        router.popToRoot()
    }
}
