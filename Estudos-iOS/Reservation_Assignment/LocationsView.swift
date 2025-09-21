import Foundation
//
//  LocationsView.swift
//  Estudos-iOS
//
//  Created by nato on 28/07/25.
//
import SwiftUI

struct Location: Identifiable {
    let id = UUID()
    let city: String
    let phone: String
    let address: String
}
struct RestaurantView: View {
    var restaurant: Location
    var body: some View {
        VStack(alignment: .leading) {
            Text(restaurant.city).font(.title)
            Text("\(restaurant.address) - \(restaurant.phone)")
                .font(.subheadline)
                .foregroundColor(.gray)

        }
    }
}

struct LocationsView: View {
    @EnvironmentObject var data: LocationModel

    var body: some View {
        VStack {
            Text(
                data.displayingReservationForm
                    ? "Reservation Details" : "Select a location"
            )
            .padding([.leading, .trailing], 40)
            .padding([.top, .bottom], 8)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(20)

            NavigationView {
                List(data.locations) { restaurant in
                    NavigationLink(
                        destination: ReservationForm(location: restaurant)
                    ) {

                        RestaurantView(restaurant: restaurant)
                    }
                }
                .navigationBarTitle("")
                .navigationBarHidden(true)
            }
        }
    }
}
#Preview {
    LocationsView().environmentObject(LocationModel())
}
