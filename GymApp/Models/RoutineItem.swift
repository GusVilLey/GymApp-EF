import Foundation
import FirebaseFirestore

// P03: documento de la colección "routine" en Firestore
struct RoutineItem: Identifiable, Codable {
    @DocumentID var id: String?
    let exerciseId: Int
    let name: String
    let category: String
    let imageURL: String?
    let addedAt: Date

    init(exercise: Exercise, addedAt: Date = .now) {
        self.exerciseId = exercise.id
        self.name = exercise.name
        self.category = exercise.category
        self.imageURL = exercise.imageURL?.absoluteString
        self.addedAt = addedAt
    }
}
