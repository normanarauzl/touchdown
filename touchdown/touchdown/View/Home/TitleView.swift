//
//  TitleView.swift
//  touchdown
//
//  Created by Norman Arauz on 5/1/25.
//

import SwiftUI

struct TitleView: View {
    
    let title: String
    
    var body: some View {
        Text(title)
        .frame(maxWidth: 350, alignment: .leading)
        .font(.largeTitle)
        .fontWeight(.heavy)
        .padding(.horizontal)
        .padding(10)
    }
}

#Preview {
    TitleView(title: "Helmet")
        .background(colorBackground)
}
