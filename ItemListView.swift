//  ItemListView.swift
//  DismissFail

import SwiftUI


struct ItemListView: View {
	@Environment(ModelData.self) private var modelData: ModelData
	
	@Binding var showingItemListView: Bool
	
	var body: some View {
		let _ = Self._printChanges()

		VStack {
			Button("Close ItemListView", systemImage: "xmark") {
				showingItemListView = false
			}
			.padding(.bottom, 10)

			Text("Swipe any row, and tap the delete button. The confirmation dialog will appear and remain on-screen until you dismiss it. This is correct.")
				.font(.system(size: 15, weight: .regular))
				.foregroundStyle(Color.secondary)
				.padding(.bottom, 10)

			List {
				if(modelData.standardItems.count > 0) {
					HStack {
						Text("Standard items:")
							.font(.system(size: 20, weight: .semibold))
							.foregroundStyle(Color.primary)

						Spacer()
					}
					ForEach(modelData.standardItems) { item in
						ItemRow(item: item, closeViaDismiss: false)
					}
				}

				if(modelData.archivedItems.count > 0) {
					HStack {
						Text("Archived items:")
							.font(.system(size: 20, weight: .semibold))
							.foregroundStyle(Color.primary)

						Spacer()
					}
					ForEach(modelData.archivedItems) { item in
						ItemRow(item: item, closeViaDismiss: false)
					}
				}
			}
			.id(UUID())
			.listStyle(.plain)
		}
		.padding()
	}
}
