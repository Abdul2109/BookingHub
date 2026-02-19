import Foundation
import FirebaseAuth

class AuthManager: ObservableObject {
    @Published var isLoggedIn = false
    @Published var currentUser: User?
    @Published var userEmail: String = ""
    
    init() {
        checkAuthStatus()
    }
    
    func checkAuthStatus() {
        if let user = Auth.auth().currentUser {
            self.isLoggedIn = true
            self.currentUser = user
            self.userEmail = user.email ?? ""
        }
    }
    
    // Sign Up
    func signUp(email: String, password: String, fullName: String, phoneNumber: String, completion: @escaping (Result<String, Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            if let user = result?.user {
                // Update user profile with display name
                let changeRequest = user.createProfileChangeRequest()
                changeRequest.displayName = fullName
                changeRequest.commitChanges { error in
                    if let error = error {
                        print("Error updating profile: \(error.localizedDescription)")
                    }
                }
                
                self?.isLoggedIn = true
                self?.currentUser = user
                self?.userEmail = user.email ?? ""
                completion(.success("Account created successfully"))
            }
        }
    }
    
    // Sign In
    func signIn(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            if let user = result?.user {
                self?.isLoggedIn = true
                self?.currentUser = user
                self?.userEmail = user.email ?? ""
                completion(.success("Signed in successfully"))
            }
        }
    }
    
    // Sign Out
    func signOut() {
        do {
            try Auth.auth().signOut()
            self.isLoggedIn = false
            self.currentUser = nil
            self.userEmail = ""
        } catch {
            print("Error signing out: \(error.localizedDescription)")
        }
    }
    
    // Reset Password
    func resetPassword(email: String, completion: @escaping (Result<String, Error>) -> Void) {
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error = error {
                completion(.failure(error))
                return
            }
            completion(.success("Password reset email sent"))
        }
    }
}
