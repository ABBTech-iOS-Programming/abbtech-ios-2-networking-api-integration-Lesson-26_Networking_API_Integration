//
//  QuantityStepperView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct QuantityStepperView: View {
    @Binding var quantity: Int
    var minimum: Int = 0

    var body: some View {
        HStack(spacing: 16) {
            Button {
                if quantity > minimum {
                    quantity -= 1
                }
            } label: {
                Image(systemName: "minus")
                    .font(.headline)
                    .frame(width: 40, height: 40)
                    .foregroundStyle(.black)
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .disabled(quantity == minimum)

            Text("\(quantity)")
                .font(.headline)
                .frame(minWidth: 24)

            Button {
                quantity += 1
            } label: {
                Image(systemName: "plus")
                    .font(.headline)
                    .foregroundStyle(.black)
                    .frame(width: 40, height: 40)
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .font(.subheadline)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}
