//
//  DiceView.swift
//  iOS-App-Collection
//
//  Created by Kecheng Tao on 3/20/26.
//

import Foundation
import SwiftUI

struct StoryboardAppInfo: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let name: AppName
}

enum AppName: String {
    case practice = "PracticeMain"
    case dice = "DiceMain"
}

extension StoryboardAppInfo {
   static let appList: [StoryboardAppInfo] = [
        StoryboardAppInfo(
            title: "01. Practice",
            name: AppName.practice
        ),
        StoryboardAppInfo(
            title: "02. Dice",
            name: AppName.dice
        )
   ]
}

struct StoryboardViewWrapper: UIViewControllerRepresentable {
    let appInfo: StoryboardAppInfo

    init(appInfo: StoryboardAppInfo) {
        self.appInfo = appInfo
    }

    func makeUIViewController(context: Context) -> UIViewController {
        let storyboard = UIStoryboard(name: appInfo.name.rawValue, bundle: nil)
        return storyboard.instantiateInitialViewController() ?? UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
