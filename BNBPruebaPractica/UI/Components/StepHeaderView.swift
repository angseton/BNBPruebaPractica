import SwiftUI

struct StepHeaderView: View {
    let step: Int
    let totalSteps: Int
    let title: String
    let systemImage: String
    var iconBackground: Color = .white.opacity(0.2)

    @State private var animatedStep: Double = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(iconBackground, in: Circle())

                VStack(alignment: .leading, spacing: 2) {
                    Text("PASO \(step) / \(totalSteps)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.8))
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.white)
                }
            }

            ProgressView(value: animatedStep, total: Double(totalSteps))
                .tint(.white)
        }
        .padding()
        .background(Color.brandGreenDark)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .onAppear {
            animatedStep = Double(max(step - 1, 0))
            withAnimation(.easeOut(duration: 0.6)) {
                animatedStep = Double(step)
            }
        }
    }
}
