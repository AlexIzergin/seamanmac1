//
//  Chapter.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 13.03.2026.
//

import SwiftUI
import Kingfisher

struct Chapter: View {
    
    @ObservedObject var fetcher = PostFetcher1()
    var data: String
    @State var put = ""
    
    @State private var count = 0
    
    @State private var tasks: [Chap] = []
    
   
    
    
    /*
    var filter:[Chap]{
        return fetcher.chapts.filter{ user in
            user.category.contains(data)
        }
    }
    */

    
    var body: some View {
        
        
        
      //  NavigationView(){
            
            List {
               
                ForEach(tasks) { post in
    
                    if (post.type == "Lesson"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Lessonnew(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                /* AsyncImage(url: URL(string: post.pict)){image in image
                                 .resizable()
                                 .scaledToFill()
                                 } placeholder: {
                                 ProgressView()
                                 }
                                 .frame(width: 80, height: 80)*/
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                                
                            }
                        }
                        /*.listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                    }
                    if (post.type == "Test1"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Test1(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                            }
                        }
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                        /*.listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                    }
                    if (post.type == "Test2"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Test2(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                            }
                        }
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                       /* .listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                    }
                    if (post.type == "Test3"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Test3(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                            }
                        }
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                       /* .listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                    }
                    if (post.type == "Test4"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Test4(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                            }
                        }
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                       /* .listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                    }
                    if (post.type == "Animation"){
                        let numbe = String(post.numb)
                        @AppStorage(numbe) var saveles: Bool = false
                        NavigationLink(destination: Animation(code: post.star, number: numbe, maincode: post.code))
                        {
                            HStack{
                                
                                KFImage(URL(string: post.pict))
                                    .placeholder{
                                        ProgressView()
                                    }
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width:80, height: 80)
                                
                                VStack{
                                    Text(post.name)
                                        .font(.title3)
                                        .bold()
                                    Text(post.category)
                                        .font(.subheadline)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                    
                                    Text(post.description)
                                        .font(.footnote)
                                        .multilineTextAlignment(.center)
                                }
                                
                            }
                        }
                        .listRowBackground(saveles ? Color .maincol4 : Color .maincol1)
                       /* .listRowBackground(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(saveles ? Color .maincol4 : Color .maincol1)
                                .padding(.horizontal, 10)
                        )*/
                    }
                    
                    
                }
            }
            .foregroundColor(.maincol)
            //.background(Color.maincol)
            .listRowSpacing(10)
            //.listStyle(.plain)
            .scrollContentBackground(.hidden)
               // .foregroundColor(.maincol)
               // .listRowSpacing(10)
                .onAppear() {
                    //UITableView.appearance().backgroundColor = .clear
                    filterItems()
                }
            
      //  }
        //.onAppear()
        .background(Color.maincol)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color .maincol)
        .toolbarColorScheme(.none, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        
    }
        
    
    //@discardableResult
    /*func filterItems()->[Chap] {
        
               
        return fetcher.chapts.filter{user in user.category.contains(data)}

        return tasks = fetcher.chapts.filter{user in user.category.contains(data)}
    }*/
    
    func filterItems(){
        tasks = fetcher.chapts.filter{user in user.category.contains(data)}
    }
    
    
    
      
}




//#Preview {
//    Chapter()
//}

