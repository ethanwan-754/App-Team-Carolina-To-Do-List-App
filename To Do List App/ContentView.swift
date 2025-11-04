//
//  ContentView.swift
//  To Do List App
//
//  Created by Ethan Wan on 11/3/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isEditing: Bool = false
    // TODO: Add an @State property to hold a RemindersPage struct
    @State private var page: RemindersPage = RemindersPage(
        title: "To Do List Tasks",
        items: [
            Reminder(title: "Finish Homework"),
            Reminder(title: "Take out the trash"),
            Reminder(title: "Workout"),
            Reminder(title: "Wash the dishes")
            
        ],
        color: .blue
        
    )
  
    var body: some View {
      
            
            VStack {
                // TODO: Add header view
                HStack {
                    Text(page.title)
                        .font(.largeTitle)
                        .foregroundColor(page.color)
                        .bold()
                }
                List {
                    // TODO: Loop through the page's reminders using ForEach
                    ForEach($page.items) { $reminder in
                        HStack {
                            
                            Button(action: {
                                reminder.isCompleted.toggle()
                            }) {
                                Image(systemName: reminder.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(page.color)
                            }
                            TextField("Enter Task Name", text: $reminder.title)
                            
                        }
                        
                        
                    }
                    .onDelete { indexSet in
                        page.items.remove(atOffsets: indexSet)
                    }
                    
                    
                }
                .listStyle(.plain)
                .frame(maxHeight: .infinity)
                
                // TODO: Add footer view
                HStack {
                    Button {
                        isEditing = true
                    }
                label:
                    {
                        Image(systemName: "pencil.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(page.color)
                          
                    }
                    .padding()
                    Spacer()
                    Button {
                        page.items.append(Reminder(title: ""))
                    }
                label:
                    {
                        Image(systemName: "plus.circle")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(page.color)
                        
                    }
                }
                
                .padding()
                .sheet(isPresented: $isEditing) {
                    // TODO: Add remaining binding
                    EditSheet(title: $page.title, selectedColor: $page.color)
                }
            }
            
        }
    
}
#Preview {
    ContentView()
}
