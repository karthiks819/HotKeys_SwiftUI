//
//  MainHotKeyView.swift
//  HotKeys_SwiftUI
//
//  Created by Karthik Solleti on 17/12/25.
//

import SwiftUI

struct MainHotKeysView: View {
    @State private var searchText: String = ""
    
    var vm: HotkeyCategoryViewModel = HotkeyCategoryViewModel()
    var body: some View {
        NavigationStack {
            Form {
                List(vm.hotkeyCategoryModels) { hotkeyCategory in
                    HotKeySectionView(
                        hotkeyCategoryName: hotkeyCategory.name,
                        hotkeyModels: hotkeyCategory.hotkeyModels,
                        searchQuery: searchText
                    )
                }
            }
            
            KeySymbolView()
        }
        .navigationTitle("Xcode HotKeys")
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search.....")
        
    }
}

#Preview {
    MainHotKeysView()
}
