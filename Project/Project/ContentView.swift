import SwiftUI

struct ContentView: View {
    @State private var vm = FetchViewModel()
    var body: some View {
        HomeScreen(vm: vm)
    }
}

#Preview {
    ContentView()
}
