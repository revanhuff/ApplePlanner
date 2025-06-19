//
//  SubjectGridScroll.swift
//  Planner
//
//  Created by Evan Huff on 6/19/25.
//

import SwiftUI

struct SubjectGridScroll: View {
    
    @ObservedObject var subjectData: SubjectData
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Subjects")
                .font(.title)
                .fontWeight(.bold)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(200), spacing: 0), GridItem(.fixed(200), spacing: 25)], spacing: 25) {
                    ForEach(subjectData.subjects, id: \.id) { subject in
                        SubjectGrid(subject: subject)
                    }
                }
                .padding(.trailing, 16)
            }
        }
        .padding(.leading, 16)
    }
}

#Preview {
    SubjectGridScroll(subjectData: SubjectData())
}
