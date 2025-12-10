//
//  FeedViewModel.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import CoreData
import Combine

final class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchPosts()
    }

    func fetchPosts() {
        let request: NSFetchRequest<Post> = Post.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Post.createdAt, ascending: false)]

        do {
            posts = try context.fetch(request)
        } catch {
            print("Fetch Posts Error:", error)
        }
    }

    func toggleLike(for post: Post) {
        post.isLiked.toggle()
        saveContext()
        fetchPosts()
    }

    func addComment(_ text: String, to post: Post) {
        let comment = Comment(context: context)
        comment.id = UUID()
        comment.text = text
        comment.createdAt = Date()
        comment.post = post
        saveContext()
        fetchPosts()
    }

    func buildShareItems(from post: Post) -> [Any] {
        var items: [Any] = []

        if let data = post.imageData, let image = UIImage(data: data) {
            items.append(image)
        }

        let textParts = [post.text, post.location]
            .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        let combinedText = textParts.joined(separator: "\n")
        if !combinedText.isEmpty { items.append(combinedText) }
        if items.isEmpty { items.append("Nothing to share.") }

        return items
    }

    private func saveContext() {
        context.perform {
            do { try self.context.save() }
            catch { print("CoreData Save Error:", error) }
        }
    }
}
