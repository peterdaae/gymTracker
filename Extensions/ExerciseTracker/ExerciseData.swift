//
//  ExerciseData.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 15/09/2026.
//

import Foundation

struct Exercise: Identifiable {
    let id = UUID()
    
    let titleSessionExercise: String
    let titleExercise: [String]
    let setsExercise: [Int]
    let weightExercise: [Double]
    let dateSessionExercise: String
}

let exercises: [Exercise] = [
    Exercise(titleSessionExercise: "Pushday",
             titleExercise: ["Benchpress", "Dips", "Incline Benchpress", "Flies"],
             setsExercise: [4, 4, 4, 4],
             weightExercise: [22.0, 22.5, 50.0, 15.50],
             dateSessionExercise: "07/09/2026"),
    
    Exercise(titleSessionExercise: "Pullday",
             titleExercise: ["Benchpress", "Dips", "Incline Benchpress", "Flies"],
             setsExercise: [4, 4, 4, 4],
             weightExercise: [22.0, 22.5, 50.0, 15.50],
             dateSessionExercise: "07/09/2026"),
    
    Exercise(titleSessionExercise: "Legday",
             titleExercise: ["Benchpress", "Dips", "Incline Benchpress", "Flies"],
             setsExercise: [4, 4, 4, 4],
             weightExercise: [22.0, 22.5, 50.0, 15.50],
             dateSessionExercise: "07/09/2026"),
    
    Exercise(titleSessionExercise: "Armday",
             titleExercise: ["Benchpress", "Dips", "Incline Benchpress", "Flies"],
             setsExercise: [4, 4, 4, 4],
             weightExercise: [22.0, 22.5, 50.0, 15.50],
             dateSessionExercise: "07/09/2026"),
    
]
