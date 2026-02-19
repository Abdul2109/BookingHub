
//  FeaturedHallCard.swift

import SwiftUI

struct FeaturedHallCard: View {
    let hall: Hall
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                
                Image(hall.name)
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                    .frame(width: 280, height: 180)
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", hall.rating))
                        .font(.caption)
                        .fontWeight(.semibold)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.white)
                .cornerRadius(8)
                .padding(8)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(hall.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                HStack {
                    Image(systemName: "mappin.circle.fill")
                        .font(.caption)
                    Text(hall.location)
                        .font(.caption)
                }
                .foregroundColor(.gray)
                
                HStack {
                    Image(systemName: "person.3.fill")
                        .font(.caption)
                    Text("\(hall.capacity) people")
                        .font(.caption)
                    
                    Spacer()
                    
                    Text("Rs.\(hall.price)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
            }
            .padding(12)
        }
        .frame(width: 280)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 4)
    }
}
