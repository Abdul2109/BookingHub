
//  PopularHallRow.swift

import SwiftUI

struct PopularHallRow: View {
    let hall: Hall
    
    var body: some View {
        HStack(spacing: 16) {
            Image(hall.name)
                .font(.system(size: 40))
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
                        .font(.caption)
                }
                .foregroundColor(.gray)
                
                HStack(spacing: 12) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", hall.rating))
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: "person.3.fill")
                            .font(.caption2)
                        Text("\(hall.capacity)")
                            .font(.caption)
                        Spacer()
                    }
                   
                    .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("Rs.\(hall.price)")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                
                Text("per day")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
