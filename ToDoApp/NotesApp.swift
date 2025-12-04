//
//  ContentView.swift
//  ToDoApp
//
//  Created by Jitesh  on 04/12/25.
//

import SwiftUI
import SwiftData

struct NotesApp: View {
    
    //used to create CRUD operations
    @Environment(\.modelContext)private var modelContext
    
    @Query private var lists: [Listt]
    
    @State private var title: String = ""
    @State private var isAlertShowing: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(lists, id: \.self) { list in
                    Text(list.title)
                        .font(.title2)
                        .fontWeight(.light)
                        .padding(.vertical,5)
                    
                        .swipeActions{
                            Button("Delete", role: .destructive){
                                modelContext.delete(list)
                            }
                        }
                }
            }
            
            .navigationTitle("MyList")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing) {
                    //Add button action here
                    Button{
                        isAlertShowing.toggle()
                    }label: {
                        Image(systemName: "plus")
                            .imageScale(.large)
                    }
                }
                            }
            
            .alert("Create a new list", isPresented:$isAlertShowing){
                TextField("Enter a List",text:$title)
                
                Button() {
                    modelContext.insert(Listt(title:title))
                title = ""
                    
                }label: {
                    Text("Save")
                    
                }
              .disabled(title.isEmpty)
            }

            .overlay{
                if lists.isEmpty {
                    ContentUnavailableView("Lists is Empty",systemImage: "heart.circle",description: Text("Add a new list to get started"))
                }
            }
        }
        
    }
}
#Preview("Second List") {
    // In-memory container for preview
    do{
        let container = try! ModelContainer(
            for: Listt.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        
        // Seed data into the in-memory context
        let ctx = container.mainContext
        ctx.insert(Listt(title: "Swift Coding Club"))
        ctx.insert(Listt(title: "Good Morning "))
        ctx.insert(Listt(title: "Hello Swift"))
        ctx.insert(Listt(title: "IOS LAB"))
        
        // Present the view with the model container in the environment
        return NotesApp()
            .modelContainer(container)
    }
    //catch {
    //}
}

#Preview("Main List") {
    NotesApp()
//        .modelContainer(container)
}
