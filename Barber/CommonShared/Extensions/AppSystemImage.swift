//
//  AppSystemImage.swift
//  Downloader
//
//  Created by Md Mazharul Islam on 19/6/25.
//

import SwiftUI

enum AppSystemImage: String {
  case trash = "trash"
  case play = "play.fill"
  case bookmark = "bookmark.fill"
  case lastPage = "clock"
  case more = "ellipsis.circle"
  var image: Image {
    Image(systemName: rawValue)
  }
}
