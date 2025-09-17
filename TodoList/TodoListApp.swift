//
//  TodoListApp.swift
//  TodoList
//
//  Created by Rizki Ramadhan Wira Saputra on 14/09/25.
//

import SwiftUI

/*
 MVVM Architecture
 
 Model = Data
 View = UI
 ViewModel = Mengelola data untuk UI
 
 */

@main
struct TodoListApp: App {
    
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .environmentObject(listViewModel)
        }
    }
}
