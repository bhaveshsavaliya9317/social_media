//
//  PostRowView.swift
//  Social Media App Task
//
//  Created by Bhavesh Savaliya on 10/12/25.
//

import SwiftUI
import Combine
import CoreData

struct PostRowView: View {
    @ObservedObject var post: Post  // <-- important
    let onComment: () -> Void
    let onShare: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let data = post.imageData, let img = UIImage(data: data) {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 260)
                    .clipped()
                    .cornerRadius(12)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(post.text ?? "")
                    .font(.body)
                HStack(spacing: 8) {
                    Image(systemName: "mappin.and.ellipse")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(post.location ?? "")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("\(postCommentCount(post)) comments")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }

            Divider()

            HStack(spacing: 32) {
                Button {
                    post.isLiked.toggle()  // <-- this will now trigger UI refresh
                    try? post.managedObjectContext?.save()
                } label: {
                    Image(systemName: post.isLiked ? "heart.fill" : "heart")
                        .font(.title3)
                        .foregroundColor(post.isLiked ? .red : .primary)
                }
                .buttonStyle(.plain)

                Button { onComment() } label: {
                    Image(systemName: "bubble.right")
                        .font(.title3)
                }.buttonStyle(.plain)

                Button { onShare() } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.title3)
                }.buttonStyle(.plain)

                Spacer()
            }
            .padding(.vertical, 6)
        }
        .padding()
        .background(Color(UIColor.systemBackground))
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }

    private func postCommentCount(_ post: Post) -> Int {
        (post.comments as? Set<Comment>)?.count ?? 0
    }
}
