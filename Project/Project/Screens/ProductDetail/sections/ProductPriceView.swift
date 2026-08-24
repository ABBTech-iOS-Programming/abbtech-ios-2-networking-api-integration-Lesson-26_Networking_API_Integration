import SwiftUI

struct ProductPriceView: View {
    let price: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {

            Text("Price")
                .font(
                    .system(
                        size: 11,
                        weight: .regular
                    )
                )
                .foregroundStyle(.warmGray)

            Text(
                price,
                format: .currency(code: "USD")
            )
            .font(
                .system(
                    size: 24,
                    weight: .bold
                )
            )
            .foregroundStyle(.burntOrange)
        }
    }
}
