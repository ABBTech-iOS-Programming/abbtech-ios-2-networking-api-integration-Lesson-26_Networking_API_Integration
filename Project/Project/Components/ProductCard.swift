import SDWebImageSwiftUI
import SwiftUI

struct ProductCard: View {
    
    private var imageArea: some View {
        ZStack(alignment: .topLeading) {
            WebImage(
                url: URL(
                    string:
                        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"
                )
            ) { image in
                image
                  
                    .resizable()
                    .padding(10)
                    .scaledToFill()
                    .frame(height: 108)
                    .background(.warmTaupe)
                    .clipped()
                    .clipShape(
                        RoundedRectangle(cornerRadius: 14)
                    )
            } placeholder: {
                ProgressView()
            }
            HStack(spacing: 2) {
                Image(systemName: "star.fill")
                    .resizable()
                    .frame(width: 12, height: 12)
                    .foregroundStyle(.amber)
                Text("4.9").font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.amber)
            }.padding(.leading, 12).padding(.top, 12)
        }
    }
    private var textArea: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Mascara Lash").font(.system(size: 13, weight: .bold))
                .foregroundStyle(.charcoalBrown)
            Text("Essence").font(.system(size: 10, weight: .regular))
                .foregroundStyle(.warmGray)
        }
    }
    private var bottomArea: some View {
        HStack {
            Text("$9.99").font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.charcoalBrown)
            Spacer()
            Button {
                print("Text")
            } label: {
                Image(systemName: "heart.fill").resizable().frame(
                    width: 15,
                    height: 15
                ).foregroundStyle(.white)
            }
            .frame(width: 40, height: 40)
            .background(.burntOrange)
            .clipShape(
                RoundedRectangle(cornerRadius: 8)
            )

        }
    }
    var body: some View {
        VStack(alignment: .leading) {
            imageArea
            textArea
            bottomArea
        }
        .padding(.leading, 10)
        .padding(.trailing, 10)
        .padding(.top, 10)
        .padding(.bottom, 16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18)) 
    }
}

#Preview {
    ProductCard()
}
