//
//  Habit.swift
//  habittracker
//
//  Created by DongNguyen on 23/9/25.
//

import Foundation

struct Habit: Identifiable {
    let id: String
    var emoji: String
    var title: String
    var description: String
    var streak: Int
    var idDone: Bool=false
}
