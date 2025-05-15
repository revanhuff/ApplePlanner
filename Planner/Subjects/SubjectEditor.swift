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
    @State private var isPickingSymbol = false //Maybe add symbol picking later
    
    
    var body: some View {
        List {
            TextField("Enter Subject name", text: $subject.name)
        }
        
        
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        .sheet(isPresented: $isPickingSymbol) {
            //SymbolPicker(task: $task)
        }
        
    }
}

#Preview {
    SubjectEditor(subject: .constant(Subject()), isNew: true)
        .environmentObject(SubjectData())
}
