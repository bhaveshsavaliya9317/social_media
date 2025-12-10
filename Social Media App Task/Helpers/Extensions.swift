//
//  Extensions.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import Combine
import Foundation
import SwiftUI

struct ImageSection: View {
    @Binding var imageData: Data?

    var body: some View {
        if let data = imageData, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal, 16)
        } else {
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.secondarySystemFill))
                .frame(height: 200)
                .overlay(Image(systemName: "camera.fill")
                    .font(.title2)
                    .foregroundColor(.secondary))
                .padding(.horizontal, 16)
        }
    }
}

struct DescriptionSection: View {
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Description").font(.headline)
            TextEditor(text: $text)
                .frame(height: 80)
                .padding(8)
                .background(Color(.secondarySystemFill))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(.horizontal, 16)
    }
}

struct LocationSection: View {
    @Binding var location: String
    @ObservedObject var locationManager: LocationManager

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Location").font(.headline)
            TextField("Enter location manually", text: $location)
                .textFieldStyle(.roundedBorder)
            Button {
                locationManager.requestLocation()
            } label: {
                Label("Use Current Location", systemImage: "mappin.and.ellipse")
                    .frame(maxWidth: .infinity, minHeight: 40)
            }
            .buttonStyle(.bordered)
        }
        .padding(.horizontal, 16)
    }
}

struct PostButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("Post")
                .font(.headline)
                .frame(maxWidth: .infinity, minHeight: 44)
        }
        .buttonStyle(.borderedProminent)
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}
