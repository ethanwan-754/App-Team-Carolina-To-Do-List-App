import SwiftUI

struct EditSheet: View {
    // TODO: Add title binding
    @Binding var title: String
    @Binding var selectedColor: Color
    
    var body: some View {
        VStack(spacing: 20) {
                // TODO: Add list.bullet.circle.fill icon and TextField
            Image(systemName: "list.bullet.circle.fill")
                .resizable()
                .frame(width: 30, height: 30)
            
               
                TextField ("Enter Title", text: $title)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
            
                
            
               
          
            
            ColorChooser(selectedColor: $selectedColor)
            
            Spacer()
        }
        .foregroundStyle(selectedColor)
        .padding()
    }
}

struct EditSheet_Previews: PreviewProvider {
    @State static var selectedColor = Color.red
    @State static var title: String = "Reminders"
    static var previews: some View {
        EditSheet(title: $title, selectedColor: $selectedColor)
            .preferredColorScheme(.dark)
    }
}
