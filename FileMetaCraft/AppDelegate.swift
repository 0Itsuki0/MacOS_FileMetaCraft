//
//  AppDelegate.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/13.
//


import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
//        NSUnregisterServicesProvider("itsuki.enjoy.FileMetaCraft")
//        NSApp.servicesProvider = nil
//        NSUpdateDynamicServices()

        NSApplication.shared.servicesProvider = ServicesProvider.shared
        NSUpdateDynamicServices()
    }
    
    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows: Bool) -> Bool {
        false
    }
}
