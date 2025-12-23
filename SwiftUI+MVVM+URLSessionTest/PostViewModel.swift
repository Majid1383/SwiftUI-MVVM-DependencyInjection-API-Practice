//
//  PostViewModel.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import Foundation
import Combine

final class PostViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage : String?
    
    private let postService: PostServiceProtocol
    
    init(postService: PostServiceProtocol){
        self.postService = postService
    }
    
    func loadPosts() async {
        
        isLoading = true
        errorMessage = nil
        
        do {
            posts = try await postService.fetchPosts()
        }catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
