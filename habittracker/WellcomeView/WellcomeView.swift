//
//  ContentView.swift
//  habittracker
//
//  Created by DongNguyen on 22/9/25.
//

import SwiftUI

struct WellcomeView: View {
    let screenWidth = UIScreen.main.bounds.width
    let screenHeight = UIScreen.main.bounds.height

    var body: some View {
        NavigationView {
            ZStack {
                ZStack {
                    Circle()
                        .foregroundStyle(.cyan)
                        .frame(width: 300)
                        .offset(
                            x: -screenWidth / 2,
                            y: -screenHeight / 2
                        )
                    Circle()
                        .foregroundStyle(.green)
                        .frame(width: 300)
                        .offset(
                            x: screenWidth / 3,
                            y: screenHeight / 3
                        )
                    Circle()
                        .foregroundStyle(.yellow)
                        .frame(width: 200)
                        .offset(
                            x: screenWidth / 4,
                            y: -screenHeight / 4
                        )

                }
                VStack(alignment: .leading, spacing: 15) {
                    Text("Habit Tracker")
                        .font(.largeTitle)
                        .fontWeight(.heavy)

                    Text("The Habit Tracker that will change your life!")
                        .font(.title2)
                        .fontWeight(.semibold)

                    NavigationLink(
                        destination: HabitListView()
                            .navigationBarBackButtonHidden()
                    ) {
                        Text("Get Started")
                            .foregroundStyle(.white)
                            .padding()
                            .fontWeight(.bold)
                            .background(.orange)
                            .cornerRadius(10)
                    }
                }.padding()
            }
        }
    }
}

#Preview {
    WellcomeView()
}
