import SwiftUI

struct AuthenticationIntroView: View {
    let viewModel: AuthenticationIntroViewModel

    var body: some View {
        VStack(spacing: 0) {
            StepHeaderView(step: 2, totalSteps: 6, title: "Autenticación", systemImage: "faceid")

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Antes de comenzar con la prueba de autenticación, te recomendamos:")
                        .font(.title2.bold())

                    VStack(spacing: 0) {
                        recommendationRow(icon: "sun.max.fill", text: "Sitúate en un lugar con buena iluminación")

                        Divider()

                        recommendationRow(icon: "person.fill.viewfinder", text: "Mantén tu rostro centrado en la cámara")
                    }
                    .padding(.horizontal, 16)
                    .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 16))
                }
                .padding()
            }

            Button("Siguiente", action: viewModel.didTapSiguiente)
                .buttonStyle(.primary())
                .padding()
        }
        .background(Color.brandGreenPale)
        .navigationTitle("Autenticación")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.brandGreenPale, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private func recommendationRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(Color.brandGreen)
                .frame(width: 24)
            Text(text)
            Spacer()
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(Color.brandGreen)
        }
        .padding(.vertical, 12)
    }
}
