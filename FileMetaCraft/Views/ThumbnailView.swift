//
//  ThumbnailView.swift
//  FileMetaCraft
//
//  Created by Itsuki on 2026/04/14.
//

import SwiftUI

struct ThumbnailView: View {
    var url: URL
    var selected: Bool

    var body: some View {
        VStack {
            Image(systemName: url.isDirectory ? "folder" : "document")
                .resizable().scaledToFit()

            Text(url.lastPathComponent)
                .font(.caption)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.all, 8)
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(selected ? .blue.opacity(0.8) : .clear)
        )
    }
}
