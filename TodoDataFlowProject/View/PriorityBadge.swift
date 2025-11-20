//
//  PriorityBadge.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI


struct PriorityBadge: View {
    
    let priority: Todo.Priority
    
    var body: some View {
        Self._printChanges()
        
        return Text(priority.rawValue)
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(priority.color.opacity(0.2))
            .foregroundColor(priority.color)
            .cornerRadius(4)
    }
}

#Preview {
    PriorityBadge(priority: .high)
}
