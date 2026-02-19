//content view

import SwiftUI
import FirebaseAuth


struct ContentView: View {
    @State private var showSplash = true
    @State private var isLoggedIn = Auth.auth().currentUser != nil
    
    var body: some View {
        ZStack {
            if showSplash {
                SplashView()
            } else {
                if isLoggedIn { MainTabView() }
                else {
                    LoginView(isLoggedIn: $isLoggedIn)
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    showSplash = false
                }
            }
            Auth.auth().addStateDidChangeListener { _, user in
                isLoggedIn = user != nil
            }
        }
    }
    
    struct SplashView: View {
        var body: some View {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.purple.opacity(1.4)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                VStack {
                    Image("icon") // Replace with your logo
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .foregroundColor(.white)
                        .clipShape(Circle())
                    
                    
                    Text("Booking Hub")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.top, 20)
                }
            }
        }
    }
}
#Preview {
    ContentView()
}

