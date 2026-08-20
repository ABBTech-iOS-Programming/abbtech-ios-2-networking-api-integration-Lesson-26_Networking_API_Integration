import Combine
import SwiftUI

final class FetchViewModel: ObservableObject {
    @Published var category: String?
    @Published var products: [Product] = []
    @Published var categoiresList: CategoriesResponse = []
    private(set) var baseURL = "https://dummyjson.com/products"

    init(category: String) {
        self.category = category
    }

    func fetchData() async {
        let urlString: String

        if let category, !category.isEmpty {
            urlString = "\(baseURL)/category/\(category)"
        } else {
            urlString = "\(baseURL)/category-list"
        }
        guard let url = URL(string: urlString) else {
            print("Invalid url")
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        do {
            let (data, response) = try await URLSession.shared.data(
                for: request
            )
            guard let httpResponse = response as? HTTPURLResponse,
                (200...299).contains(httpResponse.statusCode)
            else {
                print("Invalid response")
                return
            }

            let decoder = JSONDecoder()

            if let category, !category.isEmpty {
                let decodedData = try decoder.decode(
                    ProductResults.self,
                    from: data
                )
                products = decodedData.products
            } else {
                let decodedData = try decoder.decode(
                    CategoriesResponse.self,
                    from: data
                )
                categoiresList = decodedData
            }

        } catch {
            print("error")
        }

    }

}
