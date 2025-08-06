//
//  AppDetailView.swift
//  AppGrid
//
//  Created by Kaustubh kailas gade on 23/07/25.
//

import SwiftUI

struct AppDetailView: View {
    var framework: Framework
    @Binding var isShowingDetailedScreen: Bool
    @State private var isShowingSafariView: Bool = false
    
    var body: some View {

        VStack {
            HStack {
                Spacer()
                Button {
                    isShowingDetailedScreen = false
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(Color.primary)
                        .imageScale(.large)
                }
                .padding()
            }
            Spacer()

            FrameworkTitleView(framework: framework)
            Text(framework.description)
                .multilineTextAlignment(.leading)
                .padding()
            Spacer()
            Button {
                isShowingSafariView = true
            } label: {
                ButtonView(title: "Learn more")
            }
            .padding(20)
        }
        .sheet(isPresented: $isShowingSafariView, content: {
            SafariView(url: URL(string: framework.urlString)!)
        })
            
    }
}
