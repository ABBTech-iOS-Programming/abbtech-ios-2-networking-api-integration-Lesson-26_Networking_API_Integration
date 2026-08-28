//
//  LoadingView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack {
            Spacer()
            ProgressView()
                .scaleEffect(1.5)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 80)
    }
}

#Preview {
    LoadingView()
}
