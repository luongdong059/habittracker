//
//  DeveloperPreview.swift
//  habittracker
//
//  Created by DongNguyen on 23/9/25.
//

import Foundation

class DeveloperPreview {
    static var habits:[Habit] = [
        .init(id: NSUUID().uuidString,emoji: "🧘" , title: "Meditation", description: "Take 10 mimutes to breath", streak: 0),
        .init(id: NSUUID().uuidString,emoji: "🏋️", title: "Workout", description: "Go to the gym at least 30 minutes", streak: 0),
        .init(id: NSUUID().uuidString,emoji: "📷",title: "Social", description: "Call at least one relative", streak: 0)
    ]
}
