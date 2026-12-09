import Foundation

protocol UserProfileServiceProtocol {
    func fetchCurrentUser() async throws -> User
    func fetchAuthoredPosts() async throws -> [Post]
    func updateBio(_ newBio: String) async throws -> User
}
