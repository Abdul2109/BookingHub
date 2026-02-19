
//  BookingCard.swift


import SwiftUI
struct BookingCard: View {
    let hallName: String
    let date: String
    let time: String
    let status: String
    let condition: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(hallName)
                    .font(.headline)
                Spacer()
                Text(status)
                    .font(.caption)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(condition ? Color.red.opacity(0.2) : Color.green.opacity(0.2))
                    .foregroundColor(condition ? .red : .green)
                    .cornerRadius(12)
            }
            
            HStack {
                Label(date, systemImage: "calendar")
                Spacer()
                Label(time, systemImage: "clock")
            }
            .font(.subheadline)
            .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

