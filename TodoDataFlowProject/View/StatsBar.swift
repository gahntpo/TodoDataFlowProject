//
//  StatsBar.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//

import SwiftUI

struct StatsBar: View {
    
    let activeCount: Int
    let completedCount: Int
    let onClearCompleted: () -> Void
    let onToggleAll: () -> Void
    
    var body: some View {
        Self._printChanges()
        
        return VStack(spacing: 12) {
            HStack {
                StatItem(label: "Active", count: activeCount, color: .blue)
                Spacer()
                StatItem(label: "Done", count: completedCount, color: .green)
            }
            
            HStack(spacing: 12) {
                Button("Toggle All", action: onToggleAll)
                    .buttonStyle(.bordered)
                
                Button("Clear Done", action: onClearCompleted)
                    .buttonStyle(.borderedProminent)
                    .disabled(completedCount == 0)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
    }
}

#Preview {
    StatsBar(activeCount: 3,
             completedCount: 5) {
        
    } onToggleAll: {
        
    }

}
