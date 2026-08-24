import SwiftUI

struct HomeScreen: View {
    var body: some View {
        ScrollView(.vertical,showsIndicators:false) {
            VStack(alignment: .leading,spacing: 20){
                BannerView()
                CategoryContainer()
                SearchBox()
                CardsContainer()
            }
            
        }.padding().background(.softIvory)
        
    }
}
#Preview {
    HomeScreen()
}
