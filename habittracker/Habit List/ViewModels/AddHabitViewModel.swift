//
//  AddHabitViewModel.swift
//  habittracker
//
//  Created by DongNguyen on 24/9/25.
//

import Combine
import Foundation

class AddHabitViewModel: ObservableObject {
    @Published var emoji: String = ""
    @Published var title: String = ""
    @Published var description: String = ""
    @Published var error: String = ""

    func addNewHabit() -> Bool {
        //1 Validation
        if validateNewHabit() {
            error = ""

            //2 Saving
            DeveloperPreview.habits.append(
                Habit(
                    id: UUID().uuidString,
                    emoji: emoji,
                    title: title,
                    description: description,
                    streak: 0
                )
            )
            eraseTextField()
        } else {
            error = "Please fill all the fields"
            return false
        }

        return true

    }

    func validateNewHabit() -> Bool {
        return emoji.count > 0 && title.count > 1 && description.count > 1
    }

    func eraseTextField() {
        //3 Erase data
        emoji = ""
        title = ""
        description = ""
    }
}
