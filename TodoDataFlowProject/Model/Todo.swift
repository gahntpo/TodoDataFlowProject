//
//  Todo.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/19/25.
//


import SwiftUI
import Observation


//@Observable
//class Todo: Identifiable {

struct Todo: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool
    var priority: Priority
    
    init(title: String, isCompleted: Bool, priority: Priority) {
        self.title = title
        self.isCompleted = isCompleted
        self.priority = priority
    }
    
    enum Priority: String, CaseIterable {
        case low = "Low"
        case medium = "Medium" 
        case high = "High"
        
        var color: Color {
            switch self {
            case .low: return .gray
            case .medium: return .orange
            case .high: return .red
            }
        }
    }
}

extension Todo {
    static var example: Todo {
        Todo(title: "Buy groceries",
             isCompleted: false,
             priority: .high)
    }
    
    static var examples:  [Todo] {
        [Todo(title: "Buy groceries",
              isCompleted: false,
              priority: .high),
         Todo(title: "Call dentist",
              isCompleted: false,
              priority: .medium),
         Todo(title: "Finish SwiftUI demo",
              isCompleted: true,
              priority: .high),
         Todo(title: "Water plants",
              isCompleted: false,
              priority: .low),
         Todo(title: "Read documentation",
              isCompleted: true,
              priority: .medium)]
    }
}
