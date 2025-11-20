//
//  FilterButton.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI

struct FilterButton: View {
    
    let filter: Filter
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Self._printChanges()
        
        return Button(action: action) {
            Text(filter.rawValue)
                .font(.subheadline)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}


#Preview {
    FilterButton(filter: .active,
                 isSelected: false) {
        
    }
}
