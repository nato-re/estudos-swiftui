//
//  ReservationForm.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct ReservationFormUI: View {
    @State var nome = ""
    var body: some View {
        Form {
            TextField(
                "Digite seu nome",
                text: $nome,
                onEditingChanged: { status in
                    print(status)
                }
            )
            .onChange(of: nome) {
                _,
                newValue in
                print(newValue)
            }
            .onSubmit({
                print("submitted")
            }).padding()
            Text( "Reservas" )
        }
        
    }
}

#Preview {
    ReservationFormUI()
}
