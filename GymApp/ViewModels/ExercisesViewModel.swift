import Foundation
import Observation

// P01: estados de la pantalla de ejercicios
enum LoadState {
    case loading
    case loaded([Exercise])
    case failed(String)
}

@MainActor
@Observable
final class ExercisesViewModel {
    var state: LoadState = .loading
    var category: ExerciseCategory = .chest

    private let service = ExerciseAPIService()

    func loadExercises() async {
        state = .loading
        do {
            let exercises = try await service.fetchExercises(category: category)
            state = .loaded(exercises)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
