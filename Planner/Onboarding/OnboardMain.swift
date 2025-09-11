//
//  OnboardMain.swift
//  Planner
//
//  Created by Evan Huff on 9/2/25.
//

import SwiftUI

struct OnboardMain: View {
    @Binding var needsOnboarding: Bool
    @State private var currentPage = 0
    let subject = Subject.example

    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                // Page 1: Welcome
                VStack(spacing: 24) {
                    Image(systemName: "star.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.accentColor)
                    Text("Welcome to Planner!")
                        .font(.largeTitle)
                        .bold()
                    Text("Built by students for students.")
                        .multilineTextAlignment(.center)
                }
                .tag(0)
                
                //Page 2: Adding new subjects.
                VStack(spacing: 24) {
                    Image(systemName: "pencil.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundColor(.purple)
                    Text("Adding New Subjects")
                        .font(.title2)
                        .bold()
                    Text("Click on the manage button within the home screen to add or manage your subjects.")
                        .multilineTextAlignment(.center)
                }
                .tag(1)

                // Page 3: Today's Schedule
                VStack(spacing: 24) {
                    Image(systemName: "square.grid.2x2.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundColor(.blue)
                    Text("Adding your schedule")
                        .font(.title2)
                        .bold()
                    Text("Click on any subject to modify your schedule")
                        .multilineTextAlignment(.center)
                    HStack {
                        Image(systemName:"arrow.right")
                            //.resizable()
                            //.frame(width: 50, height: 50)
                        SubjectGrid(subject: subject)
                    }
                }
                .tag(2)

                // Page 4: iCloud Saving
                VStack(spacing: 24) {
                    Image(systemName: "icloud")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundColor(.mint)
                    Text("iCloud Support")
                        .font(.title2)
                        .bold()
                    Text("All your subjects and assignments are always synced to your devices through iCloud")
                        .multilineTextAlignment(.center)
                }
                .tag(3)

                // Page 5: Tips and Get Started
                VStack(spacing: 24) {
                    Image(systemName: "hand.tap.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundColor(.orange)
                    Text("You're Ready!")
                        .font(.title2)
                        .bold()
                    Button(action: {
                        needsOnboarding = false
                        UserDefaults.standard.set(true, forKey: "hasOnboarded")
                    }) {
                        Text("Get Started")
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.top, 16)
                }
                .tag(4)
            }
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .padding()
            .animation(.easeInOut, value: currentPage)
            Spacer()
        }
    }
}

#Preview {
    OnboardMain(needsOnboarding: .constant(true))
}
