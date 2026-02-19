//
////  loginview.
//
//import SwiftUI
//import FirebaseAuth
//
//struct LoginView: View {
//    @Binding var isLoggedIn: Bool
//    @State private var email = ""
//    @State private var password = ""
//    @State private var showPassword = false
//    @State private var rememberMe = false
//    @State private var showSignUp = false
//    @State private var showAlert = false
//    @State private var alertMessage = ""
//    
//    
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                LinearGradient(
//                    gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.purple.opacity(1.4)]),
//                    startPoint: .topLeading,
//                    endPoint: .bottomTrailing
//                )
//                .ignoresSafeArea()
//                
//                VStack(spacing: 0) {
//                    Spacer()
//                    
//                    VStack(spacing: 12) {
//                        Image(systemName: "building.2.fill")
//                            .font(.system(size: 70))
//                            .foregroundColor(.white)
//                        
//                        Text("CRESCENT")
//                            .font(.system(size: 30, weight: .bold))
//                            .foregroundColor(.white)
//                        
//                        Text("HALL BOOKING")
//                            .font(.system(size: 32, weight: .bold))
//                            .foregroundColor(.white)
//                        
//                        Text("Book your perfect venue")
//                            .font(.subheadline)
//                            .foregroundColor(.white.opacity(0.9))
//                    }
//                    .padding(.bottom, 50)
//                    
//                    VStack(spacing: 20) {
//                        VStack(spacing: 16) {
//                            VStack(alignment: .leading, spacing: 8) {
//                                Text("Email")
//                                    .font(.subheadline)
//                                    .foregroundColor(.gray)
//                                
//                                HStack {
//                                    Image(systemName: "envelope.fill")
//                                        .foregroundColor(.gray)
//                                    TextField("Enter your email", text: $email)
//                                        .textInputAutocapitalization(.never)
//                                        .keyboardType(.emailAddress)
//                                }
//                                .padding()
//                                .background(Color.gray.opacity(0.1))
//                                .cornerRadius(10)
//                            }
//                            
//                            VStack(alignment: .leading, spacing: 8) {
//                                Text("Password")
//                                    .font(.subheadline)
//                                    .foregroundColor(.gray)
//                                
//                                HStack {
//                                    Image(systemName: "lock.fill")
//                                        .foregroundColor(.gray)
//                                    
//                                    if showPassword {
//                                        TextField("Enter your password", text: $password)
//                                    } else {
//                                        SecureField("Enter your password", text: $password)
//                                    }
//                                    
//                                    Button(action: { showPassword.toggle() }) {
//                                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
//                                            .foregroundColor(.gray)
//                                    }
//                                }
//                                .padding()
//                                .background(Color.gray.opacity(0.1))
//                                .cornerRadius(10)
//                            }
//                        }
//                        
//                        HStack {
//                            Button(action: { rememberMe.toggle() }) {
//                                HStack(spacing: 8) {
//                                    Image(systemName: rememberMe ? "checkmark.square.fill" : "square")
//                                        .foregroundColor(rememberMe ? .blue : .gray)
//                                    Text("Remember me")
//                                        .font(.subheadline)
//                                        .foregroundColor(.primary)
//                                }
//                            }
//                            
//                            Spacer()
//                            
//                            Button("Forgot Password?") {
//                                Auth.auth().sendPasswordReset(withEmail: email) { error in
//                                        if let error = error {
//                                            alertMessage = error.localizedDescription
//                                            showAlert = true
//                                        } else {
//                                            alertMessage = "Password reset email sent"
//                                            showAlert = true
//                                        }
//                                    }
//                            }
//                            .font(.subheadline)
//                            .foregroundColor(.blue)
//                        }
//                        .padding(.vertical, 4)
//                        
//                        Button(action: {
//                            validateLogin()
//                        })
//                        {
//                        VStack{
//                            Text("Log In")
//                                .font(.headline)
//                                .foregroundColor(.white)
//                                .frame(maxWidth: .infinity)
//                                .padding()
//                                .background(
//                                    LinearGradient(
//                                        gradient: Gradient(colors: [Color.blue, Color.purple]),
//                                        startPoint: .leading,
//                                        endPoint: .trailing
//                                    )
//                                )
//                                .cornerRadius(10)
//                            
//                                if showAlert {
//                                    Text(alertMessage)
//                                        .font(.subheadline)
//                                        .foregroundColor(.red)
//                                }
//                            }
//                        }
//                        .padding(.top, 8)
//                        
//                        HStack(spacing: 4) {
//                            Text("Don't have an account?")
//                                .font(.subheadline)
//                                .foregroundColor(.gray)
//                            Button("Sign Up") {
//                                showSignUp = true
//                            }
//                            .font(.subheadline)
//                            .fontWeight(.semibold)
//                            .foregroundColor(.blue)
//                        }
//                        .padding(.top, 8)
//                    }
//                    .padding(28)
//                    .background(Color(.systemBackground))
//                    .cornerRadius(30)
//                    .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
//                    .padding(.horizontal, 24)
//                    
//                    Spacer()
//                }
//            }
//            .navigationDestination(isPresented: $showSignUp) {
//                SignUpView(isLoggedIn: $isLoggedIn)
//            }
//        }
//    }
// 
//    func validateLogin() {
//        func validateLogin() {
//            showAlert = false
//            
//            if email.isEmpty || password.isEmpty {
//                alertMessage = "Please enter both email and password"
//                showAlert = true
//                return
//            }
//            
//            Auth.auth().signIn(withEmail: email, password: password) { result, error in
//                if let error = error {
//                    // ✅ Print the full error for debugging
//                    print("Login error:", error)
//                    
//                    // Show user-friendly message
//                    alertMessage = error.localizedDescription
//                    showAlert = true
//                    return
//                }
//                
//                // ✅ Login successful
//                isLoggedIn = true
//            }
//        }
//    }
//}

//  loginview.

import SwiftUI

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var rememberMe = false
    @State private var showSignUp = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    @State private var contacts: [[String: String]] = [
        [
            "fullName": "razaq",
            "email": "asas",
            "phoneNumber": "+91 7010128657" ,
            "password": "asas",
            "confirmPassword": "asdfgf123",
        ],
        [
            "fullName": "razaq",
            "email": "razaq@gmail.com",
            "phoneNumber": "+91 7010128657" ,
            "password": "asdfgf123",
            "confirmPassword": "asdfgf123",
        ],
        [
            "fullName": "mufees",
            "email": "mufees@yahoo.com",
            "phoneNumber": "+91 7010618512",
            "password": "abcdef123",
            "confirmPassword": "abcdef123",
            
        ],
        [
            "fullName": "Mohamed",
            "email": "mohamed@gmail.com",
            "phoneNumber": "+91 6379731745",
            "password": "qwert123",
            "confirmPassword": "qwert123"
        ]
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.purple.opacity(1.4)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Spacer()
                    
                    VStack(spacing: 12) {
                        Image(systemName: "building.2.fill")
                            .font(.system(size: 70))
                            .foregroundColor(.white)
                        
                        Text("CRESCENT")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("HALL BOOKING")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Book your perfect venue")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding(.bottom, 50)
                    
                    VStack(spacing: 20) {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Email")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                HStack {
                                    Image(systemName: "envelope.fill")
                                        .foregroundColor(.gray)
                                    TextField("Enter your email", text: $email)
                                        .textInputAutocapitalization(.never)
                                        .keyboardType(.emailAddress)
                                }
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(10)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                HStack {
                                    Image(systemName: "lock.fill")
                                        .foregroundColor(.gray)
                                    
                                    if showPassword {
                                        TextField("Enter your password", text: $password)
                                    } else {
                                        SecureField("Enter your password", text: $password)
                                    }
                                    
                                    Button(action: { showPassword.toggle() }) {
                                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                            .foregroundColor(.gray)
                                    }
                                }
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(10)
                            }
                        }
                        
                        HStack {
                            Button(action: { rememberMe.toggle() }) {
                                HStack(spacing: 8) {
                                    Image(systemName: rememberMe ? "checkmark.square.fill" : "square")
                                        .foregroundColor(rememberMe ? .blue : .gray)
                                    Text("Remember me")
                                        .font(.subheadline)
                                        .foregroundColor(.primary)
                                }
                            }
                            
                            Spacer()
                            
                            Button("Forgot Password?") {
                   
                            }
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        }
                        .padding(.vertical, 4)
                        
                        Button(action: {
                            validateLogin()
                        })
                        {
                        VStack{
                            Text("Log In")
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
                        .padding(.top, 8)
                        
                        HStack(spacing: 4) {
                            Text("Don't have an account?")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Button("Sign Up") {
                                showSignUp = true
                            }
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                        }
                        .padding(.top, 8)
                    }
                    .padding(28)
                    .background(Color(.systemBackground))
                    .cornerRadius(30)
                    .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
                    .padding(.horizontal, 24)
                    
                    Spacer()
                }
            }
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView(isLoggedIn: $isLoggedIn,contacts: $contacts)
            }
        }
    }
 
func validateLogin(){
    showAlert = false
            
            if email.isEmpty || password.isEmpty {
                alertMessage = "Please enter both email and password"
                showAlert = true
                return
            }
            let isValid = contacts.contains { contact in
                contact["email"] == email && contact["password"] == password
            }
            
            if isValid {
                isLoggedIn = true
            } else {
               alertMessage = "Invalid email or password"
                showAlert = true
            }
    }
}
