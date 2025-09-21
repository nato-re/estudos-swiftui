//
//  InteractionAndGestures.swift
//  Estudos-iOS
//
//  Created by nato on 24/07/25.
//

import SwiftUI

struct InteractionAndGestures: View {
    @State private var offsetValue = CGSize.zero
    @State private var amountRotation: Angle = .zero
    @State private var finalRotationAmount: Angle = .zero
    @State private var amount = 0.0
    @State private var finalAmount = 1.0

    var body: some View {
        Text("One tap listener").onTapGesture {
            print("Text Tapped!")
        }
        Text("DoubleTap listener").onTapGesture(count:2) {
            print("Text Tapped!")
        }
        Text("LongPress").onLongPressGesture {
                print("Long Press Detected!")
            }
        Text("onLongPressGesture variations")
            .onLongPressGesture(minimumDuration: 4, maximumDistance: 15, perform: {
                        print("Long Press Detected!")
                    },
                    onPressingChanged: { state in
                        print (state)
                    })
        Text("DragGesture")
                .offset(offsetValue)
                    .gesture(
                        DragGesture()
                            .onChanged { gesture in
                                offsetValue = gesture.translation
                            }
                    )
        Image("littleLemonLogo")
//        Text("Rotation Gesture")
            .rotationEffect(amountRotation + finalRotationAmount)
            .gesture(
                RotationGesture()
                    .onChanged { value in
                        amountRotation = value
                    }
                    .onEnded { value in
                        finalRotationAmount += amountRotation
                        amountRotation = .zero
                    }
            )
        Image("littleLemonLogo")
                    .scaleEffect(finalAmount + amount)
                    .gesture(
                MagnificationGesture()
                            .onChanged { value in
                                amount = value - 1
                            }
                            .onEnded { value in
                                finalAmount += amount
                                amount = 0
                            }
                    )
        let longPress = LongPressGesture()
                    .onEnded { _ in
                    print("Long Press detected. Now you can drag me")
                    }


        let drag = DragGesture()
                    .onChanged{ _ in
                        print ("Dragging…")
                    }


        let sequence = longPress.sequenced(before: drag)


        Image("littleLemonLogo")
                .gesture(sequence)
//        SimultaneousGesture contains two gestures that can happen at the same time with neither of them preceding the other.
        
//        ExclusiveGesture is a gesture that consists of two gestures where only one of them can succeed.

//
    }
    
}

#Preview {
    InteractionAndGestures()
}
