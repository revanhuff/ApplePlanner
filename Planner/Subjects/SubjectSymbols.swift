//
//  SubjectSymbols.swift
//  Planner
//
//  Created by Evan Huff on 5/16/25.
//
// Based on Symbol Picker from Swift Playgrounds

struct SubjectSymbols {
    static func randomName() -> String {
        if let random = symbolNames.randomElement() {
            return random
        } else {
            return ""
        }
    }
    
    static func randomNames(_ number: Int) -> [String] {
        var names: [String] = []
        for _ in 0..<number {
            names.append(randomName())
        }
        return names
    }
        
    static var symbolNames: [String] = [
        "exclamationmark.circle.fill",
        "clock.badge.fill",
        "checkmark.circle.trianglebadge.exclamationmark",
        "exclamationmark.triangle.fill",
        "pencil.circle.fill",
        "pencil.and.ruler.fill",
        "pencil.tip.crop.circle.fill",
        "eraser.fill",
        "eraser.line.dashed.fill",
        "book.fill",
        "book.closed.fill",
        "text.book.closed.fill",
        "books.vertical.fill",
        "book.pages.fill",
        "atom",
        "testtube.2",
        "apple.meditate",
        "leaf.fill",
        "pc",
        "keyboard.fill",
        "display.2",
        "server.rack",
        "bolt.fill",
        "bolt.circle.fill",
        "poweroutlet.type.b.square",
        "powercord.fill",
        "lightbulb.led.fill",
        "lightbulb.max.fill",
        "music.note",
        "music.quarternote.3",
        "speaker.fill",
        "speaker.wave.3.fill",
        "airpods.max",
        "x.squareroot",
        "function",
        "angle",
        "sum",
        "stethoscope",
        "syringe.fill",
        "pills.fill",
        "cross.vial.fill",
        "network",
        "dot.radiowaves.right",
        "antenna.radiowaves.left.and.right.circle.fill",
        "bonjour",
        "gauge.with.dots.needle.67percent",
        "car.fill",
        "engine.combustion.fill",
    ]
}


