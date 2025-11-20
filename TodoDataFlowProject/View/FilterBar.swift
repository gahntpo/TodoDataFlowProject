//
//  FilterBar.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//

import SwiftUI

struct FilterBar: View {
    
    @Binding var currentFilter: Filter
    
    var body: some View {
        Self._printChanges()
        
        return HStack(spacing: 12) {
            ForEach(Filter.allCases) { filter in
                FilterButton(filter: filter,
                             isSelected: currentFilter == filter,
                             action: { currentFilter = filter })
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}

#Preview {
    
    @State @Previewable var currentFilter: Filter = .all
    
    FilterBar(currentFilter: $currentFilter)
}
