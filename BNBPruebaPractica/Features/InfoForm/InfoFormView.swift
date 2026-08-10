import SwiftUI

struct InfoFormView: View {
    @Bindable var viewModel: InfoFormViewModel

    var body: some View {
        VStack(spacing: 0) {
            StepHeaderView(
                step: 1,
                totalSteps: 6,
                title: "Información",
                systemImage: "plus",
                iconBackground: Color.brandPurple
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Ingresa tus datos")
                            .font(.title2.bold())
                        Text("¡Únete a nuestra app hoy! Completa los siguientes datos para comenzar a disfrutar de tu Bille.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    VStack(spacing: 0) {
                        ValidatedTextField(
                            title: "Número de celular:",
                            text: $viewModel.celular,
                            placeholder: "Ingresa tu celular",
                            keyboardType: .numberPad,
                            errorMessage: viewModel.celularError,
                            onChange: viewModel.celularChanged
                        )

                        Divider()

                        ValidatedTextField(
                            title: "Número de carnet:",
                            text: $viewModel.carnet,
                            placeholder: "Ingresa tu carnet",
                            keyboardType: .numberPad,
                            errorMessage: viewModel.carnetError,
                            onChange: viewModel.carnetChanged
                        )

                        Divider()

                        ValidatedTextField(
                            title: "Complemento (opcional):",
                            text: $viewModel.complemento,
                            placeholder: "Ej. 1D",
                            errorMessage: viewModel.complementoError,
                            onChange: viewModel.complementoChanged
                        )
                    }
                    .padding(.horizontal, 16)
                    .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 16))
                }
                .padding()
            }
            .scrollDismissesKeyboard(.interactively)

            Button("Siguiente") {
                Task { await viewModel.didTapSiguiente() }
            }
            .buttonStyle(.primary())
            .padding()
        }
        .background(Color.brandGreenPale)
        .navigationTitle("Información")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.brandGreenPale, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .sheet(isPresented: isPresentingLocationPrompt) {
            if let prompt = viewModel.locationPrompt {
                LocationPermissionSheetView(
                    prompt: prompt,
                    isLoading: viewModel.isCheckingPermission,
                    onConfirm: { Task { await viewModel.didConfirmLocationPrompt() } }
                )
            }
        }
    }

    private var isPresentingLocationPrompt: Binding<Bool> {
        Binding(
            get: { viewModel.locationPrompt != nil },
            set: { isPresented in
                guard !isPresented else { return }
                viewModel.didCancelLocationPrompt()
            }
        )
    }
}
