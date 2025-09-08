//
//  ContentView.swift
//  Firebase_GmailLogin
//
//  Created by So Chetra on 8/9/25.
//

import SwiftUI
import FirebaseAuth

struct ContentView: View {
    @StateObject private var googleLogin = AuthenticationView()
    var body: some View {
        VStack(spacing: 20) {
            if let user = googleLogin.user {
                VStack {
                    Text("Hello, \(user.displayName ?? "User")")
                        .font(.title)
                    
                    if let email = user.email {
                        Text(email)
                            .foregroundColor(.gray)
                    }
                    
                    Button("Sign Out") {
                        googleLogin.logout()
                    }
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            } else {
                Button(action: {
                    googleLogin.signInGoogle()
                }) {
                    HStack {
                        Image(systemName: "envelope.fill")
                        Text("Sign in with Google")
                            .bold()
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
