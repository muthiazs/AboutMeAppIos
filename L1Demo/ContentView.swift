//
//  ContentView.swift
//  L1Demo
//
//  Created by Mac on 27/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            // Foto Profil
            Image("profile") // ganti dengan nama file foto di asset
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 120, height: 120)
                .clipShape(Circle())
                .shadow(radius: 5)

            // Nama & Role
            Text("Muthia Zhafira")
                .font(.title)
                .fontWeight(.bold)

            Text("Informatics Student | iOS Learner")
                .font(.subheadline)
                .foregroundColor(.gray)

            Divider()

            // About Me
            VStack(alignment: .leading, spacing: 10) {
                Text("👋 Hai! Aku lagi belajar SwiftUI.")
                Text("Aku suka explore hal baru di programming dan ingin bikin app yang bermanfaat!")
            }
            .padding(.horizontal)

            // Hobbies / Interests
            HStack(spacing: 30) {
                VStack {
                    Text("👩🏻‍💻")
                    Text("code")
                        .font(.caption)
                }
                VStack {
                    Text("🍽️")
                    Text("eat")
                        .font(.caption)
                }
                VStack {
                    Text("🎥")
                    Text("vlog")
                        .font(.caption)
                }
            }

            Spacer()

            // Contact Button
            Button(action: {
                // Aksi ke link IG atau email
                if let url = URL(string: "https://instagram.com/muthiaaazs") {
                    UIApplication.shared.open(url)
                }
            }) {
                Text("✨ Find me on Instagram ✨")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
}


#Preview {
    ContentView()
}
