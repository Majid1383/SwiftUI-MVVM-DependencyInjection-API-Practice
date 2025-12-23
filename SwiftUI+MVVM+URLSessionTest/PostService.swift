//
//  PostService.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import Foundation

final class PostService: PostServiceProtocol{
    
    private let urlSession: URLSession
    private let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
    
    func fetchPosts() async throws -> [Post] {
        let (data, response) = try await urlSession.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,(200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([Post].self, from: data)
    }
}
