//
//  AddView.swift
//  TodoList
//
//  Created by Rizki Ramadhan Wira Saputra on 14/09/25.
//

import SwiftUI

struct AddView: View {
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var listViewModel: ListViewModel
    @State var newTodo: String = ""
    @State var alertMessage: String = ""
    @State var showAlert: Bool = false
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Add a todo...", text: $newTodo)
                    .padding(.horizontal)
                    .frame(height: 50)
                    .background(Color(white: 0.9))
                    .cornerRadius(10)
                
                Button(action: addButtonPressed, label: {
                    Text("Add")
                        .foregroundColor(.white)
                        .frame(width: 80, height: 40)
                        .background(Color.accentColor)
                        .cornerRadius(10)
                })
            }
            .padding(14)
        }
        .navigationTitle("Add Todo ✍️")
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertMessage))
        }
    }
    
    func addButtonPressed() {
        if checkTextFieldIsEmpty() {
            listViewModel.addItem(title: newTodo)
            presentationMode.wrappedValue.dismiss()
        }
    }
    
    func checkTextFieldIsEmpty() -> Bool {
        if newTodo.isEmpty {
            alertMessage = "Todo can't be empty!"
            showAlert.toggle()
            return false
        } else if newTodo.count < 3 {
            alertMessage = "Todo must be at least 3 characters!"
            showAlert.toggle()
            return false
        }
        return true
    }
    
}

#Preview {
    NavigationView {
        AddView()
    }
    .environmentObject(ListViewModel())
}
