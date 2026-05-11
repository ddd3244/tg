import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var phoneNumber: String = ""
    @State private var verificationCode: String = ""
    @State private var isCodeSent: Bool = false
    @State private var selectedCountryCode: String = "+7"
    @State private var selectedCountryName: String = "Russia"
    @State private var showCountryPicker: Bool = false
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var contentOffset: CGFloat = 30
    @State private var contentOpacity: Double = 0

    let countries = [
        ("+7", "Russia", "🇷🇺"),
        ("+1", "United States", "🇺🇸"),
        ("+44", "United Kingdom", "🇬🇧"),
        ("+49", "Germany", "🇩🇪"),
        ("+33", "France", "🇫🇷"),
        ("+81", "Japan", "🇯🇵"),
        ("+86", "China", "🇨🇳"),
        ("+380", "Ukraine", "🇺🇦"),
        ("+971", "UAE", "🇦🇪"),
        ("+90", "Turkey", "🇹🇷"),
    ]

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Telegram-style logo
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.42, green: 0.78, blue: 0.97),
                                Color(red: 0.20, green: 0.63, blue: 0.91)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 100, height: 100)
                    .shadow(color: TGColors.primary.opacity(0.3), radius: 20, x: 0, y: 10)

                Image(systemName: "paperplane.fill")
                    .font(.system(size: 44))
                    .foregroundColor(.white)
                    .rotationEffect(.degrees(-2))
                    .offset(x: 2, y: -2)
            }
            .scaleEffect(logoScale)
            .opacity(logoOpacity)
            .padding(.bottom, 24)

            // Title
            VStack(spacing: 8) {
                Text(isCodeSent ? "Enter Code" : "Your Phone")
                    .font(.system(size: 28, weight: .bold))

                Text(isCodeSent ? 
                     "We've sent the code to\n\(selectedCountryCode) \(phoneNumber)" : 
                     "Please confirm your country code\nand enter your phone number.")
                    .font(.system(size: 15))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
            }
            .offset(y: contentOffset)
            .opacity(contentOpacity)
            .padding(.bottom, 32)

            // Input fields
            VStack(spacing: 0) {
                if !isCodeSent {
                    // Country selector
                    Button(action: { showCountryPicker = true }) {
                        HStack {
                            Text("\(countryFlag) \(selectedCountryName)")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                    }

                    Divider().padding(.leading, 16)

                    // Phone number
                    HStack(spacing: 12) {
                        Text(selectedCountryCode)
                            .font(.system(size: 17))
                            .foregroundColor(.primary)
                            .frame(width: 44)

                        Rectangle()
                            .fill(Color(.separator))
                            .frame(width: 0.5, height: 24)

                        TextField("Phone number", text: $phoneNumber)
                            .keyboardType(.phonePad)
                            .font(.system(size: 17))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                } else {
                    // Code input - Telegram style
                    HStack(spacing: 12) {
                        ForEach(0..<5, id: \.self) { index in
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(codeDigitBorderColor(at: index), lineWidth: 1.5)
                                    .frame(width: 48, height: 52)

                                if index < verificationCode.count {
                                    let codeIndex = verificationCode.index(verificationCode.startIndex, offsetBy: index)
                                    Text(String(verificationCode[codeIndex]))
                                        .font(.system(size: 22, weight: .medium))
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                    .overlay {
                        TextField("", text: $verificationCode)
                            .keyboardType(.numberPad)
                            .opacity(0.01)
                            .onChange(of: verificationCode) { newValue in
                                if newValue.count > 5 {
                                    verificationCode = String(newValue.prefix(5))
                                }
                                if newValue.count == 5 {
                                    appState.login(phoneNumber: "\(selectedCountryCode)\(phoneNumber)")
                                }
                            }
                    }
                }
            }
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.separator).opacity(0.5), lineWidth: 0.5)
            )
            .padding(.horizontal, 32)
            .offset(y: contentOffset)
            .opacity(contentOpacity)

            Spacer().frame(height: 24)

            // Action button
            Button(action: {
                if isCodeSent {
                    appState.login(phoneNumber: "\(selectedCountryCode)\(phoneNumber)")
                } else {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        isCodeSent = true
                    }
                }
            }) {
                Text(isCodeSent ? "Next" : "Continue")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(phoneNumber.isEmpty ? Color.gray.opacity(0.4) : TGColors.primary)
                    )
            }
            .disabled(phoneNumber.isEmpty)
            .padding(.horizontal, 32)
            .offset(y: contentOffset)
            .opacity(contentOpacity)

            Spacer()
            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .sheet(isPresented: $showCountryPicker) {
            CountryPickerView(
                countries: countries,
                selectedCode: $selectedCountryCode,
                selectedName: $selectedCountryName
            )
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.1)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                contentOffset = 0
                contentOpacity = 1.0
            }
        }
    }

    private var countryFlag: String {
        countries.first { $0.0 == selectedCountryCode }?.2 ?? "🏳️"
    }

    private func codeDigitBorderColor(at index: Int) -> Color {
        if index < verificationCode.count {
            return TGColors.primary
        } else if index == verificationCode.count {
            return TGColors.primary.opacity(0.5)
        }
        return Color(.separator)
    }
}

struct CountryPickerView: View {
    let countries: [(String, String, String)]
    @Binding var selectedCode: String
    @Binding var selectedName: String
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""

    var filteredCountries: [(String, String, String)] {
        if searchText.isEmpty { return countries }
        return countries.filter { $0.1.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        NavigationView {
            List(filteredCountries, id: \.0) { country in
                Button(action: {
                    selectedCode = country.0
                    selectedName = country.1
                    dismiss()
                }) {
                    HStack {
                        Text(country.2)
                            .font(.title2)
                        Text(country.1)
                            .foregroundColor(.primary)
                        Spacer()
                        Text(country.0)
                            .foregroundColor(.secondary)
                        if country.0 == selectedCode {
                            Image(systemName: "checkmark")
                                .foregroundColor(TGColors.primary)
                        }
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Search")
            .navigationTitle("Country")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
