//
//  ContentView.swift
//  APIExample
//
//  Created by Caio Soares on 02/10/25.
//

// Comando: ./pocketbase superuser upsert admin@teste.com Admin@12345

import SwiftUI
import Combine

class ViewModel: ObservableObject {
    
    @Published var status: Bool = false
    @Published var isPosting: Bool = false
    @Published var posts: [Post] = []

    @Published var path: NavigationPath = NavigationPath()
    
    public var url: URL = URL(string:"http://localhost:8090/api/")!

    public func getPosts() async throws {
        let endpoint = url.appendingPathComponent("collections/posts/records")
        var request = URLRequest(url: endpoint)
        request.httpMethod = "GET"
        
        let decoder = JSONDecoder()
//        decoder.dateDecodingStrategy = .iso8601

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            let decodedResponse = try decoder.decode(PostResponse.self, from: data)
            
            DispatchQueue.main.async {
                self.posts = decodedResponse.items
//                self.posts = self.posts.sorted { $0.created.compare($1.created) == .orderedDescending }
                self.status = true
            }
        } catch {
            print("Erro ao buscar posts: \(error)")
            DispatchQueue.main.async {
                self.status = false
            }
            throw error
        }
    }

}

struct ContentView: View {
    
    @StateObject var vm = ViewModel()
    
    var body: some View {
        NavigationStack(path: $vm.path) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(vm.status ? .green : .red)
            Text(vm.status ? "Conexão Ok!" : "Desconectado")
            Button("Testar Conexão") {
                Task {
                    _ = try await vm.getPosts()
                }
            }.buttonStyle(.bordered)
            Button("Navegar") {
                vm.path.append(true)
            }.disabled(!vm.status).buttonStyle(.bordered)
            .navigationDestination(for: Bool.self) { entry in
                if entry == true {
                    PostsView(posts: $vm.posts, post: vm.submitPost, reload: vm.getPosts)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
