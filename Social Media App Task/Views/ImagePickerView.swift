//
//  ImagePickerView.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import PhotosUI

struct ImagePickerView: View {
    @Binding var imageData: Data?
    @State private var selection: PhotosPickerItem?

    var body: some View {
        HStack {
            Image(systemName: "camera.fill")
                .foregroundColor(.accentColor)
            PhotosPicker(selection: $selection, matching: .images) {
                Text("Select Image")
                    .font(.subheadline)
            }
        }
        .onChange(of: selection) { newItem in
            guard let newItem else { return }
            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self) {
                    await MainActor.run { imageData = data }
                }
            }
        }
    }
}
