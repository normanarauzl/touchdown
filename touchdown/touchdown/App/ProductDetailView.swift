//
//  ProductDetailView.swift
//  touchdown
//
//  Created by Norman Arauz on 7/1/25.
//

import SwiftUI

struct ProductDetailView: View {
    
    @EnvironmentObject var shop: Shop
    
    var body: some View {
        VStack {
            NavigationBarDetailView()
                .padding(.horizontal)
                .padding(.top, UIApplication.shared.keyWindowSafeInsetsTop)
            
            HeaderDetailView()
                .padding(.horizontal)
            
            TopPartDetailView()
              .padding(.horizontal)
              .zIndex(1)
            
            VStack(alignment: .center, spacing: 0) {
                RatingSizeDetailView()
                  .padding(.top, -20)
                  .padding(.bottom, 10)
                
                ScrollView(.vertical, showsIndicators: false, content: {
                  Text(shop.selectedProduct?.description ?? sampleProduct.description)
                    .font(.system(.body, design: .rounded))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.leading)
                })
                
                QuantityFavouriteDetailView()
                    .padding(.vertical, 10)
                
                AddToCartDetailView()
                    .padding(.bottom, 20)
            }
            .padding(.horizontal)
            .background(
              Color.white
                .clipShape(CustomShape())
                .padding(.top, -105)
            )
        }
        .zIndex(0)
        .ignoresSafeArea(.all, edges: .all)
        .background(
          Color(
            red: shop.selectedProduct?.red ?? sampleProduct.red,
            green: shop.selectedProduct?.green ?? sampleProduct.green,
            blue: shop.selectedProduct?.blue ?? sampleProduct.blue
          ).ignoresSafeArea(.all, edges: .all)
        )
    }
}

#Preview {
    ProductDetailView()
      .environmentObject(Shop())
}
