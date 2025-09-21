////
////  RestaurantReservationApp.swift
////  Estudos-iOS
////
////  Created by nato on 24/07/25.
////
//
//import SwiftUI
//
//// Model for restaurant locations
//struct Location: Identifiable {
//    let id = UUID()
//    let city: String
//    let phone: String
//    let address: String
//}
//
//// Main data structure for the app
//class RestaurantData: ObservableObject {
//    @Published var locations: [Location] = [
//        Location(city: "New York", phone: "212-555-1234", address: "123 Lemon St, Manhattan"),
//        Location(city: "Chicago", phone: "312-555-5678", address: "456 Citrus Ave, Loop"),
//        Location(city: "San Francisco", phone: "415-555-9012", address: "789 Tart Blvd, Mission")
//    ]
//    
//    @Published var showAlert = false
//    @Published var alertMessage = ""
//    @Published var name = ""
//    @Published var email = ""
//    @Published var phone = ""
//    @Published var partySize = ""
//    @Published var date = Date()
//    @Published var specialRequests = ""
//    @Published var isReservationConfirmed = false
//}
//
//struct RestaurantReservationApp: View {
//    var body: some View {
//        MainView()
//            .environmentObject(RestaurantData())
//    }
//}
//
//struct MainView: View {
//    var body: some View {
//        NavigationView {
//            VStack {
//                // Little Lemon Logo
//                Image("littleLemonLogo") // Make sure to add this asset to your project
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .frame(height: 100)
//                    .padding(.top, 20)
//                
//                // Conditional text based on reservation state
//                ReservationStatusView()
//                
//                // Tab view for navigation
//                TabView {
//                    LocationsView()
//                        .tabItem {
//                            Label("Locations", systemImage: "map")
//                        }
//                    
//                    ReservationView()
//                        .tabItem {
//                            Label("Reservation", systemImage: "calendar")
//                        }
//                }
//            }
//            .navigationBarTitle("Little Lemon", displayMode: .inline)
//        }
//    }
//}
//
//struct ReservationStatusView: View {
//    @EnvironmentObject var data: RestaurantData
//    
//    var body: some View {
//        Text(data.isReservationConfirmed ?
//             "Your reservation is confirmed!" :
//             "Make a reservation below")
//            .font(.headline)
//            .padding()
//    }
//}
//
//struct LocationsView: View {
//    @EnvironmentObject var data: RestaurantData
//    
//    var body: some View {
//        List(data.locations) { location in
//            NavigationLink(destination: LocationDetailView(location: location)) {
//                VStack(alignment: .leading) {
//                    Text(location.city)
//                        .font(.headline)
//                    Text(location.phone)
//                        .font(.subheadline)
//                }
//            }
//        }
//        .listStyle(.plain)
//    }
//}
//
//struct LocationDetailView: View {
//    let location: Location
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 20) {
//            Text(location.city)
//                .font(.largeTitle)
//            
//            VStack(alignment: .leading, spacing: 8) {
//                Text("Address:")
//                    .font(.headline)
//                Text(location.address)
//            }
//            
//            VStack(alignment: .leading, spacing: 8) {
//                Text("Phone:")
//                    .font(.headline)
//                Text(location.phone)
//            }
//            
//            Spacer()
//        }
//        .padding()
//        .navigationTitle("Location Details")
//    }
//}
//
//struct ReservationView: View {
//    @EnvironmentObject var data: RestaurantData
//    
//    var body: some View {
//        Form {
//            Section(header: Text("Personal Information")) {
//                TextField("Full Name", text: $data.name)
//                TextField("Email", text: $data.email)
//                    .keyboardType(.emailAddress)
//                    .autocapitalization(.none)
//                TextField("Phone Number", text: $data.phone)
//                    .keyboardType(.phonePad)
//            }
//            
//            Section(header: Text("Reservation Details")) {
//                DatePicker("Date & Time", selection: $data.date, in: Date()...)
//                TextField("Party Size", text: $data.partySize)
//                    .keyboardType(.numberPad)
//                TextField("Special Requests", text: $data.specialRequests)
//            }
//            
//            Button("Confirm Reservation") {
//                validateForm()
//            }
//            .frame(maxWidth: .infinity)
//            .padding()
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .cornerRadius(8)
//        }
//        .alert(isPresented: $data.showAlert) {
//            Alert(title: Text(data.isReservationConfirmed ? "Success": "Error"),
//                  message: Text(data.alertMessage),
//                  dismissButton: .default(Text("OK")))
//        }
//    }
//    
//    private func validateForm() {
//        if data.name.isEmpty {
//            data.alertMessage = "Please enter your name"
//            data.showAlert = true
//        } else if data.email.isEmpty || !isValidEmail(data.email) {
//            data.alertMessage = "Please enter a valid email address"
//            data.showAlert = true
//        } else if data.phone.isEmpty || !isValidPhone(data.phone) {
//            data.alertMessage = "Please enter a valid phone number"
//            data.showAlert = true
//        } else if data.partySize.isEmpty || Int(data.partySize) == nil {
//            data.alertMessage = "Please enter a valid party size"
//            data.showAlert = true
//        } else {
//            // Form is valid - confirm reservation
//            data.isReservationConfirmed = true
//            data.alertMessage = "Your reservation has been confirmed!"
//            data.showAlert = true
//        }
//    }
//    
//    private func isValidEmail(_ email: String) -> Bool {
//        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
//        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
//        return emailPred.evaluate(with: email)
//    }
//    
//    private func isValidPhone(_ phone: String) -> Bool {
//        let phoneRegex = "^[0-9+]{0,1}+[0-9]{5,16}$"
//        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
//        return phoneTest.evaluate(with: phone)
//    }
//}
//
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView()
//    }
//}
//
//#Preview {
//    RestaurantReservationApp()
//}
