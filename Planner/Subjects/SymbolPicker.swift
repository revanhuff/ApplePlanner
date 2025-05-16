//
//  SymbolPicker.swift
//  Planner
//
//  Created by Evan Huff on 5/16/25.
//

import SwiftUI

struct SymbolPicker: View {
    
    @Binding var subject: Subject
    @State private var selectedColor: Color = ColorOptions.default
    @Environment(\.dismiss) private var dismiss
    @State private var symbolNames = SubjectSymbols.symbolNames
    @State private var searchInput = ""
    
    var columns = Array(repeating: GridItem(.flexible()), count: 6)
    
    
    
    var body: some View {
        VStack {
            /*HStack {
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Text("Done")
                }
                .padding()
            }*/
            
            HStack {
                Image(systemName: subject.symbol)
                    .font(.title)
                    .imageScale(.large)
                    .foregroundColor(selectedColor)
            }
            .padding()
            
            HStack {
                ForEach(ColorOptions.all, id: \.self) { color in
                    Button {
                        selectedColor = color
                        subject.color = color.rgbaColor
                    } label: {
                        Circle()
                            .foregroundColor(color)
                    }
                }
            }
            .padding(.horizontal)
            .frame(height: 40)
            
            Divider()
            
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(symbolNames, id: \.self) { symbolItem in
                        Button {
                            subject.symbol = symbolItem
                        } label: {
                            Image(systemName: symbolItem)
                                .imageScale(.large)
                                .foregroundColor(selectedColor)
                                .padding(5)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .drawingGroup()
            }
            
        }
        .onAppear {
            selectedColor = Color(subject.color)
        }
    }
}


struct SFSymbolPicker_Previews: PreviewProvider {
    static var previews: some View {
        SymbolPicker(subject: .constant(Subject.example))
    }
}
