//
//  FramsLayoutsStacksAndView.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct FramsLayoutsStacksAndView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundColor(.accentColor)
            Text("Hello, world!")
                .background(Color.red)
                .frame(width: 200, height: 50)
                .background(Color.blue)
            Text("Hello, world!")
                .padding()
            //Spacer()

            HStack {
                Button("One") {}
                Button("Two") {}
                Button("Three") {}
            }
        }
        .frame(width: 300, alignment: .leading)

        //.padding()
        ZStack //(alignment: .leading)
        {
            Circle()
                .foregroundColor(Color.gray)
            Circle()
                .scale(x: 0.75, y: 0.75)
                .foregroundColor(Color.red)
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundColor(.accentColor)
                Text("Hello, world!")
                HStack {
                    Button("One") {}
                    Button("Two") {}
                }
            }

        }.frame(maxHeight: .infinity, alignment: .top)
    }

}

#Preview {
    FramsLayoutsStacksAndView()
}
