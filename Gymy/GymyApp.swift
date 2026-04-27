//
//  GymyApp.swift
//  Gymy
//
//  Created by Nur on 27/4/26.
//

import SwiftUI

@main
struct GymyApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView{
                OnboardingView()
            }.navigationViewStyle(.stack)
        }
    }
}
