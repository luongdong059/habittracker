//
//  AddHabitView.swift
//  habittracker
//
//  Created by DongNguyen on 24/9/25.
//

import SwiftUI

struct AddHabitView: View {

    @StateObject var viewModel = AddHabitViewModel()
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 20) {
            // Emoji
            TextField("🤞", text: $viewModel.emoji.maxLength(1))
                .frame(width: 68)
                .font(.system(size: 60))

            TextField("Title", text: $viewModel.title.maxLength(25))
                .font(.title)
                .fontWeight(.bold)
                .padding(8)  // tạo khoảng cách giữa text và viền
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)  // viền xám mỏng
                )

            TextField("Description", text: $viewModel.description.maxLength(70))
                .font(.title2)
                .padding(8)  // tạo khoảng cách giữa text và viền
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)  // viền xám mỏng
                )
                .multilineTextAlignment(.leading)

            if viewModel.error.count > 0 {
                Text(viewModel.error).foregroundStyle(.red)
            }
            Button(
                action: {
                    if viewModel.addNewHabit() {
                        presentationMode.wrappedValue.dismiss()
                    }
                },
                label: {
                    Text("Add")
                        .foregroundStyle(.white)
                        .padding()
                        .fontWeight(.bold)
                        .background(.orange)
                        .cornerRadius(10)
                }
            )
        }.padding()
    }
}

extension Binding where Value == String {
    func maxLength(_ limit: Int) -> Self {
        if (self.wrappedValue.count) > limit {
            DispatchQueue.main.async {
                self.wrappedValue = String(self.wrappedValue.prefix(limit))
            }
        }
        return self
    }
}

#Preview {
    AddHabitView()
}
