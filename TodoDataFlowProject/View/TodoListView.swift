//
//  TodoListView.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI

struct TodoListView: View {
    
    let todos: [Todo]
    let onToggle: (Todo) -> Void
    let onDelete: (Todo) -> Void
    
    var body: some View {
        Self._printChanges()
        
        return ScrollView {
            LazyVStack(spacing: 0) {
                if todos.isEmpty {
                    EmptyStateView()
                        .padding(.vertical, 40)
                } else {
                    ForEach(todos) { todo in
                        TodoRow(
                            todo: todo,
                            onToggle: { onToggle(todo) },
                            onDelete: { onDelete(todo) }
                        )
                        Divider()
                    }
                }
            }
        }
    }
}

#Preview {
    TodoListView(todos: Todo.examples) { _ in
    
    } onDelete: { _ in
        
    }
}

#Preview("Empty State") {
    TodoListView(todos: []) { _ in
    
    } onDelete: { _ in
        
    }
}
