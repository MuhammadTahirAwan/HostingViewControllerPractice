//
//  DummyView.swift
//  HostingViewControllerPractice
//
//  Created by Tahir Awan on 02/12/2026.
//

import SwiftUI

struct DummyView: View {
    
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        
        VStack(spacing: 12){
            Text("Hello, I am a Swift UI View!")
            
            
            Button("Dismiss"){
                    
                dismiss()
            }.buttonStyle(.borderedProminent)
            
        }
        
        
    }
}

#Preview {
    DummyView()
}
