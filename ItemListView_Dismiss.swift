//  ItemListView_Dismiss.swift
//  DismissFail

import SwiftUI


struct ItemListView_Dismiss: View {
	@Environment(ModelData.self) private var modelData: ModelData
	@Environment(\.dismiss) private var dismiss

	var body: some View {
		let _ = Self._printChanges()

		VStack {
			Button("Dismiss ItemListView", systemImage: "xmark") {
				dismiss()
			}
			.padding(.bottom, 10)

			Text("Swipe any row, and tap the delete button. The confirmation dialog will appear, then disappear because the list is refreshed because ItemListView_Dismiss's `_dismiss` value changed. The rows change colour to indicate they're being refreshed.")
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
						ItemRow(item: item, closeViaDismiss: true)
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
						ItemRow(item: item, closeViaDismiss: true)
					}
				}
			}
			.id(UUID())
			.listStyle(.plain)
		}
		.padding()
	}
}
