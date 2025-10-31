//  ItemDetails.swift
//  DismissFail

import SwiftUI


struct ItemDetails: Identifiable, Hashable, Equatable {
	public let id:			UUID = UUID()	// Unique
	public var itemId:		String			// Unique
	public var name:		String
	public var archived:	Bool


	init(itemId: String, name: String, archived: Bool) {
		self.itemId = itemId
		self.name = name
		self.archived = archived
	}

	static let blankItem = ItemDetails(
		itemId: "",
		name: "",
		archived: false
	)

	static let testItems: [ItemDetails] = [
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 0", archived: false),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 1", archived: true),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 2", archived: false),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 3", archived: false),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 4", archived: true),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 5", archived: true),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 6", archived: false),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 7", archived: false),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 8", archived: true),
		ItemDetails(itemId: UUID().uuidString, name: "Test Item 9", archived: false)
	]
}


func ==(lhs: ItemDetails, rhs: ItemDetails) -> Bool {
	lhs.name == rhs.name
}
