//
//  TodoStore.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/19/25.
//


import SwiftUI
import Observation

@Observable
class TodoStore {
    var todos: [Todo] = [
        Todo(title: "Buy groceries", isCompleted: false, priority: .high),
        Todo(title: "Call dentist", isCompleted: false, priority: .medium),
        Todo(title: "Finish SwiftUI demo", isCompleted: true, priority: .high),
        Todo(title: "Water plants", isCompleted: false, priority: .low),
        Todo(title: "Read documentation", isCompleted: true, priority: .medium)
    ]
    
    var currentFilter: Filter = .all
    var searchText = ""
    
    // Computed - will cause dependent views to update
    var filteredTodos: [Todo] {
        print("🔄 Computing filtered todos")
        
        var result = todos
        
        // Apply filter
        switch currentFilter {
        case .all:
            break
        case .active:
            result = result.filter { !$0.isCompleted }
        case .completed:
            result = result.filter { $0.isCompleted }
        }
        
        // Apply search
        if !searchText.isEmpty {
            result = result.filter { 
                $0.title.localizedCaseInsensitiveContains(searchText) 
            }
        }
        
        return result
    }
    
    var activeCount: Int {
        print("🔄 Computing active count")
        return todos.filter { !$0.isCompleted }.count
    }
    
    var completedCount: Int {
        print("🔄 Computing completed count")
        return todos.filter { $0.isCompleted }.count
    }
    
    func toggleTodo(_ todo: Todo) {
        print("✏️ Toggling todo: \(todo.title)")
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos[index].isCompleted.toggle()
        }
    }
    
    func deleteTodo(_ todo: Todo) {
        print("🗑️ Deleting todo: \(todo.title)")
        todos.removeAll { $0.id == todo.id }
    }
    
    func addTodo(_ title: String, priority: Todo.Priority) {
        print("➕ Adding todo: \(title)")
        todos.append(Todo(title: title, isCompleted: false, priority: priority))
    }
    
    func clearCompleted() {
        print("🧹 Clearing completed todos")
        todos.removeAll { $0.isCompleted }
    }
    
    func toggleAll() {
        print("🔄 Toggling all todos")
        let allCompleted = todos.allSatisfy { $0.isCompleted }
        for index in todos.indices {
            todos[index].isCompleted = !allCompleted
        }
    }
}