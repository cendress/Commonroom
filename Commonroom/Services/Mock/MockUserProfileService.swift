import Foundation

final class MockUserProfileService: UserProfileServiceProtocol {
    private let store: MockDataStore

    init(store: MockDataStore) {
        self.store = store
    }

    func fetchCurrentUser() async throws -> User {
        try await Task.sleep(for: .milliseconds(120))
        return store.currentUser
    }

    func fetchAuthoredPosts() async throws -> [Post] {
        try await Task.sleep(for: .milliseconds(150))
        return store.posts.filter { $0.author.id == store.currentUser.id }
    }

    func updateBio(_ newBio: String) async throws -> User {
        try await Task.sleep(for: .milliseconds(150))
        store.currentUser.bio = newBio.trimmingCharacters(in: .whitespacesAndNewlines)
        return store.currentUser
    }
}
