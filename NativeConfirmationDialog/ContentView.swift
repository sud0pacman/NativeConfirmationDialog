//
//  ContentView.swift
//  NativeConfirmationDialog
//
//  Created by Muhammad on 03/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showConfirmationDialog: Bool = false
    
    var body: some View {
        VStack {
            Button("Akkauntdan chiqish") {
                showConfirmationDialog = true
            }
        }
        .confirmationDialog(
            "Harakatni tasdiqlash",
            isPresented: $showConfirmationDialog,
            titleVisibility: .visible) {
                Button("Chiqish", role: .destructive) {
                    
                }
            } message: {
                Text("Hisobingizdan chiqishni xohlaysizmi?")
            }
    }
}

#Preview {
    ContentView()
}
