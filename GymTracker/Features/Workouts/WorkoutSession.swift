//
//  WorkoutSession.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 15/09/2026.
//

import Foundation
import SwiftData

struct ExerciseEntry: Codable, Hashable, Identifiable {
    var id = UUID()
    var name: String
    var sets: Int
    var reps: Int
    var weight: Double
}

@Model
final class WorkoutSession {
    var title: String
    var date: Date
    var exercises: [ExerciseEntry]
    
    init(title: String, date: Date = .now, exercises: [ExerciseEntry] = []) {
        self.title = title
        self.date = date
        self.exercises = exercises
    }
}

extension WorkoutSession {
    // Example data used in previews
    static var samples: [WorkoutSession] {
        [
            WorkoutSession(title: "Push day", exercises: [
                ExerciseEntry(name: "Bench press", sets: 4, reps: 8, weight: 60),
                ExerciseEntry(name: "Dips", sets: 4, reps: 10, weight: 0),
                ExerciseEntry(name: "Incline bench press", sets: 3, reps: 10, weight: 22.5)
            ]),
            WorkoutSession(title: "Pull day", date: .now.addingTimeInterval(-86_400), exercises: [
                ExerciseEntry(name: "Deadlift", sets: 3, reps: 5, weight: 100),
                ExerciseEntry(name: "Pull-ups", sets: 4, reps: 8, weight: 0),
                ExerciseEntry(name: "Barbell row", sets: 4, reps: 10, weight: 50)
            ]),
            WorkoutSession(title: "Leg day", date: .now.addingTimeInterval(-172_800), exercises: [
                ExerciseEntry(name: "Squat", sets: 4, reps: 6, weight: 80),
                ExerciseEntry(name: "Leg press", sets: 3, reps: 12, weight: 120)
            ])
        ]
    }
}
