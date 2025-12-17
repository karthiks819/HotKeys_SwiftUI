//
//  HotKeyModel.swift
//  HotKeys_SwiftUI
//
//  Created by Karthik Solleti on 17/12/25.
//

import Foundation

struct HotKeyModel: Identifiable {
    let id = UUID()
    
    let modifiers: [Modifier]
    let character: String
    
    /// Describing about the hot key
    let text: String
    
    var description: String {
        var result = ""
        for modifier in modifiers {
            result += modifier.rawValue
        }
        result += "\(character.capitalized)"
        return result
    }
}
