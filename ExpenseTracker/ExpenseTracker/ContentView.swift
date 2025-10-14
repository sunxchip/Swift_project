import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ExpenseViewModel()

    var body: some View {
        NavigationView {
            VStack {
                HeaderView(viewModel: viewModel)

                List {
                    if !viewModel.ispinnedExpenses.isEmpty {
                        Section("고정된 항목") {
                            ForEach(viewModel.ispinnedExpenses) { expense in
                                ExpenseRowView(expense: expense, viewModel: viewModel)
                            }
                            .onDelete { offsets in
                                viewModel.deleteExpense(at: offsets, from: viewModel.ispinnedExpenses)
                            }
                        }
                    }

                    Section("최근 지출") {
                        ForEach(viewModel.unpinnedExpenses) { expense in
                            ExpenseRowView(expense: expense, viewModel: viewModel)
                        }
                        .onDelete { offsets in
                            viewModel.deleteExpense(at: offsets, from: viewModel.unpinnedExpenses)
                        }
                    }
                }
                .navigationTitle("지출 관리")
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) { EditButton() }
                }
            }
        }
    }
}

#Preview { ContentView() }
