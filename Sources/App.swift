import UIKit

@main
final class App: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    func application(_ application: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let screen = UIWindow(frame: UIScreen.main.bounds)
        screen.rootViewController = UINavigationController(rootViewController: BudgetController())
        screen.makeKeyAndVisible()
        window = screen
        return true
    }
}

final class BudgetController: UITableViewController {
    let ledger = Ledger()
    var offset = 0
    var month: String {
        let date = Calendar.current.date(byAdding: .month, value: offset, to: Date())!
        let parts = Calendar.current.dateComponents([.year, .month], from: date)
        return String(format: "%04d-%02d", parts.year!, parts.month!)
    }
    var indices: [Int] { ledger.rows.indices.filter { ledger.rows[$0].month == month } }
    func money(_ cents: Int) -> String {
        (Double(cents) / 100).formatted(.currency(code: "BRL"))
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.leftBarButtonItems = [
            UIBarButtonItem(title: "‹", style: .plain, target: self, action: #selector(previous)),
            UIBarButtonItem(title: "›", style: .plain, target: self, action: #selector(next))
        ]
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(newEntry))
        refreshRows()
    }
    @objc func previous() { offset -= 1; refreshRows() }
    @objc func next() { offset += 1; refreshRows() }
    func refreshRows() {
        title = month
        tableView.reloadData()
    }
    @objc func newEntry() {
        let dialog = UIAlertController(title: "Novo lançamento", message: month, preferredStyle: .alert)
        dialog.addTextField { $0.placeholder = "Descrição" }
        dialog.addTextField { $0.placeholder = "Valor"; $0.keyboardType = .decimalPad }
        for kind in Kind.allCases {
            dialog.addAction(UIAlertAction(title: kind.rawValue, style: .default) { [weak self, weak dialog] _ in
                guard let self, let fields = dialog?.textFields, let label = fields[0].text, !label.isEmpty,
                      let text = fields[1].text, let value = Decimal(string: text.replacingOccurrences(of: ",", with: ".")),
                      value > 0, value <= 100000000 else { return }
                let cents = NSDecimalNumber(decimal: value * 100).intValue
                self.ledger.add(Entry(month: self.month, label: label, kind: kind, cents: cents))
                self.refreshRows()
            })
        }
        dialog.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(dialog, animated: true)
    }
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        let expenses = ledger.sum(month, .expense)
        return "Saldo \(money(ledger.sum(month, .income) - expenses)) • Despesas \(money(expenses)) • Limite \(money(ledger.sum(month, .budget)))"
    }
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { indices.count }
    override func tableView(_ tableView: UITableView, cellForRowAt path: IndexPath) -> UITableViewCell {
        let entry = ledger.rows[indices[path.row]]
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.textLabel?.text = entry.label
        cell.detailTextLabel?.text = entry.kind.rawValue + " • " + money(entry.cents)
        return cell
    }
    override func tableView(_ tableView: UITableView, commit style: UITableViewCell.EditingStyle, forRowAt path: IndexPath) {
        if style == .delete { ledger.delete(indices[path.row]); refreshRows() }
    }
}
