//
//  LoginView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

  struct LoginView: View {
      let onLogIn: () -> Void
      let onGoToSignUp: () -> Void

      @State private var email: String = ""
      @State private var password: String = ""

      var body: some View {
          ZStack {
              AppTheme.background.ignoresSafeArea()

              ScrollView {
                  VStack(alignment: .leading, spacing: 24) {
                      VStack(alignment: .leading, spacing: 6) {
                          Text("Welcome back")
                              .font(.largeTitle.bold())
                              .foregroundColor(AppTheme.textPrimary)
                          Text("Log in to continue organizing your day.")
                              .font(.subheadline)
                              .foregroundColor(AppTheme.textSecondary)
                      }
                      .padding(.top, 60)

                      VStack(spacing: 16) {
                          LabeledField(title: "Email", text: $email, keyboard: .emailAddress)
                          LabeledField(title: "Password", text: $password, isSecure: true)
                      }

                      Button("Forgot password?") {}
                          .font(.footnote.weight(.semibold))
                          .foregroundColor(AppTheme.accentPurple)
                          .frame(maxWidth: .infinity, alignment: .trailing)

                      Button("Log In") { onLogIn() }
                          .buttonStyle(PrimaryButtonStyle())
                          .padding(.top, 8)

                      HStack {
                          Spacer()
                          Text("Don't have an account?")
                              .foregroundColor(AppTheme.textSecondary)
                          Button("Sign Up") { onGoToSignUp() }
                              .foregroundColor(AppTheme.accentPurple)
                              .fontWeight(.semibold)
                          Spacer()
                      }
                      .font(.subheadline)
                      .padding(.top, 4)
                  }
                  .padding(.horizontal, AppTheme.screenPadding)
              }
          }
      }
  }

  // Reusable labeled text field - used by Login, Sign Up, and every
  // "Add ..." form in the app. This MUST be in the project or every
  // screen that uses it will fail with "Cannot find 'LabeledField'".
  struct LabeledField: View {
      let title: String
      @Binding var text: String
      var keyboard: UIKeyboardType = .default
      var isSecure: Bool = false

      var body: some View {
          VStack(alignment: .leading, spacing: 8) {
              Text(title)
                  .font(.footnote.weight(.semibold))
                  .foregroundColor(AppTheme.textSecondary)

              Group {
                  if isSecure {
                      SecureField("", text: $text)
                  } else {
                      TextField("", text: $text)
                          .keyboardType(keyboard)
                          .autocapitalization(.none)
                  }
              }
              .foregroundColor(AppTheme.textPrimary)
              .padding(14)
              .background(AppTheme.card)
              .cornerRadius(12)
          }
      }
  }

  #Preview {
      LoginView(onLogIn: {}, onGoToSignUp: {})
  }
 
