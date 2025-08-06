//
//  FrameworkViewModel.swift
//  AppGrid
//
//  Created by Kaustubh kailas gade on 24/07/25.
//

import Foundation

final class FrameworkGridViewModel: ObservableObject {
    
    var selectedFramework: Framework? {
        didSet {
            isShowingDetailedView = true
        }
    }
    @Published var isShowingDetailedView: Bool = false
}
