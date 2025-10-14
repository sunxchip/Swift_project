import Foundation

final class ExpenseViewModel: ObservableObject {
    @Published var expenses: [Expense] = []
    @Published var selectedCategory: Expense.Category? = nil

    init() {
        loadSampleData()
    }

    // 총지출
    var totalAmount: Double {
        filteredExpenses.reduce(0) { $0 + $1.amount }
    }

    // 카테고리 필터
    var filteredExpenses: [Expense] {
        if let category = selectedCategory {
            return expenses.filter { $0.category == category }
        }
        return expenses
    }

    // 고정된 항목
    var ispinnedExpenses: [Expense] {
        filteredExpenses.filter { $0.isPaid }.sorted { $0.date > $1.date }
    }

    // 일반 항목
    var unpinnedExpenses: [Expense] {
        filteredExpenses.filter { !$0.isPaid }.sorted { $0.date > $1.date }
    }

    // 단일 삭제
    func deleteExpense(_ expense: Expense) {
        expenses.removeAll { $0.id == expense.id }
    }

    // List.onDelete용 삭제 (IndexSet → id 매핑 후 원본에서 제거)
    func deleteExpense(at offsets: IndexSet, from source: [Expense]) {
        let idsToDelete = offsets.map { source[$0].id }
        expenses.removeAll { idsToDelete.contains($0.id) }
    }

    // 고정 토글
    func togglePin(_ expense: Expense) {
        if let index = expenses.firstIndex(where: { $0.id == expense.id }) {
            expenses[index].isPaid.toggle()
        }
    }

    // 샘플 데이터
    func loadSampleData() {
        expenses = [
            Expense(title: "점심식사", amount: 12000, date: Date(), isPaid: true,  category: .food),
            Expense(title: "지하철",   amount: 1400,  date: Date(), isPaid: false, category: .transport),
            Expense(title: "영화",     amount: 15000, date: Date(), isPaid: false, category: .entertainment),
            Expense(title: "스니커즈", amount: 89000, date: Date(), isPaid: false, category: .shopping),
            Expense(title: "택시",     amount: 10000, date: Date(), isPaid: false, category: .transport),
            Expense(title: "커피",     amount: 4500,  date: Date(), isPaid: false, category: .food),
        ]
    }
}
