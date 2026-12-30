//
//  WorkoutDetailView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 15/09/2026.
//

import SwiftUI

struct WorkoutDetailView: View {
    let session: WorkoutSession
    
    var body: some View {
        List {
            Section {
                Text(session.date, format: .dateTime.weekday(.wide).day().month().year())
                    .foregroundStyle(.secondary)
            }
            
            Section("Exercises") {
                ForEach(session.exercises) { exercise in
                    HStack {
                        Text(exercise.name)
                        Spacer()
                        Text("\(exercise.sets) × \(exercise.reps)")
                        if exercise.weight > 0 {
                            Text("\(exercise.weight, specifier: "%g") kg")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
        .navigationTitle(session.title)
    }
}

#Preview {
    NavigationStack {
        WorkoutDetailView(session: WorkoutSession.samples[0])
    }
}
