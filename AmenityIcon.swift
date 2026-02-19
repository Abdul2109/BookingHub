//
//  AmenityIcon.swift
//  Hall_booking1
//
//  Created by Student on 16/12/25.
//

import SwiftUI
struct AmenityIcon: View {
    let icon: String
    let label: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 50, height: 50)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
            
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

