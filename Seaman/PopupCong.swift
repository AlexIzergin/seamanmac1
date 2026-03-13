//
//  PopupCong.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 16.03.2026.
//

import SwiftUI

struct PopupCong: View {
    var body: some View {
        VStack{
            VStack(spacing:16){
                Image("star")
                Text("CONGRATULATION")
                    .font(.title)
                    .bold()
                    .foregroundColor(.yellow)
                Text("You have pass this quiz!")
                    .foregroundColor(.white)
            }
            .frame(maxWidth:.infinity)
            .frame(height:300)
            .background(Color .maincol2)
            .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            .shadow(radius: 30)
            .padding(.horizontal, 30)
            .foregroundColor(.white)
            
        }
        .padding(.bottom, 50)
    }
}

#Preview {
    PopupCong()
}
