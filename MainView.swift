//  MainView.swift
//  DismissFail

import SwiftUI


struct MainView: View {
	@Environment(ModelData.self) private var modelData: ModelData

	@State private var showingItemListView: Bool = false
	@State private var showingItemListView_Dismiss: Bool = false

    var body: some View {
        VStack {
			Spacer()
			Button("Show ItemListView", systemImage: "list.dash.header.rectangle") {
				showingItemListView = true
			}
			Spacer()
			Button("Show ItemListView_Dismiss", systemImage: "list.dash.header.rectangle") {
				showingItemListView_Dismiss = true
			}
			Spacer()
        }
        .padding()

		.sheet(isPresented: $showingItemListView) {
			ItemListView(showingItemListView: $showingItemListView)
		}

		.sheet(isPresented: $showingItemListView_Dismiss) {
			ItemListView_Dismiss()
		}
    }
}

#Preview {
	MainView()
}
