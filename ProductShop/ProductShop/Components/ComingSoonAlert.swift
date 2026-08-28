//
//  ComingSoonAlert.swift
//  ProductShop
//
//  Created by Saida Mammadova on 28.08.26.
//

import SwiftUI

extension View {
    // Hələ hazır olmayan funksiyalar üçün ümumi "Tezliklə" alert-i
    func comingSoonAlert(isPresented: Binding<Bool>) -> some View {
        alert("Soon", isPresented: isPresented) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Bu funksiya hələ əlavə olunmayıb.")
        }
    }
}
