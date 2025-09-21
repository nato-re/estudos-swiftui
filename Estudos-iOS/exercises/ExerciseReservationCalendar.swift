//
//  ReservationCalendar.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct ExerciseReservationCalendar: View {
    @State var selectedDate = Date()
    var dateClosedRange: ClosedRange<Date> {
        let min = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        let max = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
        return min...max
    }
    var body: some View {
        Form {
            Section {
                HStack{
                    DatePicker(
                        selection: $selectedDate,
                        in: dateClosedRange,
                        displayedComponents: [.date, .hourAndMinute],
                        //label: { Text("Data da Reserva") },
                        
                    ){}
                    Button() {} label: {
                        HStack{
                            Image(systemName: "checkmark")
                            Text("Agendar")
                        }
                    }
                    .padding()
                }
            }
            Section {
                Text(selectedDate.formatted(
                    .dateTime.locale(Locale(identifier: "pt_BR"))
                )                )
            }
        }

    }
}

#Preview {
    ExerciseReservationCalendar()
}
