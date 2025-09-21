//
//  MainViewReservation.swift
//  Estudos-iOS
//
//  Created by nato on 28/07/25.
//

import SwiftUI

class LocationModel: ObservableObject {
    @Published var locations: [Location] = [
        Location(city: "New York", phone: "212-555-1234", address: "123 Lemon St, Manhattan"),
        Location(city: "Chicago", phone: "312-555-5678", address: "456 Citrus Ave, Loop"),
        Location(city: "San Francisco", phone: "415-555-9012", address: "789 Tart Blvd, Mission")
    ]
    @Published var displayingReservationForm = false
    @Published var showAlert = false
    @Published var alertMessage = ""
    @Published var name = ""
    @Published var email = ""
    @Published var phone = ""
    @Published var partySize = ""
    @Published var date = Date()
    @Published var specialRequests = ""
    @Published var isReservationConfirmed = false
    @Published var selectedLocation: Location?

}

struct MainViewReservation: View {
    @ObservedObject var data = LocationModel()
    var body: some View {
        LittleLemonLogo()
        TabView {
            LocationsView()
                .environmentObject(data)
                .tabItem {
                    Label("Locations", systemImage: "map")
                }
            
            ReservationView()
                .environmentObject(data)
            .tabItem {
                Label("Reservation", systemImage: "calendar")
            }
        }
    }
}

#Preview {
    MainViewReservation()
}
