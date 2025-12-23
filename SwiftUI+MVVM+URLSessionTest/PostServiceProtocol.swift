//
//  PostServiceProtocol.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import Foundation

protocol PostServiceProtocol {
    func fetchPosts() async throws -> [Post]
}
