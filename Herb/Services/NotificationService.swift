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

    private static let notificationHour = 9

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

        let center = UNUserNotificationCenter.current()
        center.setNotificationCategories([category])

        let content = UNMutableNotificationContent()

        content.title = task.title
        content.body = "Renewal is due today."
        content.sound = .default
        content.categoryIdentifier = "RENEWAL_CATEGORY"

        let identifier = task.id.uuidString

        center.removePendingNotificationRequests(withIdentifiers: [identifier])

        let calendar = Calendar.current

        var components = calendar.dateComponents(
            [.year, .month, .day],
            from: task.renewalDate
        )
        components.hour = Self.notificationHour
        components.minute = 0

        let trigger: UNNotificationTrigger

        if let fireDate = calendar.date(from: components),
           fireDate > Date() {

            trigger = UNCalendarNotificationTrigger(
                dateMatching: components,
                repeats: false
            )
        } else {

            trigger = UNTimeIntervalNotificationTrigger(
                timeInterval: 5,
                repeats: false
            )
        }

        let request = UNNotificationRequest(
            identifier: identifier,
            content: content,
            trigger: trigger
        )

        center.add(request)
    }
}
