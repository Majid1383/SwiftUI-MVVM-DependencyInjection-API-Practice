//
//  SwiftUI_MVVM_URLSessionTestApp.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import SwiftUI

@main
struct SwiftUI_MVVM_URLSessionTestApp: App {
    var body: some Scene {
        WindowGroup {
       let service = PostService()
            let viewModel = PostViewModel(postService: service)
            PostListView(viewModel: viewModel)
        }
    }
}
