//
//  ContentView.swift
//  Push Notification
//
//  Created by Siddhartha Acharya on 28/08/24.
//

import SwiftUI
import UserNotifications
import CoreLocation

class NotificationManager {
    static let shared = NotificationManager()
    
    func requestAccess() {
        let option: UNAuthorizationOptions = [.alert, .sound, .badge]
        UNUserNotificationCenter.current().requestAuthorization(options: option) { (success, error) in
            if let error = error {
                print("Error: \(error)")
            }
            else {
                print("success")
            }
        }
    }
    
    func scheduleNotification() {
           let content = UNMutableNotificationContent()
           var dateComponent = DateComponents()
           let calendar: Calendar = Calendar.current
           
           print("isExpired")
           content.title = "Push Notification"
           content.subtitle = "Notification done"
           content.sound = .default
           content.badge = 1
           
           // Trigger the notification immediately
           dateComponent.second = calendar.component(.second, from: Date()) + 1
           let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponent, repeats: false)
           
           let request = UNNotificationRequest(identifier: UUID().uuidString,
                                               content: content,
                                               trigger: trigger)
           UNUserNotificationCenter.current().add(request)
       }
    
    func cancleNotification() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().removeAllDeliveredNotifications()
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Button("Request permission") {
                NotificationManager.shared.requestAccess()
            }
            
            Spacer()
            
            Button("Get Notification") {
                NotificationManager.shared.scheduleNotification()
            }
        }
        .onAppear {
            UIApplication.shared.applicationIconBadgeNumber = 0
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
