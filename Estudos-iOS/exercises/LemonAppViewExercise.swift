//
//  LemonAppViewExercise.swift
//  Reservas
//
//  Created by nato on 23/07/25.
//
import SwiftUI

struct LemonAppViewExercise: View {
    var body: some View {
        ZStack(){
            Color.orange.opacity(0.5).ignoresSafeArea()  //to ignore safe area

            HStack(spacing: 8){
                Text("Demo")
                    .frame(width: 100, height: 100, alignment: .center)
                VStack{
                    Text("Little Lemon").font(.title)
                    Text("Tomato Tortellini, Bottarga and Carbonara ").font(.title3)
                        .multilineTextAlignment(.center)
                }
            }
        }
            
    }
}

#Preview(){
    LemonAppViewExercise()
}
