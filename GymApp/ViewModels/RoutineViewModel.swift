import Foundation
import Observation
import FirebaseFirestore

@MainActor
@Observable
final class RoutineViewModel {
    var items: [RoutineItem] = []
    var errorMessage: String?

    private let service = RoutineService()
    private var listener: ListenerRegistration?

    // P03: ¿ya está guardado este ejercicio?
    func contains(_ exercise: Exercise) -> Bool {
        items.contains { $0.exerciseId == exercise.id }
    }

    func add(_ exercise: Exercise) {
        guard !contains(exercise) else { return }
        do {
            try service.add(RoutineItem(exercise: exercise))
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // P04: encender y apagar el listener
    func startListening() {
        guard listener == nil else { return }
        listener = service.listen { [weak self] items in
            Task { @MainActor in self?.items = items }
        } onError: { [weak self] error in
            Task { @MainActor in self?.errorMessage = error.localizedDescription }
        }
    }

    func stopListening() {
        listener?.remove()
        listener = nil
    }
}
