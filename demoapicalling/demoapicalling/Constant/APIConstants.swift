//
//  APIConstants.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI

struct APIConstants {
    // The base URL for the service
        static let baseURL = "https://jsonplaceholder.typicode.com"
        
        // Specific endpoints
        static let users = "\(baseURL)/users"
        static let posts = "\(baseURL)/posts"
        static let todos = "\(baseURL)/todos"
        
        // You can even add headers here if needed
        static let jsonHeader = ["Content-Type": "application/json"]
}
