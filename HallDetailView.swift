
//  HallDetailView.swift

import SwiftUI

struct HallDetailView: View {
    let hall: Hall
    @State private var selectedDate = Date()
    @State private var showBookingSheet = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Image(hall.name)
                    .font(.system(size: 100))
                    .foregroundColor(.blue)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .background(Color.gray.opacity(0.1))
                
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(hall.name)
                                .font(.title)
                                .fontWeight(.bold)
                            
                            HStack {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundColor(.gray)
                                Text(hall.location)
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                            Text(String(format: "%.1f", hall.rating))
                                .fontWeight(.semibold)
                        }
                    }
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("About")
                            .font(.headline)
                        
                        Text(hall.reviews)
                            .foregroundColor(.gray)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Features")
                            .font(.headline)
                        
                        HStack(spacing: 20) {
                            AmenityIcon(icon: "wifi", label: "WiFi")
                            AmenityIcon(icon: "parkingsign", label: "Parking")
                            AmenityIcon(icon: "air.conditioner.horizontal", label: "AC")
                        }
                    }
                    
                    Divider()
                    
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Price per day")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text("Rs.\(hall.price)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                        }
                        
                        Spacer()
                        
                        Button(action: { showBookingSheet = true }) {
                            Text("Book Now")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal, 32)
                                .padding(.vertical, 12)
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showBookingSheet) {
            BookingSheetView(hall: hall, selectedDate: $selectedDate)
        }
    }
}
