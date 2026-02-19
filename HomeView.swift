
//  HomeView

import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "All"

    
    let categories = [
        CategoryItem(icon: "🎯", name: "All", color: Color.blue),
        CategoryItem(icon: "𖣘", name: "A/C", color: Color.purple),
        CategoryItem(icon: "🚫", name: "NON-A/C", color: Color.green),
    ]
    
    let featuredHalls = [
        Hall(name: "Auditorium", location: "Opp Main Canteen", price: 8500, rating: 4.8,capacity: 1000,features: ["WiFi", "Parking", "A/C"], reviews: "A beautiful and spacious hall perfect for all your events. Features modern amenities, excellent acoustics, and professional service."),
        
        Hall(name: "Seminar Hall", location: "Near ClockTower", price: 7500, rating: 4.6, capacity: 500,  features: ["WiFi", "A/C", "Projector"], reviews: "A dedicated space for focused learning, collaboration, and knowledge sharing, equipped with modern AV tech."),
        
        Hall(name: "Seminar Hall 2", location: "Near ClockTower", price: 4500, rating: 4.5, capacity: 400, features: ["Parking", "Catering","NON-A/C"], reviews: "A vital space designed to foster academic discourse, professional development, and creative collaboration. Equipped with state-of-the-art audio-visual technology, the hall serves as the ideal venue for seminars, workshops, guest lectures, conferences, and cultural events."),
        
        Hall(name: "Drawing Hall", location: "MS-Block", price: 2500, rating: 3.4, capacity: 800, features: ["Projector", "NON-A/C"], reviews: "A It is a versatile space that serves as a canvas for a homeowner's style and is used for entertaining guests, socializing, or simply relaxing."),
        
        Hall(name: "CIIC Hall", location: "Opp MainGround", price: 7500, rating: 4.9, capacity: 800, features: ["Led Screen", "WiFi", "A/C"], reviews: "A a public or community-focused venue for gatherings, learning, and events, ranging from large conferences and concerts (like NYC's Civic Hall) to innovation hubs for tech and civic problem-solving."),
        
        Hall(name: "M-Block Hall", location: "Mens hostel", price: 4200, rating: 4.7, capacity: 350, features: ["Sea View", "WiFi","NON-A/C"], reviews: "A beautiful and spacious hall gives you a nice vibe for celebration.")
    ]
    
    let popularHalls = [
        Hall(name: "CIIC Hall", location: "Opp MainGround", price: 7500, rating: 4.9, capacity: 800, features: ["Led Screen", "WiFi", "A/C"], reviews: "A a public or community-focused venue for gatherings, learning, and events, ranging from large conferences and concerts (like NYC's Civic Hall) to innovation hubs for tech and civic problem-solving."),
        
        Hall(name: "M-Block Hall", location: "Mens hostel", price: 4200, rating: 4.7, capacity: 350, features: ["Sea View", "WiFi","NON-A/C"], reviews: "A beautiful and spacious hall gives you a nice vibe for celebration.")
        
    ]
    
    let acHalls = [
        Hall(name: "Auditorium", location: "Opp Main Canteen", price: 15000, rating: 4.8,capacity: 1000,features: ["WiFi", "Parking", "A/C"], reviews: "A beautiful and spacious hall perfect for all your events. Features modern amenities, excellent acoustics, and professional service."),
        
        Hall(name: "Seminar Hall", location: "Near ClockTower", price: 7500, rating: 4.6, capacity: 500,  features: ["WiFi", "A/C", "Projector"], reviews: "A dedicated space for focused learning, collaboration, and knowledge sharing, equipped with modern AV tech."),
        
        Hall(name: "CIIC Hall", location: "Opp MainGround", price: 7500, rating: 4.9, capacity: 800, features: ["Led Screen", "WiFi", "A/C"], reviews: "A a public or community-focused venue for gatherings, learning, and events, ranging from large conferences and concerts (like NYC's Civic Hall) to innovation hubs for tech and civic problem-solving.")
    ]
    
    let nonAcHalls = [
        Hall(name: "Seminar Hall 2", location: "Near ClockTower", price: 4500, rating: 4.5, capacity: 400, features: ["Parking", "Catering","NON-A/C"], reviews: "A vital space designed to foster academic discourse, professional development, and creative collaboration. Equipped with state-of-the-art audio-visual technology, the hall serves as the ideal venue for seminars, workshops, guest lectures, conferences, and cultural events."),
        
        Hall(name: "Drawing Hall", location: "MS-Block", price: 2500, rating: 3.4, capacity: 800, features: ["Projector", "NON-A/C"], reviews: "A beautiful and spacivice."),
    
        Hall(name: "M-Block Hall", location: "Mens hostel", price: 4200, rating: 4.7, capacity: 350, features: ["Sea View", "WiFi","NON-A/C"], reviews: "A beautiful and spacious hall gives you a nice vibe for celebration.")
        
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // Header Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Hello,👋")
                            .font(.title3)
                            .foregroundColor(.gray)
                        Text("Find Your Perfect Venue")
                            .font(.system(size: 32, weight: .bold))
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    // Search Bar
                    HStack(spacing: 12) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("Search halls, locations...", text: $searchText)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                        
                        Button(action: {}) {
                            Image(systemName: "slider.horizontal.3")
                                .foregroundColor(.white)
                                .frame(width: 50, height: 50)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color.blue, Color.purple]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Promotional Banner
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.8)]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Special Offer")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.white.opacity(0.3))
                                    .cornerRadius(8)
                                
                                Text("Get 25% Off")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                Text("On your first booking")
                                    .font(.subheadline)
                                    .opacity(0.9)
                                
                                .padding(.top, 4)
                            }
                            .foregroundColor(.white)
                            
                            Spacer()
                            
                            Image(systemName: "gift.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.3))
                        }
                        .padding(24)
                    }
                    .frame(height: 180)
                    .padding(.horizontal)
                    
                    // Categories Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Categories")
                                .font(.title3)
                                .fontWeight(.bold)
                            Spacer()
                            Button(action: {}) {
                                Text("See All")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(categories, id: \.name) { category in
                                    CategoryCardEnhanced(
                                        category: category,
                                        isSelected: selectedCategory == category.name
                                    )
                                    .onTapGesture {
                                        selectedCategory = category.name
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Featured Halls Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Featured Halls")
                                .font(.title3)
                                .fontWeight(.bold)
                            Spacer()
                            Button(action: {}) {
                                Text("See All")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal)
                        if selectedCategory == "All"{
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(featuredHalls) { hall in
                                        NavigationLink(destination: HallDetailView(hall: hall)) {
                                            FeaturedHallCard(hall: hall)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        else if selectedCategory == "A/C" {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(acHalls) { hall in
                                        NavigationLink(destination: HallDetailView(hall: hall)) {
                                            FeaturedHallCard(hall: hall)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        else if selectedCategory == "NON-A/C"{
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(nonAcHalls) { hall in
                                        NavigationLink(destination: HallDetailView(hall: hall)) {
                                            FeaturedHallCard(hall: hall)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    
                    // Popular Halls Section
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Popular This Week")
                                .font(.title3)
                                .fontWeight(.bold)
                            Spacer()
                        }
                        .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            ForEach(popularHalls) { hall in
                                NavigationLink(destination: HallDetailView(hall: hall)) {
                                    PopularHallRow(hall: hall)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Stats Section
                    HStack(spacing: 16) {
                        StatCard(icon: "person.3.fill", value: "5K+", label: "Happy Clients")
                        StatCard(icon: "star.fill", value: "4.8", label: "Average Rating")
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
                .padding(.vertical)
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell.fill")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
    }
}
