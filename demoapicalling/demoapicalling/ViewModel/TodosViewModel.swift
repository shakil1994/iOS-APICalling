//
//  TodosViewModel.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI
internal import Combine
import Foundation

@MainActor
class TodosViewModel: ObservableObject {
    @Published var todos: [TodosModel] = []
    @Published var isLoading = false
    
    /// Fetches todos. If userId is nil, fetches all todos.
    func fetchTodos(for userId: Int? = nil) async {
        isLoading = true
        
        // Construct URL: Use the specific user endpoint if an ID is provided
        var urlString = APIConstants.todos
        if let id = userId {
            urlString += "?userId=\(id)"
        }
        
        guard let url = URL(string: urlString) else {
            self.isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedTodos = try JSONDecoder().decode([TodosModel].self, from: data)
            
            // Update UI on Main Thread
            self.todos = decodedTodos
            self.isLoading = false
        }
        catch {
            print("Error fetching todos: \(error)")
            self.isLoading = false
        }
    }
}
