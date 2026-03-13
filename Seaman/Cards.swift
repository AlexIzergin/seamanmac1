//
//  Cards.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 21.03.2026.
//

import SwiftUI
import Kingfisher

struct Douyou: Codable, Identifiable {
    let id: Int
    let crit1: String
    let url: String
}



struct Cards: View {
    var type: String
   // @ObservedObject var viewModel: ViewModel
    @State private var posts: [Douyou] = []
    @State private var posts1: [Douyou] = []
    @State var per = 0
    @State var showCongr = false
    @Environment(\.presentationMode) var presentationMode
    
      
    var body: some View {
        
        ZStack{
            Color.maincol1 .ignoresSafeArea()
            
            
            VStack{
                //Text("Data have been loaded")
            }.task {
                await fetchPost()
            }.onAppear{
                per = 0
            }
            
            
            
            VStack{
                Text(type)
                
                
                
                
                if (posts1.count != 0){
                    
                    HStack{
                        Spacer()
                        Text("Card \(per) / \(posts1.count)")
                            .font(.footnote)
                            .padding(5)
                    }
                    ProgressView (value: Double(per), total: Double(posts1.count))
                        .tint(.maincol)
                        .padding(5)
                    Spacer()
                    KFImage(URL(string: String(posts1[per].url)))
                        .placeholder{
                            ProgressView()
                                .controlSize(.large)
                        }
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(15)
                        //.padding(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.black, lineWidth: 1)
                        )
                        .padding(5)
                    Spacer()
                    Spacer()
                    
                    HStack{
                    Button {
                        per -= 1
                        if (per < 0 ){per = 0}
                        
                    }
                label:{Image("back")}
                        .padding(.leading, 10)
                    
                    Spacer()
                    Button {
                        per += 1
                        if (per > posts1.count-1){
                            per = posts1.count-1
                            
                            
                            
                            showCongr = true
                            let seconds = 1.5
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showCongr = false
                                self.presentationMode.wrappedValue.dismiss()
                            }
                            
                        }
                        
                    }
                    
                label:{Image("forw")}
                        .padding(.trailing, 10)
                }
                
                
            }
                
                
                


                    
                    
                    
                    
                    
            
                    
            
            }      
       //a     .toolbar(.hidden, for: .tabBar)
       //a     .toolbarBackground(Color .maincol1)
       //a     .toolbarBackground(.visible, for: .navigationBar)
       //a     .toolbarColorScheme(.dark, for: .navigationBar)
            //.toolbarColorScheme(Color .white, for: .navigationBar)
            
            if showCongr{
                PopupCong()
            }
        }
        .task {
            await fetchPost()
        }
        
        

        
        
        
    }
    
    func fetchPost () async {
        
        let urlString = "https://u34za9.realhost-free.net/api/Movies/Getdoyouknow"
        guard let url = URL(string: urlString) else {return}
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Douyou].self, from: data)
            await MainActor.run{
                self.posts = decodedPosts
                
                posts1 = posts.filter{ $0.crit1 == type
                }
            }
        }catch{
            print("Error")
            self.posts = []
        }
    }
}

