import Foundation

protocol EntryStore {
    func load() -> [Entry]
    func save(_ rows: [Entry])
}

final class Ledger {
    private let store: EntryStore
    private(set) var rows: [Entry]
    init(store: EntryStore) {
        self.store = store
        rows = store.load()
    }
    private func persist() { store.save(rows) }
    func add(_ entry: Entry) {
        rows.append(entry)
        persist()
    }
    func delete(_ index: Int) {
        rows.remove(at: index)
        persist()
    }
    func sum(_ month: String, _ kind: Kind) -> Int {
        rows.filter { $0.month == month && $0.kind == kind }.reduce(0) { $0 + $1.cents }
    }
}
