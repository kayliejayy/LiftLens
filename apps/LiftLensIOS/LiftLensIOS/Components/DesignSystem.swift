import SwiftUI

enum LiftLensTheme {
    static let background = Color(red: 0.96, green: 0.97, blue: 0.95)
    static let surface = Color.white
    static let ink = Color(red: 0.08, green: 0.10, blue: 0.10)
    static let muted = Color(red: 0.38, green: 0.42, blue: 0.40)
    static let accent = Color(red: 0.12, green: 0.47, blue: 0.42)
    static let secondaryAccent = Color(red: 0.82, green: 0.37, blue: 0.23)
    static let line = Color.black.opacity(0.08)
}

struct ScreenBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(LiftLensTheme.background.ignoresSafeArea())
    }
}

extension View {
    func liftLensScreen() -> some View {
        modifier(ScreenBackground())
    }
}

struct SectionHeader: View {
    let eyebrow: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(eyebrow.uppercased())
                .font(.caption.weight(.semibold))
                .foregroundStyle(LiftLensTheme.accent)

            Text(title)
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(LiftLensTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text(subtitle)
                .font(.body)
                .foregroundStyle(LiftLensTheme.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct InfoRow: View {
    let symbol: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.headline)
                .foregroundStyle(LiftLensTheme.accent)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(LiftLensTheme.ink)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(LiftLensTheme.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct LiftLensPanel<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            content
        }
        .padding(18)
        .background(LiftLensTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(LiftLensTheme.line)
        )
    }
}
