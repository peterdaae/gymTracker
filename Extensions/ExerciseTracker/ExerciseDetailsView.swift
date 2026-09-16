//
//  ExerciseDetailsView.swift
//  ExerciseTracker
//
//  Created by Peter Daae on 15/09/2026.
//

import SwiftUI

struct ExerciseDetailsView: View {
    let exerciseData: Exercise
    
    var body: some View {
        VStack(spacing: 16){
            Text("ID: \(exerciseData.id)")
            Text(exerciseData.dateSessionExercise)
            Text(exerciseData.titleSessionExercise)
                .font(.title)
        }
        Divider()
            ForEach(exerciseData.titleExercise.indices, id: \.self) { index in
                HStack {
                    Text(exerciseData.titleExercise[index])
                    Spacer()
                    Text("\(exerciseData.setsExercise[index]) sets")
                }
        }
        
        
    }
}

#Preview {
    let exerciseSession = exercises.first!
    ExerciseDetailsView(exerciseData: exerciseSession)
}
