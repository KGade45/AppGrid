//
//  Button.swift
//  AppGrid
//
//  Created by Kaustubh kailas gade on 24/07/25.
//

import SwiftUI

struct ButtonView: View {
    var title: String
    
    var body: some View {
        Text(title)
            .frame(width: 280, height: 40)
            .background(Color.blue)
            .foregroundColor(.white)
            .font(.system(size: 20, weight: .bold))
            .cornerRadius(10)
        
    }
}

