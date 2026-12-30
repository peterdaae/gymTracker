//
//  AddWorkoutView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 15/09/2026.
//

import SwiftUI
import SwiftData

struct AddWorkoutView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var title = ""
    @State private var date = Date.now
    @State private var exercises: [ExerciseEntry] = []
    
    @State private var exerciseName = ""
    @State private var sets = 3
    @State private var reps = 10
    @State private var weight = 0.0
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Workout") {
                    TextField("e.g. Push day", text: $title)
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                }
                
                Section("Exercises") {
                    ForEach(exercises) { exercise in
                        Text("\(exercise.name): \(exercise.sets) × \(exercise.reps), \(exercise.weight, specifier: "%g") kg")
                    }
                    .onDelete { exercises.remove(atOffsets: $0) }
                }
                
                Section("Add exercise") {
                    TextField("Name", text: $exerciseName)
                    Stepper("Sets: \(sets)", value: $sets, in: 1...10)
                    Stepper("Reps: \(reps)", value: $reps, in: 1...50)
                    HStack {
                        Text("Weight (kg)")
                        TextField("0", value: $weight, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                    Button("Add exercise", action: addExercise)
                        .disabled(exerciseName.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .navigationTitle("New Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty || exercises.isEmpty)
                }
            }
        }
    }
    
    private func addExercise() {
        let name = exerciseName.trimmingCharacters(in: .whitespaces)
        exercises.append(ExerciseEntry(name: name, sets: sets, reps: reps, weight: max(0, weight)))
        exerciseName = ""
        weight = 0
    }
    
    private func save() {
        let session = WorkoutSession(title: title.trimmingCharacters(in: .whitespaces),
                                     date: date,
                                     exercises: exercises)
        modelContext.insert(session)
        dismiss()
    }
}

#Preview {
    AddWorkoutView()
        .modelContainer(for: WorkoutSession.self, inMemory: true)
}
