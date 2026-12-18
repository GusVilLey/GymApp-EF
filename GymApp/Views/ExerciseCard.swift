import SwiftUI

struct ExerciseCard: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ExerciseImage(url: exercise.imageURL)
                .frame(height: 120)
                .clipShape(.rect(cornerRadius: 12))
            Text(exercise.name)
                .font(.headline)
                .lineLimit(1)
            Text(exercise.category)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ExerciseCard(exercise: SampleExercises.all[0])
        .frame(width: 170)
        .padding()
}
