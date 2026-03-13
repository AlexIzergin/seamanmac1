//
//  Test1.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 15.03.2026.
//

import SwiftUI
import Kingfisher

struct Test1m: Decodable, Identifiable {
    let id: Int
    let courseId: Int
    let lestext: String
    let pict: String
}



struct Test1: View {
    
    @State private var posts: [Test1m] = []
    @State private var posts1: [Test1m] = []
    @State var per = 0
    @State var showOOOPS = false
    @State var showCongr = false
    @Environment(\.presentationMode) var presentationMode
    @State var answww = ""
    @State var questwww = ""
    
    //@State private var isLoading = false
    
    var code: Int
    var number: String
    var maincode: Int

    var body: some View {
        
        @AppStorage("Stars") var totstars: Int = 0
        @AppStorage(number) var saveles: Bool = false
        @AppStorage(String (maincode)) var totnumb: Int = 0
        
        VStack{

        }.task {
            await fetchPost1()
        }
        
        if (posts1.count != 0){
            let ansv1 = posts1[0].pict
            let ansv2 = posts1[1].pict
            let ansv3 = posts1[3].pict
            let ansv4 = posts1[4].pict
            let ansv0 = posts1[0].lestext
            let allansw = [ansv1, ansv2, ansv3, ansv4].shuffled()

            ZStack{
                Color.maincol1 .ignoresSafeArea()
              

                    VStack{
                        ProgressView(value: Double(per), total: Double(10))
                            .tint(.maincol)
                            .padding(5)
                        Spacer()
                        Text (String(ansv0))
                            .padding(5)
                        HStack{
                            // =============== Button 1
                            Button(action: {
                                if(allansw[0]==ansv1){
                                    per += 1
                                    posts1.shuffle()
                                    if (per == 10){
                                        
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
                                KFImage(URL(string: String(allansw[0])))
                                    .placeholder {
                                    ProgressView()
                                }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .padding(5)
                            }
                            // =============== Button 2
                            Button(action: {
                                if(allansw[1]==ansv1){
                                    per += 1
                                    posts1.shuffle()
                                    if (per == 10){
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
                                KFImage(URL(string: String(allansw[1])))
                                    .placeholder {
                                    ProgressView()
                                }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .padding(5)
                                
                            }
                            
                            
                        }
                        
                        
                        
                        
                        HStack{
                            // =============== Button 3
                            Button(action: {
                                if(allansw[2]==ansv1){
                                    per += 1
                                    posts1.shuffle()
                                    if (per == 10){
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
                                KFImage(URL(string: String(allansw[2])))
                                    .placeholder {
                                    ProgressView()
                                }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .padding(5)
                                
                            }
                            // =============== Button 4
                            Button(action: {
                                if(allansw[3]==ansv1){
                                    per += 1
                                    posts1.shuffle()
                                    if (per == 10){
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
                                KFImage(URL(string: String(allansw[3])))
                                    .placeholder {
                                    ProgressView()
                                }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .padding(5)
                            }
                        }
                        Spacer()
                        
                        
                        
                    } // close VStack
                    if showOOOPS{
                        PopupAlert(answww: $answww, questwww: $questwww)
                    }
                    if showCongr{
                        PopupCong()
                    }
                
            } //close ZStack
            
            
        }   //close if
        
        
        
        
        
    } // close View
    
    
    
    func fetchPost1 () async {
        
        //isLoading = true
        //try? await Task.sleep(nanoseconds: 2_000_000_000)
        
        
        let urlString = "https://u34za9.realhost-free.net/api/Movies/GetTest1"
        guard let url = URL(string: urlString) else {return}
 
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Test1m].self, from: data)
            await MainActor.run{
                self.posts = decodedPosts
                
                posts1 = posts.filter{ $0.courseId == code
                }.shuffled()
            }
            
        }catch{
            print("Error")
            self.posts = []
        }
        
        
        
        //isLoading = false
        
    }
    
}


