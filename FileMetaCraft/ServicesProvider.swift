//
//  ServicesProvider.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/14.
//

import SwiftUI

// Provider for NSService
class ServicesProvider: NSObject {
    var openWindowAction: OpenWindowAction = EnvironmentValues().openWindow

    static let shared = ServicesProvider()

    // Function name: Same name as NSServices > NSMessage Key
    // Function arguments: https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/SysServices/Articles/providing.html#//apple_ref/doc/uid/20000853-98262
    @objc func openFile(
        _ pboard: NSPasteboard,
        userData: String,
        error errorPointer: AutoreleasingUnsafeMutablePointer<NSString?>
    ) {
        guard pboard.canReadObject(forClasses: [NSURL.self]),
            let urls = pboard.readObjects(forClasses: [NSURL.self]) as? [URL]
        else {
            return
        }
        self.openWindowAction(value: urls)

        // IMPORTANT: make sure to clear contents after processing
        // otherwise, they will remain to be there even on the next app launch
        pboard.clearContents()

        // if returning a value is needed, for example, string
        // pboard.writeObjects(["Hello World"] as [NSPasteboardWriting])
    }
}
