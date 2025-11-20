//
//  TodoApp.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/19/25.
//

import SwiftUI

struct ContentView: View {
    @State private var store = TodoStore()
    @State private var showAddSheet = false
    
    var body: some View {
        Self._printChanges()
        
        return NavigationStack {
            VStack(spacing: 0) {
                SearchBar(text: $store.searchText)
                
                FilterBar(currentFilter: $store.currentFilter)
                
                TodoListView(todos: store.filteredTodos,
                             onToggle: store.toggleTodo,
                             onDelete: store.deleteTodo)
                
                StatsBar(activeCount: store.activeCount,
                         completedCount: store.completedCount,
                         onClearCompleted: store.clearCompleted,
                         onToggleAll: store.toggleAll)
            }
            .navigationTitle("Todos")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddTodoSheet(store: store)
            }
        }
    }
}

#Preview {
    ContentView()
}
