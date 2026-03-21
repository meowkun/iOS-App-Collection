//
//  ContentView.swift
//  iOS-App-Collection
//
//  Created by Kecheng Tao on 3/17/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isStoryboardExpanded: Bool = false
    @State private var isSwiftUIExpanded: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                // 2. Bind the DisclosureGroup to your state variables
                DisclosureGroup("Storyboard Practice Apps", isExpanded: $isStoryboardExpanded) {
                    ForEach(StoryboardAppInfo.appList) { app in
                        NavigationLink(app.title, value: app)
                    }
                }
                
                DisclosureGroup("Regular SwiftUI Apps", isExpanded: $isSwiftUIExpanded) {
                    VStack {
                        Image(systemName: "globe")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        Text("Hello, world!")
                    }
                    .padding()
                }
            }
            .listStyle(.sidebar)
            .navigationTitle("iOS App Collection")
            .navigationDestination(for: StoryboardAppInfo.self) { app in
                StoryboardViewWrapper(appInfo: app)
            }
        }
    }
}

#Preview {
    ContentView()
}
