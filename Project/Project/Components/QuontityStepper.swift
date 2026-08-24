import SwiftUI

struct QuontityStepper: View {
    private var quantityButtons: some View {
        HStack {
            Button {
                print("Text")
            } label: {
                Image(systemName: "minus")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.charcoalBrown)
            }
            .frame(width: 42, height: 42).background(.warmIvory)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            Text("1")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.charcoalBrown).padding(.horizontal,20)
            Button {
                print("Text")
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.charcoalBrown)
            }.frame(width: 42, height: 42).background(.warmIvory)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Quantity").font(.system(size: 14,weight: .bold)).foregroundStyle(.charcoalBrown)
            quantityButtons
        }
    }
}
#Preview {
    QuontityStepper()
}
