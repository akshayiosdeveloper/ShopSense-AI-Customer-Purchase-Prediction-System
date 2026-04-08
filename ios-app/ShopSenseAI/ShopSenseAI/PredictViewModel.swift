//
//  PredictViewModel.swift
//  ShopSenseAI
//
//  Created by Akshay Kumar on 08/04/26.
//

import Foundation
import Combine

class PredictViewModel: ObservableObject {
    
    @Published var result: String = ""
    @Published var isLoading = false
    
    func predict(age: String, salary: String, gender: String) {
        
        guard let ageInt = Int(age),
              let salaryInt = Int(salary) else {
            result = "Invalid input"
            return
        }
        
        isLoading = true
        
        let url = URL(string: "http://127.0.0.1:8000/predict")!
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "Gender": gender,
            "Age": ageInt,
            "EstimatedSalary": salaryInt
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        URLSession.shared.dataTask(with: request) { data, _, _ in
            
            DispatchQueue.main.async {
                self.isLoading = false
            }
            
            guard let data = data,
                  let response = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let resultText = response["result"] as? String else {
                
                DispatchQueue.main.async {
                    self.result = "Error occurred"
                }
                return
            }
            
            DispatchQueue.main.async {
                self.result = resultText
            }
            
        }.resume()
    }
}
