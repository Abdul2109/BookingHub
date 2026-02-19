
//  BookingSheetView.swift


import SwiftUI

struct BookingSheetView: View {
    let hall: Hall
    @Binding var selectedDate: Date
    @Environment(\.dismiss) var dismiss
    @State private var startTime = Date()
    @State private var endTime = Date()
    @State private var BookingsView = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Event Details") {
                    DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                    DatePicker("Start Time", selection: $startTime, displayedComponents: .hourAndMinute)
                    DatePicker("End Time", selection: $endTime, displayedComponents: .hourAndMinute)
                }
                
                Section("Hall Information") {
                    HStack {
                        Text("Hall")
                        Spacer()
                        Text(hall.name)
                            .foregroundColor(.gray)
                    }
                    HStack {
                        Text("Location")
                        Spacer()
                        Text(hall.location)
                            .foregroundColor(.gray)
                    }
                    HStack {
                        Text("Price")
                        Spacer()
                        Text("Rs.\(hall.price)")
                            .foregroundColor(.blue)
                            .fontWeight(.semibold)
                    }
                }
                
                Section {
                    Button(action: {
                        dismiss()
                        
                    })
                    {
                        Text("Confirm Booking")
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(Color.blue)
                }
            }
            .navigationTitle("Book Hall")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

