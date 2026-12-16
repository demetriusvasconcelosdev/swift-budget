# App de Finanças

Track monthly income, spending and budget limits in a UIKit app.

## Run locally

On macOS install Xcode and XcodeGen, run `xcodegen generate`, open MonthlyBudget.xcodeproj and select an iOS 16+ simulator. Tap + to record a value and swipe left to delete.

Local prototype using UserDefaults. It does not connect to Firebase. Use sample data only.

## Project structure

The application ledger depends on EntryStore. A UserDefaults adapter implements it. The domain contains entry values and Presentation renders them in UIKit.
