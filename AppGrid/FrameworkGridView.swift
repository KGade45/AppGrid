//
//  ContentView.swift
//  AppGrid
//
//  Created by Kaustubh kailas gade on 23/07/25.
//

import SwiftUI


struct FrameworkGridView: View {
    
    @StateObject var viewModel = FrameworkGridViewModel()
    
    let columns: [GridItem] = [GridItem(.flexible()),
                               GridItem(.flexible()),
                               GridItem(.flexible())]
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(MockData.frameworks){ framework in
                        FrameworkTitleView(framework: framework)
                            .onTapGesture {
                                viewModel.selectedFramework = framework
                            }
                    }
                }
                .sheet(isPresented: $viewModel.isShowingDetailedView) {
                    AppDetailView(
                        framework: viewModel.selectedFramework ?? MockData.sampleFramework,
                        isShowingDetailedScreen: $viewModel.isShowingDetailedView)
                }
            }
            .navigationTitle("Apple framworks")
        }
        
        
    }
}

#Preview {
    FrameworkGridView()
}

struct FrameworkTitleView: View {
    var framework: Framework
    var body: some View {
        VStack {
            Image(systemName: framework.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .foregroundStyle(.tint)
            Text(framework.name)
                .font(.title2)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.6)
        }
        .padding()
    }
}
