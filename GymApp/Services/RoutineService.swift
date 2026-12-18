import Foundation
import FirebaseFirestore

// P03 y P04: lectura y escritura en Firestore
struct RoutineService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("routine")
    }

    // P03: guardar
    func add(_ item: RoutineItem) throws {
        _ = try collection.addDocument(from: item)
    }

    // P04: escuchar en tiempo real (los más recientes primero)
    func listen(onChange: @escaping ([RoutineItem]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration {
        collection
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onError(error)
                    return
                }
                let items = snapshot?.documents.compactMap { document in
                    try? document.data(as: RoutineItem.self)
                } ?? []
                onChange(items)
            }
    }
}
