//
//  SearchBar.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct SearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundColor(.gray)

            TextField("Buscar filme...", text: $text)
                .foregroundColor(.primary)
                .padding(.vertical, 8)
        }
        .padding(.horizontal)
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

#Preview {
    SearchBar(text: .constant(""))
}
