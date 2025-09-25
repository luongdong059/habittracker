//
//  HabitButtonViewModel.swift
//  habittracker
//
//  Created by DongNguyen on 23/9/25.
//

import Combine
import Foundation

class HabitButtonViewModel: ObservableObject {
    @Published var habit: Habit

    init(habit: Habit) {
        self.habit = habit
    }

    func buttonHabitClicked() {
        habit.idDone.toggle()

        if habit.idDone {
            habit.streak += 1
        } else {
            habit.streak -= 1
        }
    }
}
