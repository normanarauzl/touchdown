//
//  CategoryItemView.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

struct CategoryItemView: View {
    
    let category: Category
    
    var body: some View {
        Button(action: {}) {
            HStack(alignment: .center, spacing: 6) {
                Image(category.image)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30, alignment: .center)
                    .foregroundStyle(Color.gray)
                
                Text(category.name.uppercased())
                    .fontWeight(.light)
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: 350, alignment: .leading)
            .padding()
            .background(
              Rectangle()
                  .foregroundColor(.white)
                  .clipShape(RoundedRectangle(cornerRadius: 12))
            )
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.gray, lineWidth: 1)
            )
        }
    }
}

#Preview {
    CategoryItemView(category: categories[0])
}
