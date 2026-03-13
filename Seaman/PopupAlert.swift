//
//  PopupAlert.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 16.03.2026.
//

import SwiftUI
import Kingfisher

struct PopupAlert: View {
    
    @Binding var answww: String
    @Binding var questwww: String
    
    var body: some View {
        
       
        VStack{
            VStack(spacing:16){
                Text("OOOPS")
                    .font(.title)
                    .bold()
                Text("Correct answer is:")
                    .font(.callout)

                Text(answww)
                    .font(.title3)
                
                if (questwww != ""){
                    
                    KFImage(URL(string: String(questwww)))
                        .placeholder{
                            ProgressView()
                                .controlSize(.large)
                        }
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                        .frame(width:150, height: 150)
                        .padding(10)
                    
                    
                    
                    /*AsyncImage(url: URL(string: String(questwww))){image in image
                            .resizable()
                            .frame(width:150, height: 150)
                            .scaledToFit()
                            .padding(5)
                    } placeholder: {
                        ProgressView()
                    }*/
                }

                
                
                
              /*  Image(answww)
                    .resizable()
                    .frame(width:100, height: 100)
                    .aspectRatio(contentMode: .fit) */
            }
            .frame(maxWidth: .infinity)
            .frame(height: 300)
            .background(Color.maincol3)
            .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            .shadow(radius: 30)
            .padding(.horizontal, 30)
            .foregroundColor(.yellow)
        }
        .padding(.bottom, 50)
        
        
    }
}

/*#Preview {
    PopupAlert()
}*/
