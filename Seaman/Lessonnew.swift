//
//  Lessonnew.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 15.03.2026.
//

import SwiftUI
import Kingfisher

struct Less1: Codable, Identifiable {
    let id: Int
    let courseId: Int
    let lestext: String
    let pict: String
}

struct Lessonnew: View {
    var code: Int
    
    var number: String
    var maincode: Int
    @State private var userId: String = "1"
    @State private var posts: [Less1] = []
    @State private var post2: [Less1] = []
    @State var per = 0
    @State var showCongr = false
    @Environment(\.presentationMode) var presentationMode

    //@State var Totalstar = 0
    
   // @AppStorage
    
    
    var body: some View {
      
        
        @AppStorage("Stars") var totstars: Int = 0

       
        
        @AppStorage(number) var saveles: Bool = false
        @AppStorage(String (maincode)) var totnumb: Int = 0
        
        ZStack{
        }
          .task {
            await fetchPost(for: String(code))
        }

        if posts.count != 0 {
            ZStack{
                VStack{
                    ScrollView{
                        //Text(String(maincode))
                        ProgressView (value: Double(per), total: Double(posts.count))
                            .tint(.maincol)
                            .padding(5)
                        
                        KFImage(URL(string: String(posts[per].pict)))
                            .placeholder{
                                ProgressView()
                                    .controlSize(.large)
                            }
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .cornerRadius(10)
                            .padding(10)

                        Text (String(posts[per].lestext))
                            .padding(5)
                    }
                    HStack{
                        Button (action: {
                            per -= 1
                            if (per < 0 ){per = 0}
                            
                        })
                        {
                            Image(systemName: "arrowshape.backward")
                                .font(.system(size: 80))
                                .padding(10)
                        }
                    //label:{Image("back")}
                            .padding(.leading, 10)
                        
                        
                        
                        Spacer()
                        
                        
                        Button (action: {
                            per += 1
                            if (per > posts.count-1){
                                per = posts.count-1
                                
                                if (saveles == false){
                                    saveles = true
                                    totstars += 1
                                    totnumb += 1
                                }

                                showCongr = true
                                let seconds = 1.5
                                DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                    showCongr = false
                                    self.presentationMode.wrappedValue.dismiss()
                                }                            
                                
                            }
                               
                        })
                        {
                            Image(systemName: "arrowshape.right")
                                .font(.system(size: 80))
                                .padding(10)
                        }
                        
                    //label:{Image("forw")}
                            .padding(.trailing, 10)
                    }
                }
                if showCongr{
                    PopupCong()
                }
            }
            .background(Color .maincol1)
           //a .toolbarBackground(.visible, for: .navigationBar)
           //a .toolbarBackground(Color .maincol1)
           //a .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
        
    
    
    func fetchPost (for id: String) async {
       
        let urlString = "https://u34za9.realhost-free.net/api/Movies/GetLessonsbyId?id=\(id)"
        guard let url = URL(string: urlString) else {return}
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Less1].self, from: data)
            await MainActor.run{
                self.posts = decodedPosts
            }
            
        }catch{
            print("Error")
            self.posts = []
        }
    }
    
    

    
    
    
    
}



