import Combine
import SwiftUI

final class QuontityViewModel: ObservableObject {
    @Published private(set) var count = 1
    @Published private(set) var message: String
    @Published private(set) var isEror: Bool
    init(count: Int = 1, message: String, isEror: Bool) {
        self.count = count
        self.message = message
        self.isEror = isEror
    }
    func increment() {
        guard count <= 9 else {
            message = "Max 10 elave ede bilersen"
            isEror = true
            return
        }
        count += 1
        isEror = false
        message = ""
    }
    func decrement() {
        guard count < 1 else {
            message = "Deyer menfi ve ya sifir ola bilmez"
            isEror = true
            return
        }
        count -= 1
        isEror = false
        message = ""
    }

}
