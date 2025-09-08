//
//  AppDelegate.swift
//  Firebase_GmailLogin
//
//  Created by So Chetra on 8/9/25.
//
import Firebase
import GoogleSignIn

class AppDelegate: NSObject, UIApplicationDelegate{
    func application(_ application: UIApplication, didFinishLaunchingWithOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool{
        FirebaseApp.configure()
        return true
    }
    
    @available(iOS 9.0, *)
    
    func application(_ application: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool{
        return GIDSignIn.sharedInstance.handle(url)
    }
    
}
