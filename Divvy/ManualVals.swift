//
//  ManualVals.swift
//  Divvy
//
//  Created by Loc Vu on 2/16/26.
//

import Foundation
import SwiftUI

struct ManualVals: View {
    @State private var items = [Item]()
    @State private var taxPercentage = ""
    @State private var tipPercentage = ""

    var subtotal: Double {
        items.reduce(0) { $0 + (Double($1.cost) ?? 0) }
    }
    
    var tipAmount: Double {
        let tipPercent = Double(tipPercentage) ?? 0
        return subtotal * (tipPercent / 100)
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Items")) {
                    ForEach(items.indices, id: \.self) { index in
                        HStack {
                            TextField("Item", text: $items[index].name)
                            TextField("Cost", text: $items[index].cost)
                                .keyboardType(.decimalPad)
                        }
                    }
                    Button("Add Item") {
                        self.items.append(Item(name: "", cost: ""))
                    }
                }
                
                Section(header: Text("Tax and Tip")) {
                    TextField("Tax Percentage", text: $taxPercentage)
                        .keyboardType(.decimalPad)
                    TextField("Tip Percentage", text: $tipPercentage)
                        .keyboardType(.decimalPad)
                }
                
                Section(header: Text("Subtotal")) {
                    Text("Subtotal: $\(String(format: "%.2f", subtotal))")
                }
                
                Section(header: Text("Tip Amount")) {
                    Text("Tip Amount: $\(String(format: "%.2f", tipAmount))")
                }
                
                Section(header: Text("Results")) {
                    ForEach(items.indices, id: \.self) { index in
                        let cost = Double(items[index].cost) ?? 0
                        let totalCost = subtotal
                        let tax = (Double(taxPercentage) ?? 0) / 100 * totalCost
                        let tip = (Double(tipPercentage) ?? 0) / 100 * totalCost
                        
                        let individualShare = totalCost == 0 ? 0 : (tax + tip + totalCost) * (cost / totalCost)
                        
                        Text("\(items[index].name): \(String(format: "%.2f", individualShare))")
                    }
                }
            }
            .navigationBarTitle("Manual Values", displayMode: .inline)
        }
    }
    
    struct Item {
        var name: String
        var cost: String
    }
}

