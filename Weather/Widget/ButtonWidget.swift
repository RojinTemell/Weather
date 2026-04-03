//
//  ButtonWidget.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import SwiftUI

struct ButtonView :View {
    var title :String
    var action : (()-> Void)?

    var body :some View {
        Button(action:{
            action?()
        } ) {
            Text(title)
                .frame(width: 300,height: 55)
                .background(.white)
                .font(.system(size: 24, weight: .bold,))
                .foregroundColor(.blue)
                .cornerRadius(8)


        }
    }
}
