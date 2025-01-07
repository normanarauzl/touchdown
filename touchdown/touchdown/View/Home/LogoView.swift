//
//  LogoView.swift
//  touchdown
//
//  Created by Norman Arauz on 5/1/25.
//

import SwiftUI

struct LogoView: View {
    var body: some View {
        HStack {
            TextView(text: "Touch")
            ImageLogoView()
            TextView(text: "Down")
        }
    }
}


private struct ImageLogoView: View {
    
    var body: some View {
        Image(.logoDark)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30, alignment: .center)
    }
}

private struct TextView: View {
    let text: String
    
    var body: some View {
        Text(text.uppercased())
            .font(.title3)
            .fontWeight(.black)
            .foregroundColor(.black)
    }
}

#Preview {
    LogoView()
        .padding()
}
