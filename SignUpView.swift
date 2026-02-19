//
////  SignUpView.swift
//
//import SwiftUI
//import FirebaseAuth
//
//struct SignUpView: View {
//    @Binding var isLoggedIn: Bool
//    @Environment(\.dismiss) var dismiss
//    @State private var fullName = ""
//    @State private var email = ""
//    @State private var phoneNumber = ""
//    @State private var password = ""
//    @State private var confirmPassword = ""
//    @State private var showPassword = false
//    @State private var showConfirmPassword = false
//    @State private var showAlert = false
//    @State private var alertMessage = ""
//    
//    
//    var body: some View {
//        
//        
//        ScrollView {
//            VStack(spacing: 24) {
//                VStack(spacing: 8) {
//                    Image(systemName: "person.circle.fill")
//                        .font(.system(size: 80))
//                        .foregroundColor(.blue)
//                    
//                    Text("Create Account")
//                        .font(.title)
//                        .fontWeight(.bold)
//                    
//                    Text("Join us to book amazing venues")
//                        .font(.subheadline)
//                        .foregroundColor(.gray)
//                }
//                .padding(.top, 20)
//                
//                VStack(spacing: 16) {
//                    CustomTextField(icon: "person.fill", placeholder: "Full Name", text: $fullName)
//                    CustomTextField(icon: "envelope.fill", placeholder: "Email", text: $email)
//                    CustomTextField(icon: "phone.fill", placeholder: "Phone Number", text: $phoneNumber)
//                    CustomTextField(icon: "lock.fill", placeholder: "Password", text: $password, isSecure: true)
//                    CustomTextField(icon: "lock.fill", placeholder: "Confirm Password", text: $confirmPassword, isSecure: true)
//                }
//                .padding(.horizontal)
//                
//                Button(action: {
//                    handleSignUp()
//                }) {
//                    VStack{
//                        Text("Sign Up")
//                            .font(.headline)
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(
//                                LinearGradient(
//                                    gradient: Gradient(colors: [Color.blue, Color.purple]),
//                                    startPoint: .leading,
//                                    endPoint: .trailing
//                                )
//                            )
//                            .cornerRadius(10)
//                        if showAlert {
//                            Text(alertMessage)
//                                .font(.subheadline)
//                                .foregroundColor(.red)
//                        }
//                    }
//                }
//                .padding(.horizontal)
//                
//                Button(action: { dismiss() }) {
//                    HStack(spacing: 4) {
//                        Text("Already have an account?")
//                            .foregroundColor(.gray)
//                        Text("Log In")
//                            .fontWeight(.semibold)
//                            .foregroundColor(.blue)
//                    }
//                    .font(.subheadline)
//                }
//            }
//            .padding(.bottom, 30)
//        }
//        .navigationBarTitleDisplayMode(.inline)
//    }
//    
//    private func handleSignUp() {
//        showAlert = false
//
//        if fullName.isEmpty || email.isEmpty || phoneNumber.isEmpty || password.isEmpty || confirmPassword.isEmpty {
//            alertMessage = "Please fill in all fields"
//            showAlert = true
//            return
//        }
//
//        if password != confirmPassword {
//            alertMessage = "Passwords do not match"
//            showAlert = true
//            return
//        }
//
//        if password.count < 8 {
//            alertMessage = "Password must be at least 8 characters"
//            showAlert = true
//            return
//        }
//
//        Auth.auth().createUser(withEmail: email, password: password) { result, error in
//            if let error = error {
//                // ✅ Print full error for inspection
//                print("Signup error:", error)
//                
//                alertMessage = error.localizedDescription
//                showAlert = true
//                return
//            }
//
//            // Update display name
//            if let user = Auth.auth().currentUser {
//                let changeRequest = user.createProfileChangeRequest()
//                changeRequest.displayName = fullName
//                changeRequest.commitChanges { error in
//                    if let error = error {
//                        print("Failed to set display name:", error)
//                    }
//                }
//            }
//
//            // ✅ Success
//            isLoggedIn = true
//        }
//
//    }
//}




//  SignUpView.swift

import SwiftUI

struct SignUpView: View {
    @Binding var isLoggedIn: Bool
    @Environment(\.dismiss) var dismiss
    @State private var fullName = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false
    @State private var showConfirmPassword = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @Binding var contacts: [[String:String]]
    
    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("Create Account")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Join us to book amazing venues")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                VStack(spacing: 16) {
                    CustomTextField(icon: "person.fill", placeholder: "Full Name", text: $fullName)
                    CustomTextField(icon: "envelope.fill", placeholder: "Email", text: $email)
                    CustomTextField(icon: "phone.fill", placeholder: "Phone Number", text: $phoneNumber)
                    CustomTextField(icon: "lock.fill", placeholder: "Password", text: $password, isSecure: true)
                    CustomTextField(icon: "lock.fill", placeholder: "Confirm Password", text: $confirmPassword, isSecure: true)
                }
                .padding(.horizontal)
                
                Button(action: {
                    handleSignUp()
                }) {
                    VStack{
                        Text("Sign Up")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.blue, Color.purple]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(10)
                        if showAlert {
                            Text(alertMessage)
                                .font(.subheadline)
                                .foregroundColor(.red)
                        }
                    }
                }
                .padding(.horizontal)
                
                Button(action: { dismiss() }) {
                    HStack(spacing: 4) {
                        Text("Already have an account?")
                            .foregroundColor(.gray)
                        Text("Log In")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                    .font(.subheadline)
                }
            }
            .padding(.bottom, 30)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    

    private func handleSignUp() {
            showAlert = false
            
            // Validate all fields are filled
            if fullName.isEmpty || email.isEmpty || phoneNumber.isEmpty || password.isEmpty || confirmPassword.isEmpty {
                alertMessage = "Please fill in all fields"
                showAlert = true
                return
            }
            if contacts.contains(where: { $0["email"] == email }) {
                alertMessage = "Email already registered"
                showAlert = true
                return
            }
            
            if password != confirmPassword {
                alertMessage = "Passwords do not match"
                showAlert = true
                return
            }
            if password.count < 8 {
                alertMessage = "Password must be at least 8 characters"
                showAlert = true
                return
            }
            let newContact: [String: String] = [
                "fullName": fullName,
                "email": email,
                "phoneNumber": phoneNumber,
                "password": password
            ]
            
            contacts.append(newContact)
            isLoggedIn = true
        }
        
      
}

    
