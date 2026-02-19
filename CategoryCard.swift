//
//  CategoryCard.swift
//  Hall_booking1
//
//  Created by Student on 16/12/25.
//

import SwiftUI
struct Hall: Identifiable {
    let id = UUID()
    let name: String
    let location: String
    let price: Int
    let rating: Double
    var capacity: Int = 100
    var features: [String] = []
    let reviews: String
}

struct CategoryCard: View {
    let title: String
    
    var body: some View {
        VStack {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.blue.opacity(0.1))
                .foregroundColor(.blue)
                .cornerRadius(20)
        }
    }
}

