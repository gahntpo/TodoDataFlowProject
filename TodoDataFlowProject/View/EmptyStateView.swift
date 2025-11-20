//
//  EmptyStateView.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//

import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        Self._printChanges()
        
        return VStack(spacing: 8) {
            Image(systemName: "checkmark.seal.fill")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            Text("No todos found")
                .font(.headline)
            
            Text("Add a new todo or adjust filters")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    EmptyStateView()
}
