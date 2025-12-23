//
//  PostListView.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import SwiftUI

struct PostListView: View {
    
    @StateObject private var viewModel : PostViewModel
    
    init(viewModel: PostViewModel){
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            Group{
                if viewModel.isLoading {
                    ProgressView("Loading...")
                }else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                }else {
                    List(viewModel.posts){ post in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Posts")
        }
        .task{
            await viewModel.loadPosts()
        }
    }
}


