//
//  ContentView.swift
//  Mayas Project
//
//  Created by Maya Ody-Ajike on 8/19/25.
//
import SwiftUI

struct ContentView: View {
    @State private var backgroundColor = Color.white // state variable to hold bg color
    
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea() // makes bg fill entire screen
            
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
                
                Label("Maya Ody-Ajike", systemImage: "person.circle")
                Label("Fisk University", systemImage: "graduationcap.circle")
                Label("Software Engineer", systemImage: "graduationcap.circle")
                
                Button("Change Background Color") {
                    backgroundColor = randomColor()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding()
        }
    }
    
    // function to generate random colors
    func randomColor() -> Color {
        let red = Double.random(in: 0...1)
        let green = Double.random(in: 0...1)
        let blue = Double.random(in: 0...1)
        
        return Color(red: red, green: green, blue: blue, opacity: 0.5)
    }
}


#Preview {
    ContentView()
}
