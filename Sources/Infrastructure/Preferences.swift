import Foundation

struct Preferences: EntryStore {
    private let key = "monthly-entries"
    func load() -> [Entry] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([Entry].self, from: data)) ?? []
    }
    func save(_ rows: [Entry]) {
        UserDefaults.standard.set(try? JSONEncoder().encode(rows), forKey: key)
    }
}
