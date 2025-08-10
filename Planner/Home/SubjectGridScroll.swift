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
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Subjects")
                .font(.title)
                .fontWeight(.bold)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(150), spacing: 0), GridItem(.fixed(200), spacing: 10)], spacing: 10) {
                    ForEach(subjectData.subjects, id: \.id) { subject in
                        SubjectGrid(subject: subject)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedSubject = subject
                            }
                    }
                }
                .padding(.trailing, 16)
            }
        }
        .padding(.leading, 16)
        .fullScreenCover(item: $selectedSubject) { subject in
            if let binding = subjectData.getBindingToSubject(subject) {
                SubjectSchedules(subject: binding, subjectData: subjectData)
            }
        }
    }
}

#Preview {
    SubjectGridScroll(subjectData: SubjectData())
}
