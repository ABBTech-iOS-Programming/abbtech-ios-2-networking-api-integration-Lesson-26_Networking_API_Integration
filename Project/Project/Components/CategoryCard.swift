import SwiftUI

struct CategoryCard: View {
    var category: String
    var body: some View {
        Button {
            print("hell")
        } label: {
            Text(category)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.charcoalBrown)

        }.padding(.vertical, 12)
            .padding(.horizontal, 22)
            .frame(minWidth: 74, minHeight: 38)
            .background(.warmIvory)
            .clipShape(RoundedRectangle(cornerRadius: 19))
    }
}
#Preview {
    CategoryCard(category: "All")
}
