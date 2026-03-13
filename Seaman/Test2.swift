//
//  Test2.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 15.03.2026.
//

import SwiftUI
import Kingfisher

struct Test2m: Decodable, Identifiable {
    let id: Int
    let courseId: Int
    let testnumb: Int
    let corr: String
    let pict: String
}

struct Test2: View {
    
    @State private var posts: [Test2m] = []
    @State private var posts1: [Test2m] = []
    @State private var posts2: [Test2m] = []
    @State var showOOOPS = false
    @State var showCongr = false
    @State var answww = ""
    @State var questwww = ""
    @Environment(\.presentationMode) var presentationMode
    @State var per = 1
    var code: Int
    var number: String
    var maincode: Int
    
    var body: some View {

        @AppStorage("Stars") var totstars: Int = 0
        @AppStorage(number) var saveles: Bool = false
        @AppStorage(String (maincode)) var totnumb: Int = 0
        
        VStack{
            //Text("Data have been loaded")
        }.task {
            await fetchPost2()
        }
        
        if (posts1.count != 0){
            
            let posts2 = posts1.filter{ $0.testnumb == per}
            
            let ansv1 = posts2[0].pict
            let ansv2 = posts2[1].pict
            let album = [ansv1, ansv2].shuffled()
            
            
            ZStack{
                Color.maincol1 .ignoresSafeArea()
                VStack{
                    ProgressView(value: Double(per), total: Double(posts1.count/2))
                        .tint(.maincol)
                        .padding(5)
                    Spacer()
                    //Text(String((posts1.count)/2)+"  "+(String(per)))
                    // -------- Button 1
                    Button(action: {
                        if (album[0] == ansv1){
                            per += 1
                            if (per > (posts1.count/2)){
                                per = posts1.count/2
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
                            
                        }
                        else{
                            questwww = ansv1
                            showOOOPS = true
                            let seconds = 2.0
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showOOOPS = false
                                self.presentationMode.wrappedValue.dismiss()
                            }
                        }
                    }){
                        KFImage(URL(string: String(album[0])))
                            .placeholder{
                                ProgressView()
                            }
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            
                        
                        /*AsyncImage(url: URL(string: String(album[0]))){image in image
                                .resizable()
                                .scaledToFit()
                                .padding(15)
                        } placeholder: {
                            ProgressView()
                        }*/
                    }
                    
                    
                    // -------- Button 2
                    Button(action: {
                        if (album[0] == ansv2){
                            per += 1
                            //if (per == (posts1.count / 2)){
                            if (per > (posts1.count/2)){
                                per = posts1.count/2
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
                            
                        }
                        else{
                            questwww = ansv1
                            showOOOPS = true
                            let seconds = 2.0
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showOOOPS = false
                                self.presentationMode.wrappedValue.dismiss()
                            }
                        }
                    }){
                        KFImage(URL(string: String(album[1])))
                            .placeholder{
                                ProgressView()
                            }
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                        
                    }
                        
                }
                if showOOOPS{
                    PopupAlert(answww: $answww, questwww: $questwww)
                }
                if showCongr{
                    PopupCong()
                }
            }
        }
        
        
        
       
    }
    
    
    func fetchPost2 () async {
        
        
        let urlString = "https://u34za9.realhost-free.net/api/Movies/GetTest2"
        guard let url = URL(string: urlString) else {return}
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Test2m].self, from: data)
            await MainActor.run{
                self.posts = decodedPosts
                
                posts1 = posts.filter{ $0.courseId == code
                }
                
            }
            
        }catch{
            print("Error")
            self.posts = []
        }
    }
    
    
}


