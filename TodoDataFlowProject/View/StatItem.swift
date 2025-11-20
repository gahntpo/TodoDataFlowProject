//
//  StatItem.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI

struct StatItem: View {
    
    let label: String
    let count: Int
    let color: Color
    
    var body: some View {
        Self._printChanges()
        
        return VStack(alignment: .leading,
                      spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text("\(count)")
                .font(.title2.bold())
                .foregroundColor(color)
        }
    }
}

#Preview {
    StatItem(label: "All",
             count: 1,
             color: .blue)
    
}
