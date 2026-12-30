//
//  ContentView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 07/09/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    var body: some View {
        NavigationStack {
            WorkoutListView()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: WorkoutSession.self, inMemory: true)
}
