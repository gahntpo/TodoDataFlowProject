//
//  Filter.swift
//  TodoDataFlowProject
//
//  Created by Karin Prater on 11/20/25.
//


import SwiftUI
import Observation

enum Filter: String, CaseIterable, Identifiable {
    case all = "All"
    case active = "Active"
    case completed = "Done"
    
    var id: Self { self }
}
