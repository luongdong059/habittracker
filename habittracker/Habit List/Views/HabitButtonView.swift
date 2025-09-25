//
//  HabitButtonView.swift
//  habittracker
//
//  Created by DongNguyen on 23/9/25.
//

import SwiftUI

struct HabitButtonView: View {
    @ObservedObject var viewModel: HabitButtonViewModel

    init(habit: Habit) {
        viewModel = HabitButtonViewModel(habit: habit)
    }
    var body: some View {
        Button(
            action: {
                viewModel.buttonHabitClicked()

            },
            label: {
                HStack(alignment: .center, spacing: 15) {
                    Text(viewModel.habit.emoji)
                        .font(Font.system(size: 60))
                        .padding(.leading)
                    VStack {
                        Text(viewModel.habit.title)
                            .foregroundStyle(.orange)
                            .font(.title2)
                            .fontWeight(.semibold)

                        Text(viewModel.habit.description)
                            .foregroundStyle(Color(.label))
                            .font(.subheadline)

                        Text("\(viewModel.habit.streak) day Streak")
                            .foregroundStyle(Color(.label))
                            .font(.subheadline)

                    }
                    Spacer()
                    if viewModel.habit.idDone {
                        Image(systemName: "checkmark.circle.fill")
                            .font(Font.system(size: 30))
                            .foregroundStyle(.orange)
                            .padding(.trailing)
                    }

                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(15)
                .shadow(color: Color(.systemGray), radius: 3)
            }
        )
    }
}

#Preview {
    HabitButtonView(habit: DeveloperPreview.habits[0])
}
