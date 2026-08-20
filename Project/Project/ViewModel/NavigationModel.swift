import Combine
import Foundation
import SwiftUI

enum Route: Hashable {
    case productDetail(id: String)
}

final class NavigationModel: ObservableObject {
    @Published var path = NavigationPath()

    func navigatePate(with route: Route) {
        path.append(route)
    }

    func back() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    @ViewBuilder
    func destination(with route: Route) -> some View {
        switch route {
        case .productDetail(let id):
            ProductDetailsScreen(id: id)

        }
    }
}
