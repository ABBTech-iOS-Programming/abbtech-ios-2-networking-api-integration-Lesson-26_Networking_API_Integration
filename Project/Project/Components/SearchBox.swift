import SwiftUI

struct SearchBox: View {
    @State var state: String = ""
    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: "magnifyingglass")
                .resizable()
                .frame(width: 16,height: 16)
                .foregroundStyle(.warmGray)
            TextField("Text", text: $state)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.warmGray)
        }
        .padding(.vertical,12)
        .padding(.horizontal,16)
        .frame(height: 52)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
#Preview {
    SearchBox()
}
