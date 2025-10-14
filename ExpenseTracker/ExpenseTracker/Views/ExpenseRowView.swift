import SwiftUI

struct ExpenseRowView: View {
    var expense: Expense
    @ObservedObject var viewModel: ExpenseViewModel

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(expense.title).font(.headline)
                Text(expense.category.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text("₩\(Int(expense.amount))")
                .font(.body)
                .fontWeight(.semibold)
        }
        // 오른쪽 스와이프: 삭제
        .swipeActions(edge: .trailing) {
            Button(role: .destructive) {
                viewModel.deleteExpense(expense)
            } label: {
                Label("삭제", systemImage: "trash")
            }
        }
        // 왼쪽 스와이프: 고정 토글
        .swipeActions(edge: .leading) {
            Button {
                viewModel.togglePin(expense)  
            } label: {
                Label(expense.isPaid ? "해제" : "고정", systemImage: "pin.fill")
            }
            .tint(.orange)
        }
    }
}

#Preview {
    ExpenseRowView(
        expense: Expense(title: "햄버거", amount: 12000, date: Date(), isPaid: true, category: .food),
        viewModel: ExpenseViewModel()
    )
}
