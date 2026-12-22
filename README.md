# App de Finanças

Track monthly income, spending and budget limits in a UIKit app.

## Run locally

On macOS install Xcode and XcodeGen, run `xcodegen generate`, open MonthlyBudget.xcodeproj and select an iOS 16+ simulator. Tap + to record a value and swipe left to delete.

Local prototype using UserDefaults. It does not connect to Firebase. Use sample data only.

## Project structure

The application ledger depends on EntryStore. A UserDefaults adapter implements it. The domain contains entry values and Presentation renders them in UIKit.

<!-- fluxo -->
## Exemplo de execução

A demonstração local usa `Ledger` com um armazenamento temporário em memória. Ao lançar receita, despesa e orçamento, os totais são separados por mês e tipo em centavos. Depois de excluir a despesa e recarregar os registros, o total dessa categoria volta a zero. A captura é do núcleo Swift em Linux. A tela UIKit exige Xcode.

![Teste do livro de lançamentos com um programa auxiliar em Swift](docs/fluxo/1.png)
<!-- /fluxo -->
