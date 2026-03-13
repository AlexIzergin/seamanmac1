//
//  Test4.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 15.03.2026.
//

import SwiftUI
import Kingfisher

struct Test4m: Decodable, Identifiable {
    let id: Int
    let lesId: Int
    let quest: String
    let answ: String
}

struct Test4: View {
    
    @State private var posts: [Test4m] = []
    @State private var posts1: [Test4m] = []
    @State var per = 0
    @State var showOOOPS = false
    @State var showCongr = false
    @Environment(\.presentationMode) var presentationMode
    @State var answww = ""
    @State var questwww = ""
    @State private var isActive1 = false
    @State private var isActive2 = false
    @State private var isActive3 = false
    @State private var isActive4 = false
    
    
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
            await fetchPost4()
        }
        
  
        
        //Text(String(code))
        if (posts1.count != 0){
            
            let ansv1 = posts1[0].quest
            let ansv2 = posts1[1].quest
            let ansv3 = posts1[3].quest
            let ansv4 = posts1[4].quest
            let allansw = [ansv1, ansv2, ansv3, ansv4].shuffled()

            
            
            let ima = posts1[0].answ
            
            //let widt = change
            
            
            
            
            ZStack{
                Color.maincol1 .ignoresSafeArea()
                VStack{
                    
                    ProgressView(value: Double(per), total: Double(10))
                        .tint(.maincol)
                        .padding(5)
                    Spacer()
                    
                    KFImage(URL(string: ima))
                        .placeholder{
                            ProgressView()
                        }
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(10)
                        
                    
                    
                    //   Text(posts1[per].quest)
                    /*AsyncImage(url: URL(string: String(ima))){image in image
                            .resizable()
                            .scaledToFit()
                            .padding(5)
                    } placeholder: {
                        ProgressView()
                    }*/
                    HStack{
                        //---- Button 1
                        Button{
                            if (allansw[0]==ansv1){
                                isActive1 = true
                                //
                                Task{
                                    try? await Task.sleep(nanoseconds: 300_000_000)
                                    isActive1 = false
                                    posts1.shuffle()
                                    per += 1
                                }
                                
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
                                answww = ansv1
                                showOOOPS = true
                                let seconds = 2.0
                                DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                    showOOOPS = false
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            }
                            
                        }
                        
                    label: {
                        Text(allansw[0])
                            .frame(height:55)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isActive1 ? .green: .maincol)
                    .controlSize(.large)
                    .padding(5)
                        //---- Button 2
                        Button{
                            if (allansw[1]==ansv1){
                                isActive2 = true
                                //
                                Task{
                                    try? await Task.sleep(nanoseconds: 300_000_000)
                                    isActive2 = false
                                    posts1.shuffle()
                                    per += 1
                                }
                                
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
                                answww = ansv1
                                showOOOPS = true
                                let seconds = 2.0
                                DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                    showOOOPS = false
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            }
                        }
                        
                    label: {
                        Text(allansw[1])
                            .frame(height:55)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isActive2 ? .green: .maincol)
                    .controlSize(.large)
                    .padding(5)
                    }
                    HStack{
                        // ---- Button 3
                        Button{
                            if (allansw[2]==ansv1){
                                isActive3 = true
                                //
                                Task{
                                    try? await Task.sleep(nanoseconds: 300_000_000)
                                    isActive3 = false
                                    posts1.shuffle()
                                    per += 1
                                }
                                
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
                                answww = ansv1
                                showOOOPS = true
                                let seconds = 2.0
                                DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                    showOOOPS = false
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            }
                        }
                        
                    label: {
                        Text(allansw[2])
                            .frame(height:55)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isActive3 ? .green: .maincol)
                    .controlSize(.large)
                    .padding(5)
                        // ---- Button 4
                        Button{
                            if (allansw[3]==ansv1){
                                isActive4 = true
                                //
                                Task{
                                    try? await Task.sleep(nanoseconds: 300_000_000)
                                    isActive4 = false
                                    posts1.shuffle()
                                    per += 1
                                }
                                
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
                                answww = ansv1
                                showOOOPS = true
                                let seconds = 2.0
                                DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                    showOOOPS = false
                                    self.presentationMode.wrappedValue.dismiss()
                                }
                            }
                        }
                        
                    label: {
                        Text(allansw[3])
                            .frame(height:55)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isActive4 ? .green: .maincol)
                    .controlSize(.large)
                    .padding(5)
                        
                    }
                    Spacer()
                    
                    
                }       //     .background(Color .maincol1)

                
                
                
                if showOOOPS{
                    PopupAlert(answww: $answww, questwww: $questwww)
                }
                if showCongr{
                    PopupCong()
                }
                

                
            }

          //  .toolbarBackground(.visible, for: .navigationBar)
          //  .toolbarBackground(Color .maincol1)
          //  .toolbarColorScheme(.black, for: .navigationBar)
            
        }
      
        
        
        
    }
    
    
    
    // ============= Loading data from api
    
    func fetchPost4 () async {
        let urlString = "https://u34za9.realhost-free.net/api/Movies/GetTest4"
        guard let url = URL(string: urlString) else {return}
 
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Test4m].self, from: data)
            await MainActor.run{
                self.posts = decodedPosts
                
                posts1 = posts.filter{ $0.lesId == code
                }.shuffled()
            }
            
        }catch{
            print("Error")
            self.posts = []
        }
    }
    
    
  /*  func change()->(ques: String, answ1: String, answ2: String, answ3: String, answ4: String ){
        
        
        let qu = "5"
        let an1 = "dfs"
        let an2 = "sdf"
        let an3 = "wer"
        let an4 = "wer"
        
        return(qu, an1, an2, an3, an4)
    }*/
    
    
}

