//
//  NavigationBarView.swift
//  touchdown
//
//  Created by Norman Arauz on 5/1/25.
//

import SwiftUI

struct NavigationBarView: View {
    
    @State private var isAnimated: Bool = false
    
    var body: some View {
        HStack {
            Button(action: {}, label: {
              Image(systemName: "magnifyingglass")
                .font(.title)
                .foregroundColor(.black)
            })
            
            Spacer()
            
            LogoView()
              .opacity(isAnimated ? 1 : 0)
              .offset(x: 0, y: isAnimated ? 0 : -25)
              .onAppear(perform: {
                withAnimation(.easeOut(duration: 0.5)) {
                  isAnimated.toggle()
                }
              })
            
            Spacer()
            
            Button(action: {}, label: {
                Image(systemName: "cart")
                  .font(.title)
                  .foregroundColor(.black)
            })
            .badge(
                Text("25")
                    .foregroundStyle(.green)
                    .bold()
            )
        }
    }
}

#Preview {
    NavigationBarView()
        .padding()
        .background(colorBackground)
}
