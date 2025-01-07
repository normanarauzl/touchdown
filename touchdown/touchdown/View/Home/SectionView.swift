//
//  SectionView.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

struct SectionView: View {
    
    @State var rotateClockwise: Bool
    
    var body: some View {
      VStack(spacing: 0) {
        Spacer()
        
        Text("Categories".uppercased())
          .font(.footnote)
          .fontWeight(.bold)
          .foregroundColor(.white)
          .rotationEffect(Angle(degrees: rotateClockwise ? 90 : -90))
        
        Spacer()
      }
      .background(colorGray.cornerRadius(12))
      .frame(width: 85)
    }
}

#Preview {
    SectionView(rotateClockwise: true)
        .padding()
        .background(colorBackground)
}
