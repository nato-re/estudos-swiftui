//
//  ReservationView.swift
//  Estudos-iOS
//
//  Created by nato on 28/07/25.
//

import SwiftUI

struct ReservationView: View {
    @EnvironmentObject var data: LocationModel
    private static let shortDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short // e.g., 7/28/25
        return formatter
    }()

    private static let shortTimeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.timeStyle = .short // e.g., 11:18 AM
        return formatter
    }()

    var body: some View {
        
        VStack(spacing: 10) {

        if data.isReservationConfirmed {
            
                Text("--- Reservation Details ---")
                    .font(.headline)
                    .padding(.bottom, 5)
                
                Text("Restaurant: \(data.selectedLocation?.city ?? "N/A")")
                Text("Contact: \(data.selectedLocation?.phone ?? "N/A")")
                Text("Address: \(data.selectedLocation?.address ?? "N/A")")
                
                Text("Name: \(data.name)")
                Text("Email: \(data.email)")
                Text("Phone: \(data.phone)")
                Text("Party Size: \(data.partySize)")
                
                // For dates, we'll need a simple formatter inline
                Text("Date: \(data.date, formatter: Self.shortDateFormatter)")
                Text("Time: \(data.date, formatter: Self.shortTimeFormatter)")
                
                Text("Special Requests: \(data.specialRequests)")
                
                Spacer()
        }
        else {
            Text("No Reservation Yet")
        }
        }

    }

}

#Preview {
    ReservationView().environmentObject(LocationModel())
}
