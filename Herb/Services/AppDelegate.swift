//
//  AppDelegate.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//

import ObjectiveC
import UIKit

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {

        UNUserNotificationCenter.current().delegate = self

        return true
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {

        if response.actionIdentifier == "SNOOZE_ACTION" {

            // Reschedule for tomorrow
        }

        completionHandler()
    }
}
