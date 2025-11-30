//
//  IGTextFieldModifier.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 4/30/25.
//

import SwiftUI

struct IGTextFieldModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal, 24)
    }
}
