//
//  Color.swift
//  Downloader
//
//  Created by Md Mazharul Islam on 19/6/25.
//

import SwiftUI

extension LinearGradient {
  //  static let primaryGradient = LinearGradient(
  //    colors: [Color.pink, Color.orange],
  //    startPoint: .topLeading,
  //    endPoint: .bottomTrailing
  //  )
  //  static let primaryGradientBg = LinearGradient(
  //    colors: [Color.pink.opacity(0.8), Color.orange.opacity(0.8)],
  //    startPoint: .topLeading,
  //    endPoint: .bottomTrailing
  //  )
  static let primaryGradient = LinearGradient(
    colors: [Color.pink, Color.orange],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
  )
  static let primaryGradientBg = LinearGradient(
    gradient: Gradient(colors: [
      Color(red: 0.2, green: 0.2, blue: 0.3),
      Color(red: 0.1, green: 0.1, blue: 0.15)
    ]),
    startPoint: .topLeading,
    endPoint: .bottomTrailing
  )
}
extension Color {
  static let secondaryTextColor = Color("SecondaryTextColor")
  static let secondaryBackgroundColor = Color("SecondaryBackgroundColor")
  static let primaryTextColor = Color("PrimaryTextColor")
  static let appPrimaryColor = Color("AppPrimaryColor")
  static let primaryBackgroundColor = Color("PrimaryBackgroundColor")
  static let errorColor = Color("ErrorColor")
  static let borderColor = Color("BorderColor")
}
