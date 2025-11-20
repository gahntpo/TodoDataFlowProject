//
//  TodoRow.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//

import SwiftUI

struct TodoRow: View {
    let todo: Todo
    let onToggle: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        Self._printChanges()
        
        return HStack {
            Button(action: onToggle) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(todo.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
            
            Text(todo.title)
                .strikethrough(todo.isCompleted)
                .foregroundColor(todo.isCompleted ? .secondary : .primary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            PriorityBadge(priority: todo.priority)
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
                    .font(.caption)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .background(todo.isCompleted ? Color.gray.opacity(0.05) : Color.clear)
    }
}


#Preview {
    TodoRow(todo: Todo.example) {
        
    } onDelete: {
        
    }
}
