//
//  SignUpViw.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

  struct SignUpView: View {
      let onSignUp: () -> Void
      let onGoToLogin: () -> Void

      @State private var name: String = ""
      @State private var email: String = ""
      @State private var password: String = ""

      var body: some View {
          ZStack {
              AppTheme.background.ignoresSafeArea()

              ScrollView {
                  VStack(alignment: .leading, spacing: 24) {
                      VStack(alignment: .leading, spacing: 6) {
                          Text("Create account")
                              .font(.largeTitle.bold())
                              .foregroundColor(AppTheme.textPrimary)
                          Text("Sign up to start organizing your life.")
                              .font(.subheadline)
                              .foregroundColor(AppTheme.textSecondary)
                      }
                      .padding(.top, 60)

                      VStack(spacing: 16) {
                          LabeledField(title: "Full name", text: $name)
                          LabeledField(title: "Email", text: $email, keyboard: .emailAddress)
                          LabeledField(title: "Password", text: $password, isSecure: true)
                      }

                      Button("Create Account") { onSignUp() }
                          .buttonStyle(PrimaryButtonStyle())
                          .padding(.top, 8)

                      HStack {
                          Spacer()
                          Text("Already have an account?")
                              .foregroundColor(AppTheme.textSecondary)
                          Button("Log In") { onGoToLogin() }
                              .foregroundColor(AppTheme.accentPurple)
                              .fontWeight(.semibold)
                          Spacer()
                      }
                      .font(.subheadline)
                  }
                  .padding(.horizontal, AppTheme.screenPadding)
              }
          }
      }
  }

  #Preview {
      SignUpView(onSignUp: {}, onGoToLogin: {})
  }
