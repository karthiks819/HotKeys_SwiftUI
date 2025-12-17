//
//  HotKeySectionView.swift
//  HotKeys_SwiftUI
//
//  Created by Karthik Solleti on 17/12/25.
//

import SwiftUI

struct HotKeySectionView: View {
    let hotkeyCategoryName: String
    let hotkeyModels: [HotKeyModel]
    let searchQuery: String
    let sectionHeaderFont: Font = .body
    let fontWeight: Font.Weight = .semibold
    let sectionHeader: Color = .red
    var filteredHotkeysModels: [HotKeyModel] {
        if searchQuery.count <= 1 {
            return hotkeyModels
        }
        return hotkeyModels.filter({$0.text.lowercased().contains(searchQuery.lowercased())})
    }
    
    var body: some View {
        if !filteredHotkeysModels.isEmpty {
            Section {
                ForEach(filteredHotkeysModels) { model in
//                    HotkeyRow
//                    Text(model.character + " " + model.text)
                    
                    HotkeyRow(hotKeyModel: model, searchQuery: searchQuery)
                }
            } header: {
                Text(hotkeyCategoryName)
                    .font(sectionHeaderFont)
                    .fontWeight(fontWeight)
                    .foregroundStyle(sectionHeader)
            }

        }
    }
}

#Preview {
    Form  {
        HotKeySectionView(
            hotkeyCategoryName: "Navigation",
            hotkeyModels: [.init(modifiers: [.command], character: "1", text: "Project"),
                           .init(modifiers: [.command], character: "2", text: "Project")],
            searchQuery: ""
        )
    }
}
