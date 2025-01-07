//
//  BrandGridView.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

struct BrandGridView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHGrid(rows: gridLayout, spacing: columnSpacing) {
                ForEach(brands) {
                    BrandItemView(brand: $0)
                }
            }
            .frame(height: 200)
            .padding(15)
        }
    }
}

#Preview {
    BrandGridView()
        .background(colorBackground)
}
