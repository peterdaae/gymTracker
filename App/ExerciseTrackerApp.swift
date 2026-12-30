//
//  ExerciseTrackerApp.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 07/09/2026.
//

import SwiftUI
import SwiftData

@main
struct ExerciseTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: WorkoutSession.self)
    }
}
