//
//  AddTodoSheet.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//

import SwiftUI

struct AddTodoSheet: View {
    
    @Bindable var store: TodoStore
    
    @State private var title = ""
    @State private var priority = Todo.Priority.medium
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Self._printChanges()
        
        return NavigationStack {
            Form {
                TextField("Todo title", text: $title)
                
                Picker("Priority", selection: $priority) {
                    ForEach(Todo.Priority.allCases, id: \.self) { priority in
                        Text(priority.rawValue).tag(priority)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
            }
            .navigationTitle("New Todo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        if !title.isEmpty {
                            store.addTodo(title, priority: priority)
                            dismiss()
                        }
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}


#Preview {
    AddTodoSheet(store: TodoStore())
}
