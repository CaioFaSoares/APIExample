//
//  Posts.swift
//  APIExample
//
//  Created by Caio Soares on 02/10/25.
//

import SwiftUI

struct PostsView: View {
    
    @Binding var posts: [Post]
    @State private var isAddingPost = false
    
    @State var autor: String = ""
    @State var conteudo: String = ""
    
    var post: (String, String) async -> Void
    var reload: () async throws -> Void
    
    var body: some View {
        List {
            if posts.isEmpty {
                Text("Tão solitário aqui...")
            } else {
                ForEach(posts) { post in
                    PostCell(post: post)
                }
            }
        }
        .navigationTitle("Posts")
        .toolbar(content: {
            Button("Add") {
                isAddingPost = true
            }
        })
        .sheet(isPresented: $isAddingPost) {
            Form {
                Section(header: Text("Autor")) {
                    TextField("Digite o nome do autor", text: $autor)
                }
                
                Section(header: Text("Conteúdo")) {
                    TextField("Digite o conteúdo do post", text: $conteudo)
                }
                Button("Postar") {
                    Task {
                        _ = await post(autor, conteudo)
                        _ = try await reload()
                        isAddingPost = false
                    }
                }
            }
        }
    }
}

struct PostCell: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Autor:")
                    .fontWeight(.bold)
                Text(post.autor)
            }
            
            HStack {
                Text("Conteúdo:")
                    .fontWeight(.bold)
                Text(post.conteudo)
            }

            HStack {
                Text("Views:")
                    .fontWeight(.bold)
                Text("\(post.views)")
            }

            HStack {
                Text("Criado:")
                    .fontWeight(.bold)
                Text(post.created)
            }

            HStack {
                Text("Atualizado:")
                    .fontWeight(.bold)
                Text(post.updated)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }

}
