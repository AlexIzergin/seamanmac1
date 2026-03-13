//
//  ContentView.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 13.03.2026.
//

import SwiftUI
import Kingfisher

import Foundation
import Network
import Combine

struct Post: Identifiable, Decodable {
    let id: Int
    let sorting: Int
    let name: String
    let description: String
    let url: String
    let code: Int
    let res1: String
    let res2: String
    let free: String
    let res3: String
}


struct ContentView: View {
    
    @State private var isPresented = false
    
    @State private var isLogged = false
    
    @AppStorage("Stars") var totstars: Int = 0
    
    @State private var showAlert = false
    
    @StateObject var networkMonitor = NetworkMonitor()
    

    @ObservedObject var fetcher = PostFetcher()

    
    
    //@State private var tasks: [Post] = []
    //var isLoggedIn = false
 /*   init(){
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor:UIColor.maincol1]
    }
   */
    
    
    init(){
        UITableView.appearance().backgroundColor = .clear
    }
    
    
    var body: some View {

        TabView{
            
            NavigationStack{
                VStack{
                    if !networkMonitor.isConnected{
                        
                        ZStack{
                                ContentUnavailableView(
                                    "No internet connection!",
                                    systemImage: "wifi.slash",
                                    description: Text("Please check internet connection")
                                )
                                Button("RELOAD Connection"){
                                    Task{ await fetcher.networking()}
                                }
                                .buttonStyle(.borderedProminent)
                                .offset(y: 100)
                                                              
                            
                        }.background(.maincol1)
                   
                    }
                    else if let error = fetcher.errorMessage {
                        Text(error).foregroundColor(.red)
                        Button {
                            Task{await fetcher.networking()}
                        } label:{
                            Text("RELOAD")
                        }
                        
                    
                        
                    } else {
                                                
                        HStack{
   
                         
                         Text("Seaman 4.0")
                         .font(.title2)
                         .foregroundColor(.yellow)
                         .bold()
                         .padding(.leading, 30)
                         Spacer()
                         Image(systemName: "star.fill")
                         .foregroundColor(.yellow)
                         Text("\(totstars)")
                         .foregroundColor(.yellow)
                         .bold()
                         .padding(.trailing, 30)
                         }
                        
                        NavigationLink(destination: Steret()){
                            Text("Testing").foregroundColor(.white)
                        }

                        List(fetcher.posts) {post in
                            
                            @AppStorage(String(post.code)) var totnumb: Int = 0
                            NavigationLink(destination: Chapter(data: post.name)){
                                HStack{
                                    KFImage(URL(string: post.url))
                                        .placeholder{
                                            ProgressView()
                                        }.resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width:80, height: 80)
                                    VStack{
                                        Text(post.name)
                                            .font(.title3)
                                            .bold()
                                            .frame(maxWidth: .infinity, alignment: .center)
                                        Text(post.description)
                                            .font(.footnote)
                                            .multilineTextAlignment(.center)
                                        
                                        Text("Pass \(totnumb)/\(post.res1)")
                                            .font(.footnote)
                                    }
                                }
                            }
                            .listRowBackground(totnumb == Int(post.res1) ? Color .maincol4 : Color .maincol1)
                            /*.listRowBackground(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(totnumb == Int(post.res1) ? Color .maincol4 : Color .maincol1)
                                    .padding(.horizontal, 10)
                            )*/

                        }
                        .scrollContentBackground(.hidden)
                        .foregroundColor(.maincol)
                        .listRowSpacing(10)

                        
                    }

 
                        
                        
                        
                        
                        
                    
                    
                    
                    
                   /* List(fetcher.posts) {post in
                        
                        @AppStorage(String(post.code)) var totnumb: Int = 0
                        NavigationLink(destination: Chapter(data: post.name)){
                                HStack{
                                    KFImage(URL(string: post.url))
                                        .placeholder{
                                            ProgressView()
                                        }.resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width:80, height: 80)
                                    VStack{
                                        Text(post.name)
                                            .font(.title3)
                                            .bold()
                                            .frame(maxWidth: .infinity, alignment: .center)
                                        Text(post.description)
                                            .font(.footnote)
                                            .multilineTextAlignment(.center)
                                        
                                        Text("Pass \(totnumb)/\(post.res1)")
                                            .font(.footnote)
                                    }
                                }
                        }
                        .listRowBackground(totnumb == Int(post.res1) ? Color .maincol4 : Color .maincol1)
                        //.listRowBackground(Color.maincol1)
                    }
                    .scrollContentBackground(.hidden)
                    .foregroundColor(.maincol)
                    .background(Color.maincol)
                    .listRowSpacing(10)
                    //.padding(2)
                    .onAppear(){
                       // @AppStorage("Stars") var totstars: Int = 0
                    }*/
                }
                .background(.maincol)
                //.navigationTitle("Seaman 4.0")
                
            } //navigationstack
            .task{
                if networkMonitor.isConnected{
                   await fetcher.networking()
                }
            }
            .tabItem {
                Image(systemName: "house")
                Text("MAIN")
                
            }

            
                
     // ================================ CARDS

            let items = ["SOLAS", "LSA", "MARPOL", "LOADLINE", "ISPS", "ISM","IMSBC", "COLREG", "FSS"]/*, "ISPS", "ISM", "IMSBC", "COLREG", "FSS", "SAFETY"]*/
            //let crit = [18, 22, 25, 30, 80]
            

            
                NavigationStack{
                    ZStack{
                        Color(.maincol1) .ignoresSafeArea()
                        VStack{
                            Text("Education cards in visual form help to remember information. It's better to see once than to read many times.")
                                .padding(20)
                                
                                List(items, id: \.self) {item in
                                    NavigationLink(destination: Cards(type: item)){
                                        HStack{
                                            Text(item)
                                            Spacer()
                                            //Text ("18")
                                            Text(Image(systemName: "star.fill"))
                                        }
                                    }.listRowBackground(Color .maincol)
                                        
                                }
                                .scrollContentBackground(.hidden)
                                .foregroundColor(.maincol1)
                                .background(Color.maincol1)
                                .listRowSpacing(10)
                        }
                          
                    }
            }
            .tabItem{
                    Image(systemName: "square.text.square")
                    Text("CARDS")
                }
            
            
            
            
            
            
            
            ZStack{
                Color.maincol1 .ignoresSafeArea()
                VStack{
                    
 
                    
                    HStack{
                        Button(){
                            isPresented.toggle()
                        } 
                    label: {
                            Spacer()
                            Image(systemName: "trash.circle")
                                .font(.largeTitle)
                                .padding(30)
                                
                        }
                        .foregroundColor(.maincol)
                        .confirmationDialog("All your score will be deleted. Are you sure?", isPresented: $isPresented, titleVisibility: .visible) {
                            Button("Yes, clear my score", role: .destructive){clearAllAppStorage()}
                            Button("No, leave my score", role: .cancel){}
                        } message: {
                            Text ("Please choose one option.")
                        }
                    }
                    
                    Image("cappro")
                        .resizable()
                        .frame(width: 200, height: 200)
                    //
                    Text("SEAMAN 4.0")
                        .font(.title3)
                        .bold()
                        .foregroundColor(.maincol)
                    Text("Created by Alex Izergin").font(.caption)
                        .foregroundColor(.maincol)
                    Text("emi.marinesystem@gmail.com").font(.caption)
                    HStack{
                        Link(destination: URL(string: "https://emi-soft.od.ua")!) {
                            Image("emi")
                                .resizable()
                                .frame(width:60, height: 60)
                        }
                        Link(destination: URL(string: "https://www.facebook.com/people/Emi-Soft/100092489941536")!) {
                            Image("fb")
                                .resizable()
                                .frame(width:60, height: 60)
                        }
                        Link(destination: URL(string: "https://www.instagram.com/emissoft")!) {
                            Image("ig")
                                .resizable()
                                .frame(width:60, height: 60)
                        }
                        Link(destination: URL(string: "https://www.linkedin.com/company/emi-soft")!) {
                            Image("ld")
                                .resizable()
                                .frame(width:60, height: 60)
                        }
                        Link(destination: URL(string: "https://www.youtube.com/channel/UCOABeENeDWWhtWm2efeDmCw")!) {
                            Image("yt")
                                .resizable()
                                .frame(width:60, height: 60)
                        }
                        
                        
                        
                        
                    }
                    Spacer()
                }
                
            }
                .tabItem {
                    Image(systemName: "person")
                    Text("SETTING")
                }
            
            
        }
        .accentColor(.maincol)
        
        
        
        
        
        
        
        
        
        
        
        }
  

  }
        
        
    


