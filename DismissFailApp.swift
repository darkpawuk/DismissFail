//  DismissFailApp.swift
//  DismissFail

import SwiftUI


let dataService: DataService = DataService.shared

@main
struct DismissFailApp: App {
	let modelData: ModelData = dataService.modelData
    var body: some Scene {
        WindowGroup {
            MainView()
				.environment(modelData)
				.onAppear {
					modelData.getInitialData()
				}
        }
    }
}
