//
//  SubjectEditor.swift
//  Planner
//
//  Created by Evan Huff on 5/15/25.
//

import SwiftUI

struct SubjectEditor: View {
    @Binding var subject: Subject
    @State var isNew = false
    @State private var isOptionalInfoExpanded = true
    
    @Environment(\.dismiss) private var dismiss
    @State private var isPickingSymbol = false
    
    
    var body: some View {
        NavigationStack {
            VStack() {
                List{
                    
                    TextField("Enter Subject name", text: $subject.name)
                    DisclosureGroup("Optional Info", isExpanded: $isOptionalInfoExpanded) {
                            TextField("Class Number", text: $subject.classNumber)
                            TextField("Class Location", text: $subject.location)
                    }
                    
                    /*DisclosureGroup("Icon") {
                        SymbolPicker(subject: $subject)
                    }*/
                }
                .scrollDisabled(true)
                
                .frame(height: 250)
                
                
                
                SymbolPicker(subject: $subject)
                
            }
        }
    }
}

#Preview {
    SubjectEditor(subject: .constant(Subject()), isNew: true)
        .environmentObject(SubjectData())
}
