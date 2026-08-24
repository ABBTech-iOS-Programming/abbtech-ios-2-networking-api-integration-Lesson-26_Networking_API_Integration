import Combine
import Foundation

@MainActor
final class FetchViewModel: ObservableObject {

    @Published private(set) var products: [Product] = []
    @Published private(set) var categories: CategoriesResponse = []

    @Published var selectedCategory: String? = nil
    @Published var searchText: String = ""

    @Published private(set) var isLoading = false

    private let baseURL = "https://dummyjson.com/products"

    var filteredProducts: [Product] {
        let query =
            searchText
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !query.isEmpty else {
            return products
        }

        return products.filter {
            ($0.title ?? "")
                .localizedCaseInsensitiveContains(query)
        }
    }

    func loadInitialData() async {
        isLoading = true
        defer { isLoading = false }

        async let categoriesTask = fetchCategories()
        async let productsTask = fetchProducts()

        do {
            categories = try await categoriesTask
            products = try await productsTask
        } catch {
            print("Initial data error:", error)
        }
    }

    func selectCategory(_ category: String?) async {
        selectedCategory = category

        isLoading = true
        defer { isLoading = false }

        do {
            products = try await fetchProducts(
                category: category
            )
        } catch {
            print("Category error:", error)
        }
    }

    private func fetchProducts(
        category: String? = nil
    ) async throws -> [Product] {

        let urlString: String

        if let category {
            urlString = "\(baseURL)/category/\(category)?limit=20"
        } else {
            urlString = "\(baseURL)?limit=0"
        }

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard
            let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }

        let decodedData = try JSONDecoder().decode(
            ProductResults.self,
            from: data
        )

        return decodedData.products
    }

    private func fetchCategories() async throws -> CategoriesResponse {

        guard
            let url = URL(
                string: "\(baseURL)/category-list"
            )
        else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard
            let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(
            CategoriesResponse.self,
            from: data
        )
    }
}
