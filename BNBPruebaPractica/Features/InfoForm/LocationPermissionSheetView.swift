import SwiftUI

struct LocationPermissionSheetView: View {
    let prompt: InfoFormViewModel.LocationPrompt
    let isLoading: Bool
    let onConfirm: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.black.opacity(0.75))
                .frame(width: 72, height: 72)
                .background(Color.yellow, in: Circle())

            Text(title)
                .font(.title3.bold())
                .multilineTextAlignment(.center)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button(action: onConfirm) {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    Text(confirmTitle)
                }
            }
            .buttonStyle(.primary())
            .disabled(isLoading)
        }
        .padding(32)
        .presentationDetents([.medium])
    }

    private var title: String {
        switch prompt {
        case .requestPermission: "Activa tu ubicación"
        case .settingsRequired: "Habilita la ubicación"
        }
    }

    private var message: String {
        switch prompt {
        case .requestPermission:
            "Para continuar con la creación de tu Bille, es necesario que actives la ubicación en tu dispositivo."
        case .settingsRequired:
            "El permiso de ubicación está deshabilitado. Actívalo desde Configuración para continuar."
        }
    }

    private var confirmTitle: String {
        switch prompt {
        case .requestPermission: "Continuar"
        case .settingsRequired: "Ir a Configuración"
        }
    }
}
