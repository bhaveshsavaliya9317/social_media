//
//  FeedView.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import CoreData

struct FeedView: View {
    @Environment(\.managedObjectContext) private var context
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Post.createdAt, ascending: false)],
        animation: .default
    ) private var posts: FetchedResults<Post>
    
    @State private var selectedPostForComment: Post?
    @State private var postToShare: Post?

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(posts) { post in
                        PostRowView(post: post,
//                                    onLike: { toggleLike(for: post) },
                                    onComment: { selectedPostForComment = post },
                                    onShare: { postToShare = post })
                            .padding(.horizontal)
                    }
                }
                .padding(.top)
            }
            .background(Color(UIColor.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Feed")
            .toolbar {
                NavigationLink {
                    CreatePostView(context: context)
                } label: { Image(systemName: "plus") }
            }
            .sheet(item: $selectedPostForComment) { post in
                CommentSheetView(post: post) { text in addComment(text, to: post) }
            }
            .sheet(item: $postToShare) { post in
                ShareSheetView(items: buildShareItems(from: post))
            }
        }
    }

    // MARK: - Actions
    private func toggleLike(for post: Post) {
        post.isLiked.toggle()
        saveContext()
    }

    private func addComment(_ text: String, to post: Post) {
        let comment = Comment(context: context)
        comment.id = UUID()
        comment.text = text
        comment.createdAt = Date()
        comment.post = post
        saveContext()
    }

    private func buildShareItems(from post: Post) -> [Any] {
        var items: [Any] = []
        if let data = post.imageData, let image = UIImage(data: data) { items.append(image) }

        let textParts = [post.text, post.location]
            .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        let combinedText = textParts.joined(separator: "\n")
        if !combinedText.isEmpty { items.append(combinedText) }
        if items.isEmpty { items.append("Nothing to share.") }

        return items
    }

    private func saveContext() {
        do { try context.save() }
        catch { print("CoreData Save Error:", error) }
    }
}

#Preview {
    FeedView()
}
