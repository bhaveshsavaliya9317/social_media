//
//  CreatePostView.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import Combine
import CoreData

struct CreatePostView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var locationManager = LocationManager()
    @StateObject private var viewModel: CreatePostViewModel

    init(context: NSManagedObjectContext) {
        _viewModel = StateObject(wrappedValue: CreatePostViewModel(context: context))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ImageSection(imageData: $viewModel.imageData)
                ImagePickerView(imageData: $viewModel.imageData)
                    .padding(.horizontal, 16)
                DescriptionSection(text: $viewModel.text)
                LocationSection(location: $viewModel.location, locationManager: locationManager)
                PostButton {
                    if viewModel.savePost() { dismiss() }
                }
            }
            .padding(.top, 12)
        }
        .navigationTitle("New Post")
        .onAppear { locationManager.requestLocation() }
        .onReceive(locationManager.$locationString) { value in
            if !value.isEmpty { viewModel.location = value }
        }
        .alert("Missing Data", isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please select image, add description and location.")
        }
    }
}
