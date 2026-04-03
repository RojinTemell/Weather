//
//  ImageWidget.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import SwiftUI

struct ImageView :View {
    var image :String
    var width :Int
    var height:Int

    var body :some View {
        Image(systemName: image)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .symbolRenderingMode(.multicolor)
            .frame(width: CGFloat(width), height: CGFloat(height))
    }
}
