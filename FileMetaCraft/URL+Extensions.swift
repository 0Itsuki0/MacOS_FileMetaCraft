//
//  URL+Extensions.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/14.
//

import Foundation

extension URL {
    var isDirectory: Bool {
        return (try? resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory
            == true
    }
    var createdAt: Date {
        let _ = self.startAccessingSecurityScopedResource()
        let values = try? self.resourceValues(forKeys: [.creationDateKey])
        self.stopAccessingSecurityScopedResource()

        return values?.creationDate ?? Date()
    }

    var modifiedAt: Date {
        let _ = self.startAccessingSecurityScopedResource()

        let values = try? self.resourceValues(forKeys: [
            .contentModificationDateKey
        ])
        self.stopAccessingSecurityScopedResource()

        return values?.contentModificationDate ?? Date()
    }
}
