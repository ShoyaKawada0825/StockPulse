//
//  ContentView.swift
//  StockPulse
//
//  Created by 河田翔也 on 2026/01/19.
//

import SwiftUI
import SwiftyUserDefaults

struct ContentView: View {
    @AppStorage("usename") var name: String = ""
    @AppStorage("updateCount") var updateCount: Int = 0
    let defauleString = AppString.topDisplayText
    var body: some View {
        VStack {
            Image(R.image.image1)
                .resizable()
                .scaledToFit()
            Form {
                Section(header: Text(defauleString.textFieldTitle)) {
                    TextField(defauleString.placeholderText, text: $name)
                    Button(defauleString.saveButtonTitle) {
                        Defaults[\.username] = name
                        updateCount += 1
                        print(name)
                    }
                    .foregroundStyle(.blue)
                }
                Section(header: Text("現在使用中の名前")) {
                    Text(Defaults[\.username] ?? "")
                    Text("更新回数：  \(updateCount)回")
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

extension DefaultsKeys {
    var username: DefaultsKey<String?> {
        .init("username")
    }
    var updateCount: DefaultsKey<Int> {
        .init("updateCount", defaultValue: 0)
    }
}
