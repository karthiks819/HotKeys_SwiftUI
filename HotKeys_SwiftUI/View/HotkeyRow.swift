//
//  HotkeyRow.swift
//  HotKeys_SwiftUI
//
//  Created by Karthik Solleti on 17/12/25.
//

import SwiftUI

struct HotkeyRow: View {
    let hotKeyModel: HotKeyModel
    let searchQuery: String
    
    
    
    let font: Font = .body
    let fontSecondary: Font = .headline
    let fontWeight: Font.Weight = .regular
    
    var charFound: Bool {
      return  searchQuery.count == 1 && hotKeyModel.character.lowercased() == searchQuery.lowercased()
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                if charFound {
                    Text("🔵")
                        .font(font)
                }
                Text(hotKeyModel.description)
                    .font(font)
                    .fontWeight(.semibold)
            }
            
            Text(hotKeyModel.text.capitalized)
                .foregroundStyle(.secondary)
                .font(fontSecondary)
        }
        .foregroundStyle(charFound ? .blue : .black)
    }
}

#Preview {
    HotkeyRow(hotKeyModel: HotKeyModel(modifiers: [.command], character: "b", text: "build"), searchQuery: "b")
    
    HotkeyRow(hotKeyModel: HotKeyModel(modifiers: [.command], character: "b", text: "build"), searchQuery: "r")
}
