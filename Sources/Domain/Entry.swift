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
