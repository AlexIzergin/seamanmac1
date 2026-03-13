//
//  PostFetcher.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 13.03.2026.
//

import Foundation
import SwiftUI

/*struct Post: Identifiable, Decodable {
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
}*/

struct Chap: Identifiable, Decodable{
    let id: Int
    let numb: Int
    let code: Int
    let type: String
    let name: String
    let category: String
    let description: String
    let pict: String
    let star: Int
    let paid: String
}
/*
struct Test3m: Decodable, Identifiable {
    let id: Int
    let courseId: Int
    let question: String
    let answer1: String
    let answer2: String
    let answer3: String
}
*/
/*class PostFetcher: ObservableObject {
    @Published var posts = [Post]()
    init(){networking()}
    func networking() {
        let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/Mainlist")!
        URLSession.shared.dataTask(with: urll) { (data, response, error) in
            
            do{
                let tempPosts = try JSONDecoder().self.decode([Post].self, from: data!)
                DispatchQueue.main.async {
                    self.posts = tempPosts.sorted{$0.sorting < $1.sorting}
                }
            }
            catch{
                print(error.localizedDescription)
            }
        }.resume()
    }
    
}*/

class PostFetcher1: ObservableObject {
    @Published var chapts = [Chap]()
    init(){networking()}
    func networking() {
        let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/GetChapters")!
        URLSession.shared.dataTask(with: urll) { (data, response, error) in
            
            do{
                let tempChapts = try JSONDecoder().self.decode([Chap].self, from: data!)
                DispatchQueue.main.async {
                    self.chapts = tempChapts
                }
            }
            catch{
                print(error.localizedDescription)
            }
        }.resume()
    }   
}
/*
class PostFetcherTest3: ObservableObject {
    @Published var test3ch = [Test3m]()
    init(){networking()}
    func networking() {
        let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/GetTest3")!
        URLSession.shared.dataTask(with: urll) { (data, response, error) in
            
            do{
                let tempTest3 = try JSONDecoder().self.decode([Test3m].self, from: data!)
                DispatchQueue.main.async {
                    self.test3ch = tempTest3
                }
            }
            catch{
                print(error.localizedDescription)
            }
        }.resume()
    }
}
*/
/*class PostFetcher1: ObservedObject {
    @Published var chapts = [Chap]()
    init(){networking()}
    func networking() {
        let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/Mainlist")!
        URLSession.shared.dataTask(with: urll) { (data, response, error) in
            
            do{
                let tempChapts = try JSONDecoder().self.decode([Chap].self, from: data!)
                DispatchQueue.main.async {
                    self.chapts = tempChapts
                }
            }
            catch{
                print(error.localizedDescription)
            }
        }.resume()
    }
}
*/
