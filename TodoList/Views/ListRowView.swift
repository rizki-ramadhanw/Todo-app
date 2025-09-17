//
//  ListRowView.swift
//  TodoList
//
//  Created by Rizki Ramadhan Wira Saputra on 14/09/25.
//

import SwiftUI

struct ListRowView: View {
    
    let item: ItemModel
    
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor(item.isCompleted ? .green : .red)
            
            Text(item.title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical, 8)
        .listRowSeparator(.visible, edges: .all)
    }
}

#Preview {
    
    let item1 = ItemModel(title: "Buy milk", isCompleted: true)
    let item2 = ItemModel(title: "Watch a movie", isCompleted: false)
    
    Group {
        ListRowView(item: item1)
        ListRowView(item: item2)
    }
}
