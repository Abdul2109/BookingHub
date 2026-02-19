
//  CategoryCardEnhanced.swift

import SwiftUI

struct CategoryItem {
    let icon: String
    let name: String
    let color: Color
}

struct CategoryCardEnhanced: View {
    let category: CategoryItem
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            Text(category.icon)
                .font(.system(size: 32))
                .frame(width: 70, height: 70)
                .background(isSelected ? category.color : Color.gray.opacity(0.1))
                .cornerRadius(16)
            
            Text(category.name)
                .font(.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(isSelected ? category.color : .primary)
        }
    }
}
