//  DataService.swift
//  DismissFail

import Foundation
import SwiftUI


final class DataService {
	static let shared = DataService()

	private init() {}

	// Observable data:
	@State var modelData: ModelData = ModelData()
}
