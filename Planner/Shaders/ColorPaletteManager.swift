//
//  ColorPaletteManager.swift
//  Planner
//
//  Created by Evan Huff on 7/20/25.
//

import Foundation
import SwiftUI
import UIKit

class ColorPaletteManager: ObservableObject {
    @Published var color1: Color
    @Published var color2: Color
    @Published var color3: Color

    private let defaultsKey = "selectedPalette"

    init() {
        if let savedData = UserDefaults.standard.data(forKey: defaultsKey),
           let palette = try? JSONDecoder().decode([ColorData].self, from: savedData),
           palette.count == 3 {
            self.color1 = palette[0].toColor()
            self.color2 = palette[1].toColor()
            self.color3 = palette[2].toColor()
        } else {
            // Default colors
            self.color1 = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
            self.color2 = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
            self.color3 = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
        }
    }

    func updatePalette(with newColors: [Color]) {
        guard newColors.count == 3 else { return }
        self.color1 = newColors[0]
        self.color2 = newColors[1]
        self.color3 = newColors[2]

        // Save to UserDefaults
        let data = newColors.map { ColorData(from: $0) }
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: defaultsKey)
        }
    }
}

// Helper to encode/decode SwiftUI Colors
struct ColorData: Codable {
    var red: Double
    var green: Double
    var blue: Double
    var opacity: Double

    init(from color: Color) {
        let uiColor = UIColor(color)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, o: CGFloat = 0
        uiColor.getRed(&r, green: &g, blue: &b, alpha: &o)

        red = Double(r)
        green = Double(g)
        blue = Double(b)
        opacity = Double(o)
    }

    func toColor() -> Color {
        Color(.sRGB, red: red, green: green, blue: blue, opacity: opacity)
    }
}

