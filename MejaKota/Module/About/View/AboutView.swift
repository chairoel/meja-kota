import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Image("profilePhoto")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .accessibilityLabel("Foto Chairul Amri")
                Text("Chairul Amri")
                    .font(.title2)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
            .navigationTitle("Tentang")
        }
    }
}
