import SwiftUI

struct QuontityStepper: View {
    var body: some View {
        HStack {
            Button {
                print("Text")
            } label: {
                Image(systemName: "minus")
            }

            Text("1")
            Button {
                print("Text")
            } label: {
                Image(systemName: "minus")
            }
        }
    }
}
