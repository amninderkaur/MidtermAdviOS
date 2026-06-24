//
//  RootView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

enum AppFlow {
    case intro, login, signUp, main
}

struct RootView: View {
    @State private var flow: AppFlow = .intro
    @StateObject private var appData = AppState()

    var body: some View {
        Group {
            switch flow {
            case .intro:
                IntroView(onFinished: { flow = .login })
            case .login:
                LoginView(
                    onLogIn: { flow = .main },
                    onGoToSignUp: { flow = .signUp }
                )
            case .signUp:
                SignUpView(
                    onSignUp: { flow = .main },
                    onGoToLogin: { flow = .login }
                )
            case .main:
                MainTabView(appData: appData, onLogOut: { flow = .login })
            }
        }
        .preferredColorScheme(appData.darkModeEnabled ? .dark : .light)
        .animation(.easeInOut, value: flow)
    }
}

#Preview {
    RootView()
}

