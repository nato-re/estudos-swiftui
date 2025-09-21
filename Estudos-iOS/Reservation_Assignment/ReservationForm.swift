//
//  ReservationForm.swift
//  Estudos-iOS
//
//  Created by nato on 28/07/25.
//

import Foundation
import SwiftUI



struct ReservationForm: View {
    var location: Location
    @EnvironmentObject var data: LocationModel
    var body: some View {
        Form {
            Section(header: Text("Personal Information")) {
                TextField("Full Name", text: $data.name)
                TextField("Email", text: $data.email)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                TextField("Phone Number", text: $data.phone)
                    .keyboardType(.phonePad)
            }

            Section(header: Text("Reservation Details")) {
                DatePicker("Date & Time", selection: $data.date, in: Date()...)
                TextField("Party Size", text: $data.partySize)
                    .keyboardType(.numberPad)
                TextField("Special Requests", text: $data.specialRequests)
            }

            Button("Confirm Reservation") {
                validateForm()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .alert(isPresented: $data.showAlert) {
            Alert(title: Text(data.isReservationConfirmed ? "Success": "Error"),
                  message: Text(data.alertMessage),
                  dismissButton: .default(Text("OK")))
        }
    }

    private func validateForm() {
        if data.name.isEmpty {
            data.alertMessage = "Please enter your name"
            data.showAlert = true
        } else if data.email.isEmpty || !isValidEmail(data.email) {
            data.alertMessage = "Please enter a valid email address"
            data.showAlert = true
        } else if data.phone.isEmpty || !isValidPhone(data.phone) {
            data.alertMessage = "Please enter a valid phone number"
            data.showAlert = true
        } else if data.partySize.isEmpty || Int(data.partySize) == nil {
            data.alertMessage = "Please enter a valid party size"
            data.showAlert = true
        } else {
            // Form is valid - confirm reservation
            data.selectedLocation = location
            data.isReservationConfirmed = true
            data.displayingReservationForm = false
            data.alertMessage = "Your reservation has been confirmed!"
            data.showAlert = true
        }
    }

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }

    private func isValidPhone(_ phone: String) -> Bool {
        let phoneRegex = "^[0-9+]{0,1}+[0-9]{5,16}$"
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phone)
    }
}

#Preview {
    ReservationForm(location: Location(city: "AAAAAAa", phone: "AAAAAAa", address: "AAAAAAa"))
        .environmentObject(LocationModel())
}
