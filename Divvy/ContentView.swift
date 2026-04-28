//
//  ContentView.swift
//  Divvy
//
//  Created by Loc Vu on 2/16/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showScanner = false
    @State private var scannedImages: [UIImage] = []
    
    var body: some View {
        NavigationView {
            VStack(spacing: 25) {
                Spacer()
                
                Text("Divvy")
                    .font(.title)
                    .bold()
                
                Spacer()
                
                NavigationLink(destination: ImportReceiptView()) {
                    CustomButton(title: "Import a Receipt")
                        .cornerRadius(20)
                }
                .buttonStyle(.plain)
                
                NavigationLink(destination: ManualVals()) {
                    CustomButton(title: "Manual Entry")
                        .cornerRadius(20)
                }
                
                //                NavigationLink(destination: TakePhotoView()) {
                CustomButton(title: "Take Photo")
                    .cornerRadius(20)
                    .sheet(isPresented: $showScanner) {
                        DocumentScanner { scan in
                            for i in 0..<scan.pageCount {
                                scannedImages.append(scan.imageOfPage(at: i))
                            }
                            showScanner = false
                        }
                    }
                //                }
            }
            .padding()
        }
    }
}

struct CustomButton: View {
    var title: String
    
    var body: some View {
        HStack {
            Spacer()
            Text(title)
                .font(.title2)
                .bold()
            Spacer()
        }
        .frame(width: .infinity, height: 50)
        .padding()
        .foregroundColor(.blue)
        .cornerRadius(10)
        .border(/*@START_MENU_TOKEN@*/Color.black/*@END_MENU_TOKEN@*/, width: 2)
        .safeAreaPadding(.horizontal)
    }
}


#Preview {
    ContentView()
}
