//
//  StringFile.swift
//  StockPulse
//
//  Created by 河田翔也 on 2026/01/20.
//

import Foundation

struct AppString {
    let textFieldTitle: String
    let placeholderText: String
    let saveButtonTitle: String
}

extension AppString {
    static let topDisplayText = AppString(
        textFieldTitle: "名前を決めよう！",
        placeholderText: "名前",
        saveButtonTitle: "これで決定する"
    )
}
