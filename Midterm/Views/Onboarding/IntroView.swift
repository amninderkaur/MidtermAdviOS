//
//  IntroView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

  struct IntroView: View {
      let onFinished: () -> Void
      @State private var selection = 0

      private let pages: [(icon: String, title: String, subtitle: String)] = [
          ("checklist", "Stay on top of your day", "Plan reminders, events and budget all in one organized place."),
          ("calendar", "Never miss a moment", "Add events to your calendar and get notified before they happen."),
          ("chart.pie.fill", "Track every dollar", "Log income and expenses to see exactly where your money goes.")
      ]

      var body: some View {
          ZStack {
              AppTheme.background.ignoresSafeArea()

              VStack(spacing: 24) {
                  Spacer()

                  TabView(selection: $selection) {
                      ForEach(pages.indices, id: \.self) { index in
                          VStack(spacing: 20) {
                              Image(systemName: pages[index].icon)
                                  .font(.system(size: 72))
                                  .foregroundColor(AppTheme.accentPurple)
                                  .frame(width: 160, height: 160)
                                  .background(AppTheme.card)
                                  .clipShape(Circle())

                              Text(pages[index].title)
                                  .font(.title2.bold())
                                  .foregroundColor(AppTheme.textPrimary)
                                  .multilineTextAlignment(.center)

                              Text(pages[index].subtitle)
                                  .font(.subheadline)
                                  .foregroundColor(AppTheme.textSecondary)
                                  .multilineTextAlignment(.center)
                                  .padding(.horizontal, 32)
                          }
                          .tag(index)
                      }
                  }
                  .tabViewStyle(.page(indexDisplayMode: .always))
                  .indexViewStyle(.page(backgroundDisplayMode: .always))
                  .frame(maxHeight: .infinity)

                  Spacer()

                  Button(selection == pages.count - 1 ? "Get Started" : "Next") {
                      if selection == pages.count - 1 {
                          onFinished()
                      } else {
                          withAnimation { selection += 1 }
                      }
                  }
                  .buttonStyle(PrimaryButtonStyle())
                  .padding(.horizontal, AppTheme.screenPadding)

                  Button("Skip") { onFinished() }
                      .foregroundColor(AppTheme.textSecondary)
                      .padding(.bottom, 8)
              }
          }
      }
  }

  #Preview {
      IntroView(onFinished: {})
  }
