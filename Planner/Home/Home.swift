//
//  Home.swift
//  Planner
//
//  Created by Evan Huff on 6/18/25.
//
//
import SwiftUI

struct Home: View {
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @ObservedObject var subjectData: SubjectData
    @ObservedObject var plannerData: PlannerData
    @State private var isActive = false
    
    @State private var backgroundColorA: Color = Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0)
    @State private var backgroundColorB: Color = Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)
    @State private var backgroundColorC: Color = Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)
    
    @State private var shaderOn: Bool = UserDefaults.standard.bool(forKey: "ShaderOn")
    
    @EnvironmentObject var palette: ColorPaletteManager
    
    @State private var gaugeProgress: Double = 0.0
    @State private var didAnimateGaugeOnStartup = false
    
    private var countNotStarted: Int { plannerData.getCountNotStarted() }
    private var countInProgress: Int { plannerData.getCountInProgress() }
    private var countDone: Int { plannerData.getCountDone() }
    private var totalCount: Int { countNotStarted + countInProgress + countDone }
    
    var body: some View {
        
        ZStack {
            if isActive && shaderOn{
                Color.white
                    .ignoresSafeArea(.all)
                    .fbmWarpingShader(colorA: palette.color1, colorB: palette.color2, colorC: palette.color3)
            }
            
            ScrollView(.vertical, showsIndicators: true) {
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
                            Gauge(value: gaugeProgress, in: 0...Double(totalCount)) {
                                Text("Tasks Complete")
                                //Text(Int(gaugeProgress), format: .number)
                                Text("\(countDone)/\(totalCount)")
                            } currentValueLabel: {
                                //Text(Int(gaugeProgress), format: .number)
                                Text("")
                            } minimumValueLabel: {
                                Text("")
                            } maximumValueLabel: {
                                //Text(String(totalCount))
                                Text("")
                            }
                            .tint(Gradient(colors: [.purple, .blue]))
                            .gaugeStyle(.linearCapacity)
                            
                            Spacer()
                        }
                    }
                    .frame(width: 350, height: 150)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(25)
                    .shadow(radius: 10)
                    //.glassEffect(.clear.interactive())
                    /*.modifier { content in
                        if #available(iOS 26, *) {
                            content.glassEffect(.clear.interactive())
                        } else {
                            content
                        }
                    }*/
                    
                    //Spacer()
                    
                    if horizontalSizeClass == .regular {
                        HStack(alignment: .top, spacing: 32) {
                            ScheduleView(subjectData: subjectData)
                            SubjectGridScroll(subjectData: subjectData)
                        }
                        .padding(.top, 50)
                    } else {
                        VStack(spacing: 32) {
                            ScheduleView(subjectData: subjectData)
                            SubjectGridScroll(subjectData: subjectData)
                        }
                        .padding(.top, 50)
                    }
                    
                    //Spacer()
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
        .onAppear {
            isActive = true
            shaderOn = UserDefaults.standard.bool(forKey: "ShaderOn")
            let progressValue = Double(countDone)
            if !didAnimateGaugeOnStartup && progressValue > 0 {
                withAnimation(.spring(response: 0.55, dampingFraction: 0.5, blendDuration: 0.2)) {
                    gaugeProgress = progressValue
                }
                didAnimateGaugeOnStartup = true
            } else {
                gaugeProgress = progressValue
            }
        }
        .onDisappear {
            isActive = false
            gaugeProgress = 0.0
            didAnimateGaugeOnStartup = false
        }
        .onChange(of: plannerData.tasks) { _ in
            let progressValue = Double(countDone)
            if !didAnimateGaugeOnStartup && progressValue > 0 {
                withAnimation(.spring(response: 0.55, dampingFraction: 0.5, blendDuration: 0.2)) {
                    gaugeProgress = progressValue
                }
                didAnimateGaugeOnStartup = true
            } else {
                gaugeProgress = progressValue
            }
        }
        .refreshable {
            subjectData.load()
            plannerData.load()
        }
        
        
    }
}

#Preview {
    Home(subjectData: .preview, plannerData: PlannerData())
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

