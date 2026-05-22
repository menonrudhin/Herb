//
//  NotificationService.swift
//  Herb
//
//  Created by Rudhin Menon on 2026-05-21.
//

import Foundation
import UserNotifications

final class NotificationService {

    static let shared = NotificationService()

    func requestPermission() {

        UNUserNotificationCenter.current()
            .requestAuthorization(
                options: [.alert, .sound, .badge]
            ) { _, _ in }
    }

    func scheduleNotification(for task: RenewalTask) {

        let renewAction = UNNotificationAction(
            identifier: "RENEW_ACTION",
            title: "Renewed"
        )

        let snoozeAction = UNNotificationAction(
            identifier: "SNOOZE_ACTION",
            title: "Snooze 1 Day"
        )

        let category = UNNotificationCategory(
            identifier: "RENEWAL_CATEGORY",
            actions: [renewAction, snoozeAction],
            intentIdentifiers: []
        )

        UNUserNotificationCenter.current()
            .setNotificationCategories([category])

        let content = UNMutableNotificationContent()

        content.title = task.title
        content.body = "Renewal is due today."
        content.sound = .default
        content.categoryIdentifier = "RENEWAL_CATEGORY"

        let components = Calendar.current.dateComponents(
            [.year, .month, .day],
            from: task.renewalDate
        )

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: components,
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: task.id.uuidString,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current()
            .add(request)
    }
}
