//
//  TextExamples.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//

import SwiftUI

struct TextExamples: View {
    @State var input = ""
    var body: some View {
        let markdownText = try! AttributedString(markdown: "_Text maneiro **Bold**_")
        Text(markdownText)
        
        TextField("Type data", text: $input)
        
        Text("Little Lemon Restaurant")
            .font(.title)
            .foregroundColor(.gray)
            .padding(15) // default
            .background(.black)
        
        Text("Padding")
            .background(.blue)
            .font(.title2)
            .foregroundColor(.white)
            .padding([.leading, .trailing], 20)
            .padding([.top, .bottom], 20)
            .background(.pink)
            //.padding(.init(top: 40, leading: 20, bottom: 10, trailing: 20))
        Text("Lorem ipsum dolor sit amet. consectetur adipiscing elit.")
            .font(.title)
            .fixedSize(horizontal: true, vertical: false)
        
        Form {
            Label("Lightning", systemImage: "bolt.fill")
            TextField("Dados", text: $input)
        }
    }
}

#Preview {
    TextExamples()
}
