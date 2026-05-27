//
//  HerbApp.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-19.
//

import SwiftUI
import SwiftData

@main
struct RenewlyApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: RenewalTask.self)
    }
}
