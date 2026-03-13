//
//  ContentView.swift
//  HumanBeing
//
//  Created by 反町文雄 on 2026/03/12.
//

import SwiftUI

struct ContentView: View {
    @State private var name: String = ""
    @State private var birthDate: Date = Calendar.current.date(from: DateComponents(year: 1990, month: 1, day: 1)) ?? Date()
    
    // 表示用
    @State private var age: Int?
    @State private var daysLived: Int?
    @State private var daysLeft: Int?
    
    // 仮の寿命 (80歳)
    private let lifeSpanYears: Int = 80
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("入力")) {
                    TextField("名前を入力", text: $name)
                        .textInputAutocapitalization(.none)
                    DatePicker("生年月日", selection: $birthDate, displayedComponents: .date)
                }
                
                Section {
                    Button("計算") {
                        calculate()
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
                
                if let age,
                   let daysLived,
                   let daysLeft {
                    Section(header: Text("結果")) {
                        HStack {
                            Text("名前")
                            Spacer()
                            Text(name)
                        }
                        HStack {
                            Text("生年月日")
                            Spacer()
                            Text(formatDate(birthDate))
                        }
                        HStack {
                            Text("年齢")
                            Spacer()
                            Text("\(age) 歳")
                        }
                        HStack {
                            Text("今日までの日数")
                            Spacer()
                            Text("\(daysLived) 日")
                        }
                        HStack {
                            Text("寿命までの日数")
                            Spacer()
                            Text(daysLeft >= 0 ? "\(daysLeft) 日" : "寿命を超えています")
                        }
                    }
                }
            }
            .navigationTitle("寿命カウンター")
        }
    }
    
    // 計算
    private func calculate() {
        let today = Date()
        let calendar = Calendar.current
        
        // 満年齢
        let ageComponents = calendar.dateComponents([.year], from: birthDate, to: today)
        let ageYears = ageComponents.year ?? 0
        
        // 生まれてから今日までの日数
        let days = calendar.dateComponents([.day], from: birthDate, to: today).day ?? 0
        
        // 想定寿命の日付
        if let lifeEndDate = calendar.date(byAdding: .year, value: lifeSpanYears, to: birthDate) {
            let daysLeftComp = calendar.dateComponents([.day], from: today, to: lifeEndDate)
            let left = daysLeftComp.day ?? 0
            
            self.age = ageYears
            self.daysLived = days
            self.daysLeft = left
        } else {
            self.age = nil
            self.daysLived = nil
            self.daysLeft = nil
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

#Preview {
    ContentView()
}
