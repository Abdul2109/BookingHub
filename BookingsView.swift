
//  BookingsView.swift


import SwiftUI

struct BookingsView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Booking Status", selection: $selectedTab) {
                    Text("Upcoming").tag(0)
                    Text("Past").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()
                
                if selectedTab == 0 {
                    ScrollView {
                        VStack(spacing: 16) {
                            BookingCard(
                                hallName: "Auditorium",
                                date: "Dec 25, 2025",
                                time: "6:00 PM - 11:00 PM",
                                status: "Confirmed",
                                condition: false
                            )
                        }
                        .padding()
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            BookingCard(
                                hallName: "CIIC Hall",
                                date: "Aug 20, 2025",
                                time: "9:00 AM-5:00 PM",
                                status: "Checked Out",
                                condition: true
                            )
                            BookingCard(
                                hallName: "M-Block Hall",
                                date: "Dec 9, 2025",
                                time: "4:00 PM-12:00 AM",
                                status: "Checked Out",
                                condition: true
                            )
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Bookings")
        }
    }
}
