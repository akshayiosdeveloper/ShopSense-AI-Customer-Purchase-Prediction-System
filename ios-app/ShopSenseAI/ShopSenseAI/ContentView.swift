//
//  ContentView.swift
//  ShopSenseAI
//
//  Created by Akshay Kumar on 08/04/26.
//

import SwiftUI

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = PredictViewModel()
    
    @State private var age = ""
    @State private var salary = ""
    @State private var gender = "Male"
    
    // ✅ Modern keyboard control
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        
        ZStack {
            
            VStack(spacing: 20) {
                
                Text("ShopSense AI")
                    .font(.largeTitle)
                    .bold()
                
                Text("Predict customer purchase behavior")
                    .foregroundColor(.gray)
                
                VStack(spacing: 12) {
                    
                    TextField("Age", text: $age)
                        .keyboardType(.numberPad)
                        .focused($isInputFocused)
                    
                    TextField("Salary", text: $salary)
                        .keyboardType(.numberPad)
                        .focused($isInputFocused)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 5)
                
                Picker("Gender", selection: $gender) {
                    Text("Male").tag("Male")
                    Text("Female").tag("Female")
                }
                .pickerStyle(SegmentedPickerStyle())
                
                Button {
                    isInputFocused = false   // ✅ dismiss keyboard
                    viewModel.predict(age: age, salary: salary, gender: gender)
                } label: {
                    Text("Predict")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                
                Text(viewModel.result)
                    .font(.title2)
                    .bold()
                    .foregroundColor(.blue)
                
                Spacer()
            }
            .padding()
            .background(Color(.systemGroupedBackground))
            
            // ✅ Loader overlay
            if viewModel.isLoading {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                
                ProgressView("Predicting...")
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
            }
        }
        
        // ✅ Tap anywhere to dismiss keyboard
        .onTapGesture {
            isInputFocused = false
        }
    }
}
