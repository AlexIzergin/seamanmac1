//
//  Animation.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 19.03.2026.
//

import SwiftUI
import Kingfisher

struct Less2: Codable, Identifiable {
    let id: Int
    let courseId: Int
    let lestext: String
    let pict: String
}


struct Animation: View {
    var code: Int
    var number: String
    var maincode: Int
    @State private var userId: String = "1"
    @State private var posts: [Less1] = []
    @State private var post2: [Less1] = []
    @State var per = 0
    @State var showCongr = false
    @Environment(\.presentationMode) var presentationMode
    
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
                        ProgressView (value: Double(per), total: Double(posts.count))
                            .tint(.maincol)
                            .padding(5)
                        
                        Text (String(posts[per].lestext))
                            .padding(5)
                        
                        KFAnimatedImage(URL(string: String(posts[per].pict)))
                            .placeholder{
                                ProgressView()
                                    .controlSize(.large)
                            }                       
                            .scaledToFit()
                            .frame(width: 400, height: 400)
                            
                        
                        
                        
                        
                    /*    AsyncImage(url: URL(string: String(posts[per].pict))){image in image
                                .resizable()
                                .scaledToFill()
                                .padding(5)
                        } placeholder: {
                            ProgressView()
                                .controlSize(.large)
                        }*/
                        
                        /*AsyncImage(url: URL(string: String(posts[per].pict))){result in result.image?
                         .resizable()
                         .scaledToFill()
                         .padding(5)
                         }*/
                        /*
                         AsyncImage(url: URL(string: String(posts[per].pict))){result in
                         switch result {
                         case .empty:
                         ProgressView()
                         case .success:
                         result.image?
                         .resizable()
                         .scaledToFill()
                         .padding(5)
                         case .failure:
                         Text("No connection to our server")
                         @unknown default:
                         Text("Please update app.")
                         }
                         
                         }*/
                        
                        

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
                    }
                }
                if showCongr{
                    PopupCong()
                }
            }
            .background(Color .maincol1)
          //a  .toolbarBackground(.visible, for: .navigationBar)
          //a  .toolbarBackground(Color .maincol1)
          //a  .toolbarColorScheme(.light, for: .navigationBar)
        }
    }
        
    
    
    func fetchPost (for id: String) async {
        
  
        
        //try? await Task.sleep(nanoseconds: 2_000_000_000)

        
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



