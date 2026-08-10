@testable import BNBPruebaPractica

@MainActor
final class MockRouter: Routing {
    private(set) var pushedRoutes: [Route] = []
    private(set) var popCount = 0
    private(set) var popToRootCount = 0

    func push(_ route: Route) {
        pushedRoutes.append(route)
    }

    func pop() {
        popCount += 1
    }

    func popToRoot() {
        popToRootCount += 1
    }
}
