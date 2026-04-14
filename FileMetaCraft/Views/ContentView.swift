//
//  ContentView.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/13.
//

import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @Binding var urls: [URL]
    @State private var selectedURL: URL?
    @State private var showImporter = false
    var body: some View {
        VStack {
            if urls.isEmpty {
                Button(
                    action: {
                        showImporter = true
                    },
                    label: {
                        Text("Open File/Folder")
                    }
                )
            } else {
                NavigationSplitView(
                    sidebar: {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(urls, id: \.self) { url in
                                    Button(
                                        action: {
                                            self.selectedURL = url
                                        },
                                        label: {
                                            ThumbnailView(
                                                url: url,
                                                selected: self.selectedURL
                                                    == url
                                            )
                                            .contentShape(Rectangle())
                                        }
                                    )
                                    .buttonStyle(.plain)

                                    Divider()
                                }
                            }
                            .padding()
                        }
                        .navigationSplitViewColumnWidth(144)

                    },
                    detail: {
                        Group {
                            if selectedURL != nil {
                                ChangeMetadataView(url: self.$selectedURL)
                            } else {
                                ContentUnavailableView(
                                    "Select A File First",
                                    systemImage: "document.badge.gearshape"
                                )
                            }
                        }
                    }
                )
            }
        }
        .padding()
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.data, .directory],
            allowsMultipleSelection: true,
            onCompletion: { result in
                switch result {
                case .success(let urls):
                    self.urls = urls
                case .failure(let error):
                    print(error)
                }
            }
        )
    }
}
