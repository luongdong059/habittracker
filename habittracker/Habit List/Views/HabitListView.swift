//
//  SwiftUIView.swift
//  habittracker
//
//  Created by DongNguyen on 22/9/25.
//

import SwiftUI

struct HabitListView: View {
    @StateObject var viewModel = HabitListViewModel()
    @State var showAddNewHabit: Bool = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                Text(
                    "Don't forget what made you start this!\nYou can get through it!"
                )
                .font(.title)
                .fontWeight(.bold)
                .padding(.top, 30)

                VStack(alignment: .leading, spacing: 5) {
                    Text(viewModel.dateString)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundStyle(.cyan)

                    Text("🔥 1 day streak")
                        .font(.title3)
                }

                LazyVStack(spacing: 20) {
                    ForEach(viewModel.habits) {
                        habit in HabitButtonView(habit: habit)
                    }
                }

                HStack {
                    Spacer()
                    Button(
                        action: {
                            showAddNewHabit = true
                        },
                        label: {
                            Image(systemName: "plus.circle.fill")
                                .font(Font.system(size: 50))
                                .foregroundStyle(.orange)
                        }
                    )
                }
                Spacer()
            }.padding()
        }.sheet(
            isPresented: $showAddNewHabit,
            onDismiss: {
                viewModel.onAddHabitDissmissed()
            },
            content: {
                AddHabitView().presentationDragIndicator(.visible)
            }
        )

    }
}

#Preview {
    HabitListView()
}
