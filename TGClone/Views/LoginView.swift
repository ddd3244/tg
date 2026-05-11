import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var phoneNumber: String = ""
    @State private var verificationCode: String = ""
    @State private var isCodeSent: Bool = false
    @State private var selectedCountryCode: String = "+7"
    @State private var selectedCountryName: String = "Russia"
    @State private var showCountryPicker: Bool = false
    @State private var logoOpacity: Double = 0
    @State private var contentOpacity: Double = 0

    let countries = [
        ("+7", "Russia"),
        ("+1", "United States"),
        ("+44", "United Kingdom"),
        ("+49", "Germany"),
        ("+33", "France"),
        ("+81", "Japan"),
        ("+86", "China"),
        ("+380", "Ukraine"),
        ("+971", "UAE"),
        ("+90", "Turkey"),
    ]

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Geometric logo mark
            ZStack {
                RoundedRectangle(cornerRadius: TGColors.Radius.card)
                    .fill(TGColors.deepBlack)
                    .frame(width: 80, height: 80)

                Image(systemName: "paperplane.fill")
                    .font(.system(size: 36, weight: .light))
                    .foregroundColor(TGColors.canvasWhite)
                    .rotationEffect(.degrees(-2))
            }
            .opacity(logoOpacity)
            .padding(.bottom, TGColors.Spacing.xxl)

            // Title
            VStack(spacing: TGColors.Spacing.sm) {
                Text(isCodeSent ? "Verification" : "Sign In")
                    .font(.system(size: 32, weight: .semibold))
                    .tracking(-1.2)
                    .foregroundColor(TGColors.deepBlack)

                Text(isCodeSent ?
                     "Enter the code sent to \(selectedCountryCode) \(phoneNumber)" :
                     "Confirm your country code and enter your phone number")
                    .font(TGColors.Font.body)
                    .foregroundColor(TGColors.midtoneGray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
            }
            .opacity(contentOpacity)
            .padding(.bottom, TGColors.Spacing.xxxl)

            // Input card
            VStack(spacing: 0) {
                if !isCodeSent {
                    // Country selector
                    Button(action: { showCountryPicker = true }) {
                        HStack {
                            Text(selectedCountryName)
                                .font(TGColors.Font.body)
                                .foregroundColor(TGColors.textPrimary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(TGColors.midtoneGray)
                        }
                        .padding(.horizontal, TGColors.Spacing.lg)
                        .padding(.vertical, TGColors.Spacing.md)
                    }

                    Rectangle()
                        .fill(TGColors.border)
                        .frame(height: 1)
                        .padding(.leading, TGColors.Spacing.lg)

                    // Phone number input
                    HStack(spacing: TGColors.Spacing.md) {
                        Text(selectedCountryCode)
                            .font(TGColors.Font.bodyMedium)
                            .foregroundColor(TGColors.textPrimary)
                            .frame(width: 40)

                        Rectangle()
                            .fill(TGColors.border)
                            .frame(width: 1, height: 20)

                        TextField("Phone number", text: $phoneNumber)
                            .keyboardType(.phonePad)
                            .font(TGColors.Font.body)
                    }
                    .padding(.horizontal, TGColors.Spacing.lg)
                    .padding(.vertical, TGColors.Spacing.md)
                } else {
                    // Code input cells
                    HStack(spacing: TGColors.Spacing.sm) {
                        ForEach(0..<5, id: \.self) { index in
                            ZStack {
                                RoundedRectangle(cornerRadius: TGColors.Radius.input)
                                    .stroke(
                                        index < verificationCode.count ? TGColors.deepBlack : TGColors.border,
                                        lineWidth: 1
                                    )
                                    .frame(width: 48, height: 52)
                                    .background(
                                        RoundedRectangle(cornerRadius: TGColors.Radius.input)
                                            .fill(TGColors.canvasWhite)
                                    )

                                if index < verificationCode.count {
                                    let codeIndex = verificationCode.index(verificationCode.startIndex, offsetBy: index)
                                    Text(String(verificationCode[codeIndex]))
                                        .font(.system(size: 20, weight: .medium))
                                        .foregroundColor(TGColors.deepBlack)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, TGColors.Spacing.lg)
                    .padding(.vertical, TGColors.Spacing.lg)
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
            .background(TGColors.canvasWhite)
            .clipShape(RoundedRectangle(cornerRadius: TGColors.Radius.card))
            .overlay(
                RoundedRectangle(cornerRadius: TGColors.Radius.card)
                    .stroke(TGColors.border, lineWidth: 1)
            )
            .padding(.horizontal, TGColors.Spacing.xxxl)
            .opacity(contentOpacity)

            Spacer().frame(height: TGColors.Spacing.xl)

            // Primary action button
            Button(action: {
                if isCodeSent {
                    appState.login(phoneNumber: "\(selectedCountryCode)\(phoneNumber)")
                } else {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        isCodeSent = true
                    }
                }
            }) {
                Text(isCodeSent ? "Verify" : "Continue")
                    .font(TGColors.Font.bodyMedium)
                    .foregroundColor(TGColors.canvasWhite)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: TGColors.Radius.button)
                            .fill(phoneNumber.isEmpty ? TGColors.midtoneGray : TGColors.deepBlack)
                    )
            }
            .disabled(phoneNumber.isEmpty)
            .padding(.horizontal, TGColors.Spacing.xxxl)
            .opacity(contentOpacity)

            Spacer()
            Spacer()
        }
        .background(TGColors.canvasWhite)
        .sheet(isPresented: $showCountryPicker) {
            MonoCountryPicker(
                countries: countries,
                selectedCode: $selectedCountryCode,
                selectedName: $selectedCountryName
            )
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
                logoOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.4).delay(0.3)) {
                contentOpacity = 1.0
            }
        }
    }
}

// MARK: - Country Picker
struct MonoCountryPicker: View {
    let countries: [(String, String)]
    @Binding var selectedCode: String
    @Binding var selectedName: String
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""

    var filteredCountries: [(String, String)] {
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
                        Text(country.1)
                            .font(TGColors.Font.body)
                            .foregroundColor(TGColors.textPrimary)
                        Spacer()
                        Text(country.0)
                            .font(TGColors.Font.mono)
                            .foregroundColor(TGColors.midtoneGray)
                        if country.0 == selectedCode {
                            Image(systemName: "checkmark")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(TGColors.deepBlack)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .searchable(text: $searchText, prompt: "Search")
            .navigationTitle("Country")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                        .font(TGColors.Font.body)
                        .foregroundColor(TGColors.textPrimary)
                }
            }
        }
    }
}
