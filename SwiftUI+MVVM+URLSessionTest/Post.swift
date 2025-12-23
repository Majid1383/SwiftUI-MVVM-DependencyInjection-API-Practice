//
//  Post.swift
//  SwiftUI+MVVM+URLSessionTest
//
//  Created by AbdulMajid Shaikh on 24/12/25.
//

import Foundation

struct Post : Decodable, Identifiable {
    let id: Int
    let title: String
    let body: String
}
