//
//  Home.swift
//  Planner
//
//  Created by Evan Huff on 6/18/25.
//
//
import SwiftUI

struct Home: View {
    
    @ObservedObject var subjectData: SubjectData
    @ObservedObject var plannerData: PlannerData
    @State private var isActive = false
    
    @State private var backgroundColorA: Color = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
    @State private var backgroundColorB: Color = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
    @State private var backgroundColorC: Color = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
    
    //@State private var shaderOn: Bool = UserDefaults.standard.bool(forKey: "ShaderOn")
    
    @EnvironmentObject var palette: ColorPaletteManager
    
    var body: some View {
        
        var countNotStarted = plannerData.getCountNotStarted()
        var countInProgress = plannerData.getCountInProgress()
        var countDone = plannerData.getCountDone()
        var totalCount = countNotStarted + countInProgress + countDone
        
        ZStack {
            if isActive {
                Color.white
                    .ignoresSafeArea(.all)
                    .fbmWarpingShader(colorA: palette.color1, colorB: palette.color2, colorC: palette.color3)
            }
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack() {
                    HStack {
                        Text(Date.now.formatted(date: .long, time: .omitted))
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(Color.primary)
                            .padding(.leading, 16)
                            .padding(.vertical, 16)
                            
                        Spacer()
                    }
                    
                    Spacer()
                    
                    VStack {
                        HStack{
                            Spacer()
                            Gauge(value: Double(countNotStarted + countInProgress), in: 0...Double(totalCount)) {
                                /*@START_MENU_TOKEN@*/Text("Label")/*@END_MENU_TOKEN@*/
                            } currentValueLabel: {
                                Text(countNotStarted + countInProgress, format: .number)
                            } minimumValueLabel: {
                                Text("0")
                            } maximumValueLabel: {
                                Text(String(totalCount))
                            }
                            .tint(Gradient(colors: [.blue, .green, .pink]))
                            .gaugeStyle(.accessoryCircular)
                            
                            Spacer()
                        }
                    }
                    .frame(width: 350, height: 150)
                    //.background(Color.gray.opacity(0.5))
                    .cornerRadius(1)
                    .shadow(radius: 10)
                    //.glassEffect(.clear.interactive())
                    .modifier { content in
                        if #available(iOS 26, *) {
                            content.glassEffect(.clear.interactive())
                        } else {
                            content
                        }
                    }
                    
                    Spacer()
                    
                    ScheduleView(subjectData: subjectData)
                        
                    Spacer()
                    
                    SubjectGridScroll(subjectData: subjectData)
                        .padding(.top, 50)
                    
                    Spacer()
                    /*HStack(spacing: 12) {
                        ColorPicker("Color A", selection: $backgroundColorA)
                            .labelsHidden()
                            .frame(width: 44, height: 44)
                        ColorPicker("Color B", selection: $backgroundColorB)
                            .labelsHidden()
                            .frame(width: 44, height: 44)
                        ColorPicker("Color C", selection: $backgroundColorC)
                            .labelsHidden()
                            .frame(width: 44, height: 44)
                    }
                    .padding(.bottom, 30)
                     */
                    
                    
                }
            }
            
            
            
            
        }
        .onAppear { isActive = true }
        .onDisappear { isActive = false }
        
        
    }
}

#Preview {
    Home(subjectData: SubjectData(), plannerData: PlannerData())
        .environmentObject(ColorPaletteManager())
}

public extension View {
  /// Modify a view with a `ViewBuilder` closure.
  ///
  /// This represents a streamlining of the
  /// [`modifier`](https://developer.apple.com/documentation/swiftui/view/modifier(_:))
  /// \+ [`ViewModifier`](https://developer.apple.com/documentation/swiftui/viewmodifier)
  /// pattern.
  /// - Note: Useful only when you don't need to reuse the closure.
  /// If you do, turn the closure into an extension! ♻️
  func modifier<ModifiedContent: View>(
    @ViewBuilder body: (_ content: Self) -> ModifiedContent
  ) -> ModifiedContent {
    body(self)
  }
}
