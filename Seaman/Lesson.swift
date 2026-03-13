//
//  Lesson.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 14.03.2026.
//

import SwiftUI



struct Lesson: View {

    //@State var codd = 7
    
    var code: Int
    
   // @ObservedObject var fetcher = PostFetcher2(star: 7)
    
    
    var body: some View {
     
        @ObservedObject var fetcher = PostFetcher2(star: 3)
        
        Text(String (code))
        List(fetcher.lessos) {post in
            
            Text( post.lestext)
        }
    }
    
    
    class PostFetcher2: ObservableObject {
     
        @Published var star: Int
        @Published var lessos = [Less]()
        init(star: Int){
            
            self.star = star
            networking()
        }
        

        func networking() {
            let urll = URL(string: "https://u34za9.realhost-free.net/api/Movies/GetLessonsbyId?id="+String(star))!
            URLSession.shared.dataTask(with: urll) { (data, response, error) in
                
                do{
                    let tempLesson = try JSONDecoder().self.decode([Less].self, from: data!)
                    DispatchQueue.main.async {
                        self.lessos = tempLesson
                    }
                }
                catch{
                    print(error.localizedDescription)
                }
            }.resume()
        }
    }
    
    
    
    
}




struct Less: Identifiable, Decodable{
    let id: Int
    let courseId: Int
    let lestext: String
    let pict: String
}





//#Preview {
//    Lesson()
//}
