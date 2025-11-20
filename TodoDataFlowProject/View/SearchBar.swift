//
//  SearchBar.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI

struct SearchBar: View {
    
    @Binding var text: String
    
    var body: some View {
        Self._printChanges()
        
        return HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search todos...", text: $text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
        }
        .padding()
    }
}

#Preview {
    @State @Previewable var text: String = ""
    
    SearchBar(text: $text)
}
