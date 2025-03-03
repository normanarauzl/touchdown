//
//  AddToCartDetailView.swift
//  touchdown
//
//  Created by Norman Arauz on 7/1/25.
//

import SwiftUI

struct AddToCartDetailView: View {
    
    let product: Product
    
    var body: some View {
        Button(action: {
          feedback.impactOccurred()
        }, label: {
          Spacer()
          Text("Add to cart".uppercased())
            .font(.system(.title2, design: .rounded))
            .fontWeight(.bold)
            .foregroundColor(.white)
          Spacer()
        })
        .padding(15)
        .background(
          Color(
            red: product.red,
            green: product.green,
            blue: product.blue
          )
        )
        .clipShape(Capsule())
    }
}
