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

 OPTION B: ColorA: (253, 253, 224), ColorB: (249, 219, 187), ColorC: (78, 172, 183)
 
 OPTION C: ColorA: (225, 106, 98), ColorB: (250, 227, 124), ColorC: (61, 118, 152)
 
 OPTION D: ColorA: (226, 108, 51), ColorB: (254, 254, 252), ColorC: (119, 141, 161)
 
 */


struct ShaderColorSettings: View {
    
    
    @State private var selectedPalette: String = UserDefaults.standard.string(forKey: "ShaderPallette") ?? "Palette A"
    @State private var shaderOn: Bool = {
        let defaults = UserDefaults.standard
        let key = "ShaderOn"
        return defaults.object(forKey: key) == nil ? true : defaults.bool(forKey: key)
    }()
    let paletteNames = ["Palette A", "Palette B", "Palette C", "Palette D"]

    @State private var colorA = Color(red: 31.0/255.0, green: 42.0/255.0, blue: 44.0/255.0)
    @State private var colorB = Color(red: 40.0/255.0, green: 130.0/255.0, blue: 132.0/255.0)
    @State private var colorC = Color(red: 198.0/255.0, green: 168.0/255.0, blue: 79.0/255.0)
    
    @EnvironmentObject var palette: ColorPaletteManager
    
    var body: some View {
        
        
        
        NavigationStack {
            
            
            
            Form {
                
                Toggle(isOn: $shaderOn) {
                    Text("Enable Color Background")
                }
                
                if(shaderOn)
                {
                    Picker("Color Palette", selection: $selectedPalette) {
                        ForEach(paletteNames, id: \.self) { name in
                            Text(name)
                        }
                    }
                    .pickerStyle(.inline)
                    
                    shaderPreview(colorA: $colorA, colorB: $colorB, colorC: $colorC)
                }
                
                
            }
            .navigationTitle("Settings")
            .onChange(of: shaderOn) { newValue in
                UserDefaults.standard.set(newValue, forKey: "ShaderOn")
            }
            .onChange(of: selectedPalette) { newValue in
                UserDefaults.standard.set(newValue, forKey: "ShaderPallette")
                if newValue == "Palette A" {
                    colorA = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
                    colorB = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
                    colorC = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
                } else if newValue == "Palette B" {
                    colorA = Color(red: 253.0/255.0, green: 253.0/255.0, blue: 224.0/255.0)
                    colorB = Color(red: 249.0/255.0, green: 219.0/255.0, blue: 187.0/255.0)
                    colorC = Color(red: 78.0/255.0, green: 172.0/255.0, blue: 152.0/255.0)
                } else if newValue == "Palette C" {
                    colorA = Color(red: 225.0/255.0, green: 106.0/255.0, blue: 98.0/255.0)
                    colorB = Color(red: 250.0/255.0, green: 227.0/255.0, blue: 124.0/255.0)
                    colorC = Color(red: 61.0/255.0, green: 118.0/255.0, blue: 152.0/255.0)
                } else if newValue == "Palette D" {
                    colorA = Color(red: 226.0/255.0, green: 108.0/255.0, blue: 51.0/255.0)
                    colorB = Color(red: 254.0/255.0, green: 254.0/255.0, blue: 252.0/255.0)
                    colorC = Color(red: 119.0/255.0, green: 141.0/255.0, blue: 161.0/255.0)
                }
                
                let newColors = [colorA, colorB, colorC]
                palette.updatePalette(with: newColors)
                
            }
            .onAppear {
                if selectedPalette == "Palette A" {
                    colorA = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
                    colorB = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
                    colorC = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
                } else if selectedPalette == "Palette B" {
                    colorA = Color(red: 253.0/255.0, green: 253.0/255.0, blue: 224.0/255.0)
                    colorB = Color(red: 249.0/255.0, green: 219.0/255.0, blue: 187.0/255.0)
                    colorC = Color(red: 78.0/255.0, green: 172.0/255.0, blue: 152.0/255.0)
                } else if selectedPalette == "Palette C" {
                    colorA = Color(red: 225.0/255.0, green: 106.0/255.0, blue: 98.0/255.0)
                    colorB = Color(red: 250.0/255.0, green: 227.0/255.0, blue: 124.0/255.0)
                    colorC = Color(red: 61.0/255.0, green: 118.0/255.0, blue: 152.0/255.0)
                } else if selectedPalette == "Palette D" {
                    colorA = Color(red: 226.0/255.0, green: 108.0/255.0, blue: 51.0/255.0)
                    colorB = Color(red: 254.0/255.0, green: 254.0/255.0, blue: 252.0/255.0)
                    colorC = Color(red: 119.0/255.0, green: 141.0/255.0, blue: 161.0/255.0)
                }
            }
        }
    }
}

struct shaderPreview: View {
    
    @Binding var colorA: Color
    @Binding var colorB: Color
    @Binding var colorC: Color
    
    var body: some View {
       VStack {
           Color.white
               .fbmWarpingShader(colorA: colorA, colorB: colorB, colorC: colorC)
        }
       .frame(width: 300, height: 150)
       .cornerRadius(20)
       .shadow(radius: 5)
    }
}


#Preview {
    ShaderColorSettings()
        .environmentObject(ColorPaletteManager())
    //shaderPreview(colorA: .constant(Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)), colorB: .constant(Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)), colorC: .constant(Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)))
}

