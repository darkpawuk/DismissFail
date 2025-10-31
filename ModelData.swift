//  ModelData.swift
//  DismissFail

import Foundation
import SwiftUI


@Observable
class ModelData {
	var availableItems:		[ItemDetails]
	var standardItems:		[ItemDetails]
	var archivedItems:		[ItemDetails]

	init() {
		availableItems		= []
		standardItems		= []
		archivedItems		= []
	}

	func getInitialData() {
		availableItems		= ItemDetails.testItems
		standardItems.append(contentsOf: availableItems.filter { !$0.archived })
		archivedItems.append(contentsOf: availableItems.filter { $0.archived })
	}
}
