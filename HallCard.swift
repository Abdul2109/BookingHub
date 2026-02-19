//
//  HallCard.swift
//  Hall_booking1
//
//  Created by Student on 16/12/25.
//

import SwiftUI
struct HallCard: View {
    let hall: Hall
    
    var body: some View {
        HStack(spacing: 16) {
            Image(hall.name)
                .font(.system(size: 50))
                .foregroundColor(.blue)
                .frame(width: 80, height: 80)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(hall.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                HStack {
                    Image(systemName: "mappin.circle.fill")
                        .font(.caption)
                    Text(hall.location)
                        .font(.subheadline)
                }
                .foregroundColor(.gray)
                
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", hall.rating))
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }
                    
                    Spacer()
                    
                    Text("Rs.\(hall.price)/day")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

