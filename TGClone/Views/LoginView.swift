import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var phoneNumber: String = ""
    @State private var verificationCode: String = ""
    @State private var isCodeSent: Bool = false
    @State private var selectedCountry: String = "Russia (+7)"

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Spacer()

                // Logo
                Image(systemName: "paperplane.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)

                Text("TG Clone")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(isCodeSent ? "Enter the code we sent to\n\(phoneNumber)" : "Enter your phone number")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                if !isCodeSent {
                    VStack(spacing: 16) {
                        // Country picker
                        HStack {
                            Text(selectedCountry)
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)

                        // Phone number field
                        TextField("Phone number", text: $phoneNumber)
                            .keyboardType(.phonePad)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal, 32)
                } else {
                    // Verification code
                    TextField("Code", text: $verificationCode)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.center)
                        .font(.title2)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .padding(.horizontal, 80)
                }

                // Action button
                Button(action: {
                    if isCodeSent {
                        appState.login(phoneNumber: phoneNumber)
                    } else {
                        withAnimation {
                            isCodeSent = true
                        }
                    }
                }) {
                    Text(isCodeSent ? "Sign In" : "Next")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(phoneNumber.isEmpty ? Color.gray : Color.blue)
                        .cornerRadius(10)
                }
                .disabled(phoneNumber.isEmpty)
                .padding(.horizontal, 32)

                Spacer()
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}
