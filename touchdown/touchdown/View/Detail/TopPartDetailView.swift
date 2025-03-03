//
//  TopPartDetailView.swift
//  touchdown
//
//  Created by Norman Arauz on 7/1/25.
//

import SwiftUI

struct TopPartDetailView: View {
    
    let product: Product
    @State private var isAnimating: Bool = false
    
    var body: some View {
        HStack(alignment: .center, spacing: 6) {
            VStack(alignment: .center, spacing: 6) {
                Text("Price")
                    .fontWeight(.semibold)
                
                Text(product.formattedPrice)
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .scaleEffect(1.35, anchor: .leading)
            }
            .offset(y: isAnimating ? -50 : -75)
            
            Spacer()
            
            Image(product.image)
              .resizable()
              .scaledToFit()
              .offset(y: isAnimating ? 0 : -35)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.75)) {
              isAnimating.toggle()
            }
        }
    }
}
