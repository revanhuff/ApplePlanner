//
//  ShaderColorSettings.swift
//  Planner
//
//  Created by Evan Huff on 7/16/25.
//

import SwiftUI
import Foundation
import SwiftData
import Combine


/*Possible Good Color Options
 OPTION A: ColorA: (244,184, 228), ColorB: (133, 193, 228), ColorC: (48, 52, 70)

 OPTION B: ColorA: (198, 168, 79), ColorB: (40, 130, 132), ColorC: (31, 42, 44)
 
 */


struct ShaderColorSettings: View {
    
    
    @State private var selectedPalette: String = UserDefaults.standard.string(forKey: "ShaderPallette") ?? "Palette A"
    let paletteNames = ["Palette A", "Palette B"]

    @State private var colorA = Color(red: 31.0/255.0, green: 42.0/255.0, blue: 44.0/255.0)
    @State private var colorB = Color(red: 40.0/255.0, green: 130.0/255.0, blue: 132.0/255.0)
    @State private var colorC = Color(red: 198.0/255.0, green: 168.0/255.0, blue: 79.0/255.0)
    
    @EnvironmentObject var palette: ColorPaletteManager
    
    var body: some View {
        NavigationStack {
            Form {
                Picker("Color Palette", selection: $selectedPalette) {
                    ForEach(paletteNames, id: \.self) { name in
                        Text(name)
                    }
                }
                .pickerStyle(.inline)
                
            }
            .navigationTitle("Color Theme")
            .onChange(of: selectedPalette) { newValue in
                UserDefaults.standard.set(newValue, forKey: "ShaderPallette")
                if newValue == "Palette A" {
                    colorA = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
                    colorB = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
                    colorC = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
                } else if newValue == "Palette B" {
                    colorA = Color(red: 198.0/255.0, green: 168.0/255.0, blue: 79.0/255.0)
                    colorB = Color(red: 40.0/255.0, green: 130.0/255.0, blue: 132.0/255.0)
                    colorC = Color(red: 31.0/255.0, green: 42.0/255.0, blue: 44.0/255.0)
                }
                
                let newColors = [colorA, colorB, colorC]
                palette.updatePalette(with: newColors)
                
            }
        }
    }
}



#Preview {
    ShaderColorSettings()
}

