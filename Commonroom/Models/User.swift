import Foundation

struct User: Identifiable, Hashable, Sendable {
    let id: UUID
    var displayName: String
    var handle: String
    var bio: String
    var location: String
    var avatarSymbol: String
    var avatarColorHex: String
    var joinedDate: Date
    var postCount: Int
    var followerCount: Int
    var followingCount: Int

    var summary: UserSummary {
        UserSummary(
            id: id,
            displayName: displayName,
            handle: handle,
            avatarSymbol: avatarSymbol,
            avatarColorHex: avatarColorHex,
            roleBadge: nil
        )
    }
}

struct UserSummary: Identifiable, Hashable, Sendable {
    let id: UUID
    let displayName: String
    let handle: String
    let avatarSymbol: String
    let avatarColorHex: String
    let roleBadge: String?
}
