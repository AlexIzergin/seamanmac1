//
//  Steret.swift
//  Seaman
//
//  Created by Oleksandr Izergin on 01.04.2026.
//

import SwiftUI
import Foundation


struct PostA: Identifiable, Codable {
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





struct Steret: View {

    @StateObject var viewModel = PostViewModel()
    
    
    var body: some View {

        
        
        
        
        NavigationView {
            Group {
                switch viewModel.state {
                case .idle:
                    Color.clear.onAppear {
                        Task { await viewModel.fetchPosts() }
                    }
                case .loading:
                    ProgressView("Загрузка данных...")
                case .loaded(let postsA):
                    List(postsA) { post in
                        VStack(alignment: .leading) {
                            Text(post.name).font(.headline)
                            Text(post.description).font(.subheadline).foregroundColor(.secondary)
                        }
                    }
                    .refreshable { // Поддержка pull-to-refresh
                        await viewModel.fetchPosts()
                    }
                case .failed(let message):
                    VStack(spacing: 20) {
                        Image(systemName: "wifi.exclamationmark")
                            .font(.largeTitle)
                        Text(message)
                            .multilineTextAlignment(.center)
                        Button("Повторить попытку") {
                            Task { await viewModel.fetchPosts() }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                }
            }
            .navigationTitle("Посты")
            
        }
            
            
            
            
            
    }
}




enum LoadingState{
    case idle
    case loading
    case loaded([PostA])
    case failed(String)
}


@MainActor
class PostViewModel: ObservableObject {
    @Published var state: LoadingState = .idle
    
    func fetchPosts() async {
        state = .loading
        
        guard let url = URL(string: "https://u34za9.realhost-free.net/api/Movies/Mainlist") else {
            state = .failed("Неверный URL")
            return
        }
        
        do {
            // Устанавливаем конфигурацию с таймаутом для защиты при слабом интернете
            let configuration = URLSessionConfiguration.default
            configuration.timeoutIntervalForRequest = 10 // 10 секунд на попытку
            let session = URLSession(configuration: configuration)
            
            let (data, response) = try await session.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                state = .failed("Ошибка сервера: \( (response as? HTTPURLResponse)?.statusCode ?? 0)")
                return
            }
            
            let decodedData = try JSONDecoder().decode([PostA].self, from: data)
            state = .loaded(decodedData)
            
        } catch let error as URLError {
            // Обработка конкретных сетевых ошибок
            switch error.code {
            case .notConnectedToInternet:
                state = .failed("Нет подключения к интернету. Проверьте сеть.")
            case .timedOut:
                state = .failed("Время ожидания истекло. Попробуйте еще раз.")
            default:
                state = .failed("Ошибка сети: \(error.localizedDescription)")
            }
        } catch {
            state = .failed("Произошла ошибка при загрузке данных.")
        }
    }
}












#Preview {
    Steret()
}
