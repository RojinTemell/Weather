//
//  TextWidget.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import SwiftUI

struct TextView:View{
    var title : String
    var size  : Int?
    var weight :Font.Weight?
    var body:some View {
        Text(title)
            .font(.system(size: CGFloat(size ?? 24), weight: weight ?? .medium,))
            .foregroundColor(.white)
    }
}
