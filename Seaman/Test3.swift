//
//  Test3.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 15.03.2026.
//

import SwiftUI


struct Test3m: Decodable, Identifiable {
    let id: Int
    let courseId: Int
    let question: String
    let answer1: String
    let answer2: String
    let answer3: String
}

struct Test3: View {
    
    @State private var posts: [Test3m] = []
    @State private var posts1: [Test3m] = []
    var code: Int
    var number: String
    var maincode: Int
    @State var per = 0
    @State var showOOOPS = false
    @State var showCongr = false
    @State var answww = ""
    @State var questwww = ""
    @State private var isActive1 = false
    @State private var isActive2 = false
    @State private var isActive3 = false
    @Environment(\.presentationMode) var presentationMode
    
    //@ObservedObject var fetcher = PostFetcherTest3()
    //@State private var posts: [Test3m] = []
    
    
    var body: some View {
        
        @AppStorage("Stars") var totstars: Int = 0
        @AppStorage(number) var saveles: Bool = false
        @AppStorage(String (maincode)) var totnumb: Int = 0
        
        VStack{
            //Text("Data have been loaded")
        }.task {
            await fetchPost3()
        }
        
        
        
        
        
        
        if (posts1.count != 0){
            
            let ansv1 = posts1[per].answer1
            let ansv2 = posts1[per].answer2
            let ansv3 = posts1[per].answer3
            let album = [ansv1, ansv2, ansv3].shuffled()
            
            ZStack{
                
                VStack{
                    ProgressView(value: Double(per), total: Double(posts1.count-1))
                        .tint(.maincol)
                        .padding(5)
                    Spacer()
                    Text(posts1[per].question)
                        .padding(5)
                        .font(.title3)
                        .foregroundColor(.maincol)
                    
                    // ----------------------------------Button 1
                    Button {
                        if (album[0] == ansv1){
                            isActive1 = true
                            per += 1
                            
                            Task{
                                try? await Task.sleep(nanoseconds: 300_000_000)
                                isActive1 = false
                                
                            }
                            
                            if (per > posts1.count-1){
                                per = posts1.count-1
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
                            per = 0
                            showOOOPS = true
                            let seconds = 2.0
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showOOOPS = false
                                self.presentationMode.wrappedValue.dismiss()
                            }
                        }
                    }
                label: {
                    Text(album[0])
                        .frame(height:55)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(isActive1 ? .green: .maincol)
                .controlSize(.large)
                .padding(10)
                    
                    
                    
                    // ------------------------------ Button 2
                    
                    Button {
                        if (album[1] == ansv1){
                            isActive2 = true
                            per += 1
                            Task{
                                try? await Task.sleep(nanoseconds: 300_000_000)
                                isActive2 = false
                                
                            }
                            
                            if (per > posts1.count-1){
                                per = posts1.count-1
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
                            }                        }
                        else{
                            answww = ansv1
                            per = 0
                            showOOOPS = true
                            let seconds = 2.0
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showOOOPS = false
                                self.presentationMode.wrappedValue.dismiss()
                            }                      
                        }
                    }
                label: {
                    Text(album[1])
                        .frame(height:55)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(isActive2 ? .green: .maincol)
                .controlSize(.large)
                .padding(10)
                    
                    // ------------------------------ Button 3
                    
                    Button {
                        if (album[2] == ansv1){
                            isActive3 = true
                            per += 1
                            Task{
                                try? await Task.sleep(nanoseconds: 300_000_000)
                                isActive3 = false
                                
                            }
                            
                            if (per > posts1.count-1){
                                per = posts1.count-1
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
                            }                        }
                        else{
                            answww = ansv1
                            per = 0
                            showOOOPS = true
                            let seconds = 2.0
                            DispatchQueue.main.asyncAfter(deadline: .now()+seconds){
                                showOOOPS = false
                                self.presentationMode.wrappedValue.dismiss()
                            }                        }
                    }
                label: {
                    Text(album[2])
                        .frame(height:55)
                        .frame(maxWidth: .infinity)
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(isActive3 ? .green: .maincol)
                .controlSize(.large)
                .padding(10)
                    // ---------------------------------
                    
                    Spacer()
                    
                    
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.maincol1)
                
                
                if showOOOPS{
                    PopupAlert(answww: $answww, questwww: $questwww)
                }
                if showCongr{
                    PopupCong()
                }
            }

            
            

        }
        
        
        
        
        /*   List(posts1){post in
         Text(post.question)
         }.task {
         await fetchPost3()
         } */
        
        
        
        
        
        
        
        
    }
    
    func fetchPost3 () async {
        
        
        let urlString = "https://u34za9.realhost-free.net/api/Movies/GetTest3"
        guard let url = URL(string: urlString) else {return}
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedPosts = try JSONDecoder().decode([Test3m].self, from: data)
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

