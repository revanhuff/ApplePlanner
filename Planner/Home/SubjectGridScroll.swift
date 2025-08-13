//
//  SubjectGridScroll.swift
//  Planner
//
//  Created by Evan Huff on 6/19/25.
//

import SwiftUI

struct SubjectGridScroll: View {
    
    @ObservedObject var subjectData: SubjectData
    @State private var selectedSubject: Subject?
    @State private var isAddingSubject: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Subjects")
                    .font(.title)
                    .fontWeight(.bold)
                
                Spacer()
                
                Button("Manage") {
                    isAddingSubject = true
                }
                .modifier { content in
                    if #available(iOS 26, *) {
                        content.buttonStyle(.glass)
                    } else {
                        content
                    }
                }
                .padding(.trailing, 16)
            }
            
            // Ensure grid content is always top-aligned regardless of available vertical space
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(
                    rows: [
                        GridItem(.fixed(150), spacing: 10),
                        GridItem(.fixed(150), spacing: 10)
                    ],
                    spacing: 10
                ) {
                    ForEach(subjectData.subjects, id: \.id) { subject in
                        SubjectGrid(subject: subject)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedSubject = subject
                            }
                    }
                }
                .padding(.trailing, 16)
                //.alignmentGuide(.top) { d in d[.top] }
            }
        }
        .padding(.leading, 16)
        .fullScreenCover(item: $selectedSubject) { subject in
            if let binding = subjectData.getBindingToSubject(subject) {
                SubjectSchedules(subject: binding, subjectData: subjectData)
            }
        }
        .sheet(isPresented: $isAddingSubject) {
           SubjectViewer(subjectData: subjectData)
                .onDisappear{
                    isAddingSubject = false
                }
        }
    }
}

#Preview {
    SubjectGridScroll(subjectData: .preview)
}
