//
//  Controls.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct Controls: View {
    @State var isShowing = true // toggle state – A toggle won’t work unless you’ve give a truth state
    @State private var value = 1
    @State private var size: CGFloat = 0.5
    @State var selectedDate = Date()
    var dateClosedRange: ClosedRange<Date> {
        let min = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        let max = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
        return min...max
    }
    var body: some View {
        Circle()
            .frame(width:100)
            .foregroundStyle(Color(red: 1, green: 0, blue: 1, opacity: 1))
    
        Label("Menu", systemImage: "fork.knife")
            .labelStyle(.titleAndIcon)
        Button(role: .destructive) {
            print("do something!")
        } label: {
            HStack {
                Image(systemName: "trash")
                Text("Delete")
            }
        }
        Toggle(isOn: $isShowing) {
              Text("Hello World")
      }
        NavigationView {
                    VStack {
                        Text("Current value: \(value)")
                        Stepper("Number of guests", value: $value, in:1...20)
                    }
                    .padding()
                .navigationTitle("Reservation form")
                }
        VStack {
            Text("Little Lemon").font(.system(size: size * 50))
            Slider(value: $size)
            
        }
        .padding()
        
        NavigationView {
                    Form {
                        Section {
                            DatePicker(
                                selection: $selectedDate,
                                in: dateClosedRange,
                                displayedComponents: .date,
                                label: { Text("Due Date") }
                            )
                        }
                    }
                }
    }
}

#Preview {
    Controls()
}
