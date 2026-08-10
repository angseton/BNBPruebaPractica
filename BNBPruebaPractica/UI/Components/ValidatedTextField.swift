import SwiftUI

struct ValidatedTextField: View {
    let title: String
    @Binding var text: String
    var placeholder: String = ""
    var keyboardType: UIKeyboardType = .default
    let errorMessage: String?
    let onChange: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .foregroundStyle(.secondary)

                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
                    .multilineTextAlignment(.trailing)
                    .onChange(of: text) { _, newValue in onChange(newValue) }
            }
            .padding(.vertical, 12)

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
    }
}
