//
//  GesturesAndCallbacks .swift
//  Estudos-iOS
//
//  Created by nato on 24/07/25.
//

import SwiftUI

struct GesturesAndCallbacks_: View {
    @State private var color = Color(
        red: .random(in: 0...1),
        green: .random(in: 0...1),
        blue: .random(in: 0...1)
    )
    var body: some View {
        Text("Tap Me")
            .foregroundStyle(.black)
            .padding()
            .background(color)
            .onTapGesture {
                color = Color(
                    red: .random(in: 0...1),
                    green: .random(in: 0...1),
                    blue: .random(in: 0...1)
                )
            }
    }
}

#Preview {
    GesturesAndCallbacks_()
}
