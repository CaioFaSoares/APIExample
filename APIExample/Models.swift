//
//  Post.swift
//  APIExample
//
//  Created by Caio Soares on 02/10/25.
//

import Foundation

struct Post: Codable, Identifiable {
    let id: String
    let collectionId: String
    let collectionName: String
    let autor: String
    let conteudo: String
    let views: Int
    let created: String
    let updated: String
}

struct PostResponse: Codable {
    let page: Int
    let perPage: Int
    let totalPages: Int
    let totalItems: Int
    let items: [Post]
}
