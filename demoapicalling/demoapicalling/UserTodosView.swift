//
//  UserTodosView.swift
//  demoapicalling
//
//  Created by Md Shakhawat Hossen on 13/5/26.
//

import SwiftUI

struct UserTodosView: View {
    @StateObject var viewModel = TodosViewModel()
    let userId: Int
    @State private var todos: [TodosModel] = []
    @State private var isLoading = true
    
    var body: some View {
        List {
            // 2. Reference viewModel.isLoading
            if viewModel.isLoading {
                VStack {
                    Spacer()
                    ProgressView("Fetching tasks...")
                    Spacer()
                }
            } else {
                // 3. Reference viewModel.todos
                ForEach(viewModel.todos) { todo in
                    HStack {
                        Image(systemName: todo.completed ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(todo.completed ? .green : .gray)
                        
                        Text(todo.title)
                            .strikethrough(todo.completed)
                            .foregroundColor(todo.completed ? .secondary : .primary)
                    }
                }
            }
        }
        .navigationTitle("User Tasks")
        .task {
            // 4. Pass the userId to the function to filter the list
            //print("Fetching tasks for UserID: \(userId)")
            await viewModel.fetchTodos(for: userId)
        }
    }
}

#Preview {
    UserTodosView(userId: 1)
}
