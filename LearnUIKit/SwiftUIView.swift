//
//  SwiftUIView.swift
//  LearnUIKit
//
//  Created by Ramdan on 18/09/25.
//

import SwiftUI


struct SwiftUIView: View {
    var body: some View {
        TableViewControllerRepresentable()
            .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    SwiftUIView()
}
