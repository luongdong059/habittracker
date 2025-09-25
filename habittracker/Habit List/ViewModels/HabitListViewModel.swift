//
//  HabitListViewModel.swift
//  habittracker
//
//  Created by DongNguyen on 23/9/25.
//

import Combine
import Foundation

class HabitListViewModel: ObservableObject {
    @Published var habits = [Habit]()
    @Published var dateString: String = Date().formatted()

    init() {
        habits = DeveloperPreview.habits
        dateString = updateDateString()
    }

    func updateDateString() -> String {
        let currentDate = Date()

        let formatter = DateFormatter()
        formatter.timeStyle = .none
        formatter.dateStyle = .long

        return formatter.string(from: currentDate)
    }

    func onAddHabitDissmissed() {
        habits = DeveloperPreview.habits
    }
}
