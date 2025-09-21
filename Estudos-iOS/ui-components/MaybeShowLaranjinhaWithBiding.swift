//
//  SwiftUIView.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct MaybeShowLaranjinhaWithBiding: View {
    @Binding var bindingVariable:Bool
    var myObservedObject: ControllerObservedObjectClass
    var body: some View {
        if bindingVariable{
            Text("Laranjinha Binding")
        }
        if myObservedObject.showLogo {
            Text("Laranjinha Object")
        }
    }
}

//#Preview {
//    MaybeShowLaranjinhaWithBiding(bindingVariable: Bidintrue)
//}
