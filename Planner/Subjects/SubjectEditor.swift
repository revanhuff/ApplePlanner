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
    
    @Environment(\.dismiss) private var dismiss
    @State private var isPickingSymbol = false
    
    
    var body: some View {
        NavigationStack {
            VStack() {
                List{
                    TextField("Enter Subject name", text: $subject.name)
                    
                }
                .frame(height: 80)
                
                SymbolPicker(subject: $subject)
                
            }
        }
    }
}

#Preview {
    SubjectEditor(subject: .constant(Subject()), isNew: true)
        .environmentObject(SubjectData())
}
