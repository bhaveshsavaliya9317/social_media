//
//  CommentSheetView.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import CoreData

struct CommentSheetView: View {
    let post: Post
    let onAddComment: (String) -> Void
    @State private var commentText = ""
    @FetchRequest private var comments: FetchedResults<Comment>

    init(post: Post, onAddComment: @escaping (String) -> Void) {
        self.post = post
        self.onAddComment = onAddComment
        let request: NSFetchRequest<Comment> = Comment.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Comment.createdAt, ascending: true)]
        request.predicate = NSPredicate(format: "post == %@", post)
        _comments = FetchRequest(fetchRequest: request, animation: .default)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                List {
                    ForEach(comments, id: \.objectID) { comment in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(comment.text ?? "")
                            Text(comment.createdAt ?? Date(), style: .time)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }
                .listStyle(.plain)

                Divider()

                HStack {
                    TextField("Add a comment...", text: $commentText)
                        .textFieldStyle(.roundedBorder)
                    Button {
                        let trimmed = commentText.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty else { return }
                        onAddComment(trimmed)
                        commentText = ""
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    } label: {
                        Image(systemName: "paperplane.fill")
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .navigationTitle("Comments")
        }
    }
}