#Preview {
    ContentView()
}

func clearAllAppStorage(){
    let domain = Bundle.main.bundleIdentifier!
    UserDefaults.standard.removePersistentDomain(forName: domain)
    UserDefaults.standard.synchronize()
}


class NetworkMonitor: ObservableObject{
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")
    
    @Published var isConnected: Bool = true
    
    init(){
        monitor.pathUpdateHandler = {[weak self] path in
            DispatchQueue.main.async {
                self?.isConnected = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }
}




class PostFetcher: ObservableObject {
    
    //var networkMonit: NetworkMonitor?
    
    @Published var posts = [Post]()
    @Published var errorMessage: String?
    
    
    
    //init(){networking()}
    
    /*func networking() {
        let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/Mainlist")!
        URLSession.shared.dataTask(with: urll) { (data, response, error) in
            do{
                let tempPosts = try JSONDecoder().self.decode([Post].self, from: data!)
                DispatchQueue.main.async {
                    self.posts = tempPosts.sorted{$0.sorting < $1.sorting}
                    self.errorMessage = nil
                }
            }
            catch{
                DispatchQueue.main.async {
                    self.errorMessage = nil
                }
            }
        }.resume()
    }*/
    
    func networking() async {
        guard let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/Mainlist") else { return }
        
        do {
            let (jsonData, _) = try await URLSession.shared.data(from: urll)
            let decodeData = try JSONDecoder().decode([Post].self, from: jsonData)
            DispatchQueue.main.async {
                self.posts = decodeData.sorted{$0.sorting < $1.sorting}
                self.errorMessage = nil
            }
        } catch {
            DispatchQueue.main.async{

                self.errorMessage = "Loading error: check internet connection"
            }
        }
        
        
        
        
        
        /*URLSession.shared.dataTask(with: urll) { data, response, error in
            guard let data = data else { return }
            if let tempPosts = try? JSONDecoder().self.decode([Post].self, from: data){
                DispatchQueue.main.async {
                    self.posts = tempPosts.sorted{$0.sorting < $1.sorting}
                }
            }
            
        }.resume()*/
    }
    
    
    
    
    
    
}
