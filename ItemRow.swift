//  ItemRow.swift
//  DismissFail

import SwiftUI


struct ItemRow: View {
	@Environment(\.accessibilityDifferentiateWithoutColor) private var accessibilityDifferentiateWithoutColor

	let item: ItemDetails
	let closeViaDismiss: Bool

	@State private var showDeleteConfirmationDialog: Bool = false

	var body: some View {
		let _ = Self._printChanges()

		GeometryReader { g in
			ZStack {
				RoundedRectangle(cornerRadius: 8)
					.fill(Color.random.opacity(0.1))
					.frame(width: g.size.width - 22, height: 100)
					.shadow(color: Color.black.opacity(0.4), radius: 4, x: 0, y: 0)
					.padding(.horizontal, 11)

				HStack {
					Text(item.name)
						.font(.system(size: 18, weight: .semibold))
						.foregroundStyle(Color.primary)
				}
			}
		}
		.id(item.itemId)
		.frame(height: 100)
		.listRowBackground(Color.white)
		.listRowSeparator(.hidden)

		.swipeActions(edge: .trailing, allowsFullSwipe: false) {
			Button {
				showDeleteConfirmationDialog = true
			} label: {
				Label("", systemImage: "trash")
					.symbolRenderingMode(.palette)
					.labelStyle(.iconOnly)
					.tint(accessibilityDifferentiateWithoutColor ? .black : .red)
					.foregroundStyle(.white)
			}
		}

		.confirmationDialog("Delete Item?", isPresented: $showDeleteConfirmationDialog) {
			Button("Yes, delete the item", role: .destructive) {
				// Delete the item...
				// Close the list if there are no more items...
			}
		} message: {
			Text(String(format: "Are you sure you want to delete the item named '%@'? You cannot undo this.", item.name))
		}
	}
}



extension ShapeStyle where Self == Color {
	static var random: Color {
		Color(
			red: .random(in: 0...1),
			green: .random(in: 0...1),
			blue: .random(in: 0...1)
		)
	}
}
