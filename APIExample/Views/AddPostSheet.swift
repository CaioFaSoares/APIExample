//
//  AddPostSheet.swift
//  APIExample
//
//  Created by Caio Soares on 02/10/25.
//

import Foundation

extension ViewModel {
    
    func submitPost(autor: String, conteudo: String) async {
        isPosting = true

        let url = URL(string: "http://127.0.0.1:8090/api/collections/posts/records")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "autor": autor,
            "conteudo": conteudo,
            "views": 0
        ]

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body)
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                return
            }
            
            isPosting = false

        } catch {
            print("Erro ao enviar post: \(error.localizedDescription)")
        }
    }

}
