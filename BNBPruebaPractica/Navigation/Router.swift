import SwiftUI

/// Abstraction ViewModels depend on so navigation is mockable in tests,
/// mirroring how Coordinators are driven through a typed transition in the UIKit app.
@MainActor
protocol Routing: AnyObject {
    func push(_ route: Route)
    func pop()
    func popToRoot()
}

@Observable
@MainActor
final class Router: Routing {
    var path = NavigationPath()

    func push(_ route: Route) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}
