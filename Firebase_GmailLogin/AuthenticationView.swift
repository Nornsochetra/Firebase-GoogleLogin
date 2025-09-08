import SwiftUI
import FirebaseAuth
import FirebaseCore
import GoogleSignIn

class AuthenticationView: ObservableObject {
    @Published var user: User? = nil

    func signInGoogle() {
        guard let clientID = FirebaseApp.app()?.options.clientID else {
            print("Could not find client ID in GoogleService-Info.plist")
            return
        }

        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientID)

        guard let rootViewController = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow })
            .first?.rootViewController else {
            print("No rootViewController")
            return
        }

        GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { result, error in
            if let error = error {
                print("Google Sign-In error: \(error.localizedDescription)")
                return
            }

            guard let user = result?.user,
                  let idToken = user.idToken?.tokenString else {
                print("Failed to get ID token")
                return
            }

            let accessToken = user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: accessToken)

            Auth.auth().signIn(with: credential) { authResult, error in
                if let error = error {
                    print("Firebase Sign-In error: \(error.localizedDescription)")
                    return
                }
                if let firebaseUser = authResult?.user {
                    print("Signed in as \(firebaseUser.email ?? "unknown")")
                    DispatchQueue.main.async {
                        self.user = firebaseUser
                    }
                }
            }
        }
    }
    
    func logout(){
        GIDSignIn.sharedInstance.signOut()
        user = nil
    }
}

