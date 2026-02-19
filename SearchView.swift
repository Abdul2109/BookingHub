
//  SearchView.swift

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    
    let categories = ["All", "A/C","NON-A/C"]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search halls...", text: $searchText)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                .padding()
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(categories, id: \.self) { category in
                            Button(action: { selectedCategory = category }) {
                                Text(category)
                                    .font(.subheadline)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedCategory == category ? Color.blue : Color.gray.opacity(0.1))
                                    .foregroundColor(selectedCategory == category ? .white : .primary)
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom)
                if selectedCategory == "All"{
                    ScrollView {
                        VStack(spacing: 16) {
                            ScrollView {
                                VStack(spacing: 16) {
                                    BookingCard2(
                                        hallName: "Auditorium",
                                        date: "Sat/Sun",
                                        time: "12Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "Seminar Hall",
                                        date: "Mon-Sun",
                                        time: "8Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "Seminar Hall 2",
                                        date: "Mon-Fri",
                                        time: "8Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "Drawing Hall",
                                        date: "Sat/Sun",
                                        time: "12Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "CIIC Hall",
                                        date: "Mon-Wed",
                                        time: "16Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "M-Block Hall",
                                        date: "Fri-Mon",
                                        time: "10Hrs",
                                        status: "Available"
                                    )
                                }
                            }
                        }
                    }
                }
                else if selectedCategory == "A/C"{
                    ScrollView {
                        VStack(spacing: 16) {
                            ScrollView {
                                VStack(spacing: 16) {
                                    BookingCard2(
                                        hallName: "Auditorium",
                                        date: "Sat/Sun",
                                        time: "12Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "Seminar Hall",
                                        date: "Mon-Sun",
                                        time: "8Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "CIIC Hall",
                                        date: "Mon-Wed",
                                        time: "16Hrs",
                                        status: "Available"
                                    )
                                }
                            }
                        }
                    }
                }
                else{
                    ScrollView {
                        VStack(spacing: 16) {
                            ScrollView {
                                VStack(spacing: 16) {
                                    BookingCard2(
                                        hallName: "Seminar Hall 2",
                                        date: "Mon-Fri",
                                        time: "8Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "Drawing Hall",
                                        date: "Sat/Sun",
                                        time: "12Hrs",
                                        status: "Available"
                                    )
                                    BookingCard2(
                                        hallName: "M-Block Hall",
                                        date: "Fri-Mon",
                                        time: "10Hrs",
                                        status: "Available"
                                    )
                                }
                            }
                        }
                    }
                }
            } .navigationTitle("Search")
        }
    }
}
