// Swift v6.0
// Created in 2026

import Foundation

public struct Printer {
    
    public static func text(_ text: String) {
        print("___ \(text)")
    }
    
    public static func emptyLine(_ count: Int = 1) {
        let safeCount = max(1, count)
        for _ in 1...safeCount {
            print("                                            ___")
        }
    }
    
    public static func count<T: Collection>(of sequence: T?, description: String = "") {
        guard let sequence else {
            text("\(description) sequence = nil")
            return
        }
        text("\(description) count: \(sequence.count)")
    }
    
    public static func elements<T: Collection>(of sequence: T?) {
        guard let sequence = sequence else {
            text("sequence = nil, no element inside")
            return
        }
        if !sequence.isEmpty {
            sequence.forEach { print("___ \($0 as Any)") }
        } else {
            text("sequence is empty")
        }
    }
    
    public static func start() {
        text("start")
    }
    
    public static func stop() {
        text("stop")
    }
    
    public static func success() {
        text("success")
    }
    
    public static func failure() {
        text("failure")
    }
    
    public static func yes() {
        text("yes")
    }
    
    public static func no() {
        text("no")
    }
    
    public static func show() {
        text("show")
    }
    
    public static func hide() {
        text("hide")
    }
    
    public static func toggle() {
        text("toggle")
    }
    
    public static func reset() {
        text("reset")
    }
    
    public static func object<T>(_ object: T?, description: String = "") {
        if let object = object {
            text("\(description) \(object)".trimmingCharacters(in: .whitespacesAndNewlines))
        } else {
            text("\(description) is nil".trimmingCharacters(in: .whitespacesAndNewlines))
        }
    }
    
    public static func json(from data: Data?) {
        if let data = data {
            let jsonString = String(data: data, encoding: .utf8)
            object(jsonString)
        } else {
            text("data is nil")
        }
    }
}
