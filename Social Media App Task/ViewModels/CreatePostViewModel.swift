//
//  CreatePostViewModel.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import CoreData
import Combine

final class CreatePostViewModel: ObservableObject {
    @Published var imageData: Data?
    @Published var text: String = ""
    @Published var location: String = ""
    @Published var showAlert: Bool = false

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func savePost() -> Bool {
        guard let data = imageData,
              !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            showAlert = true
            return false
        }

        let post = Post(context: context)
        post.id = UUID()
        post.imageData = data
        post.text = text
        post.location = location
        post.createdAt = Date()
        post.isLiked = false

        do {
            try context.save()
            return true
        } catch {
            print("Save Error:", error)
            return false
        }
    }
}
