import Foundation

enum Kind: String, Codable, CaseIterable {
    case income = "Receita", expense = "Despesa", budget = "Orçamento"
}

struct Entry: Codable {
    var month: String
    var label: String
    var kind: Kind
    var cents: Int
}

final class Ledger {
    private let key = "monthly-entries"
    private(set) var rows: [Entry] = []
    init() {
        if let data = UserDefaults.standard.data(forKey: key) {
            rows = (try? JSONDecoder().decode([Entry].self, from: data)) ?? []
        }
    }
    private func persist() {
        UserDefaults.standard.set(try? JSONEncoder().encode(rows), forKey: key)
    }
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
