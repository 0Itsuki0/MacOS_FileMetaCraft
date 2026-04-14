//
//  FileMetaCraftApp.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/13.
//

import SwiftUI

@main
struct FileMetaCraftApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    // will crash
//    init() {
//        NSApp.servicesProvider = ServicesProvider.shared
//        NSUpdateDynamicServices()
//    }
    
    var body: some Scene {
        WindowGroup(for: [URL].self, content: { $urls in
            ContentView(urls: $urls)
                .frame(width: 620, height: 400)
                .fixedSize()
        }, defaultValue: {
            return []
        })
        .windowResizability(.contentSize)
        .restorationBehavior(.disabled)
    }
}
