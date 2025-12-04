//
//  ToDoAppApp.swift
//  ToDoApp
//
//  Created by Jitesh  on 04/12/25.
//

import SwiftUI
import SwiftData

@main
struct ToDoAppApp: App {
    var body: some Scene {
        WindowGroup {
            NotesApp()
                .modelContainer(for: Listt.self)
        }
    }
}
