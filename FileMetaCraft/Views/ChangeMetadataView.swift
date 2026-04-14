//
//  ChangeMetadataView.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/14.
//

import SwiftUI

struct ChangeMetadataView: View {
    @Binding var url: URL?

    @State private var createdAt: Date = Date()
    @State private var contentModifiedAt: Date = Date()

    var body: some View {

        if let url {
            VStack(alignment: .leading, spacing: 16) {
                Text(url.lastPathComponent)
                    .font(.title3)
                    .fontWeight(.semibold)

                HStack {
                    Text("Created At")

                    DatePicker(
                        selection: $createdAt,
                        in: ...Date(),
                        displayedComponents: [.date, .hourAndMinute],
                        label: {}
                    )
                    .labelsHidden()
                    .datePickerStyle(.stepperField)
                    .onChange(
                        of: self.createdAt,
                        {
                            self.setCreationDate()
                        }
                    )

                }

                HStack {
                    Text("Modified At")

                    DatePicker(
                        selection: $contentModifiedAt,
                        in: self.createdAt...Date(),
                        displayedComponents: [.date, .hourAndMinute],
                        label: {}
                    )
                    .labelsHidden()
                    .datePickerStyle(.stepperField)
                    .onChange(
                        of: self.contentModifiedAt,
                        {
                            self.setContentModificationDate()
                        }
                    )
                }
            }
            .onChange(
                of: self.url,
                initial: true,
                { (old, new) in
                    if let url = self.url {
                        let _ = url.startAccessingSecurityScopedResource()

                        let values = try? url.resourceValues(forKeys: [
                            .contentModificationDateKey,
                            .creationDateKey,
                            .attributeModificationDateKey,
                        ])
                        url.stopAccessingSecurityScopedResource()
                        self.createdAt = values?.creationDate ?? .distantPast
                        Task {
                            // A little delay after setting created At, otherwise, won't be reflected correctly
                            try? await Task.sleep(for: .microseconds(100))
                            self.contentModifiedAt =
                                values?.contentModificationDate ?? .distantPast
                        }

                    }
                }
            )
        }
    }

    private func setCreationDate() {
        let _ = url?.startAccessingSecurityScopedResource()
        var values = URLResourceValues()
        values.creationDate = self.createdAt
        do {
            try self.url?.setResourceValues(values)
        } catch (let error) {
            print(error)
        }
        url?.stopAccessingSecurityScopedResource()
    }

    private func setContentModificationDate() {
        let _ = url?.startAccessingSecurityScopedResource()

        var values = URLResourceValues()
        values.contentModificationDate = self.contentModifiedAt
        do {
            try self.url?.setResourceValues(values)
        } catch (let error) {
            print(error)
        }
        url?.stopAccessingSecurityScopedResource()

    }
}
