//
//  HeaderDetailView.swift
//  touchdown
//
//  Created by Norman Arauz on 7/1/25.
//

import SwiftUI

struct HeaderDetailView: View {
    
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Protective Gear")
            
            Text(product.name)
              .font(.largeTitle)
              .fontWeight(.black)
        }
        .foregroundColor(.white)
    }
}
