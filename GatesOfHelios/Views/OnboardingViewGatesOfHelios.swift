import SwiftUI

struct OnboardingViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var currentPageGatesOfHelios = 0
    
    private let onboardingPagesGatesOfHelios = [
        OnboardingPageGatesOfHelios(
            image: "onb_page1GatesOfHelios",
            buttonImage: "btn_nextGatesOfHelios"
        ),
        OnboardingPageGatesOfHelios(
            image: "onb_page2GatesOfHelios",
            buttonImage: "btn_nextGatesOfHelios"
        ),
        OnboardingPageGatesOfHelios(
            image: "onb_page3GatesOfHelios",
            buttonImage: "btn_goGatesOfHelios"
        )
    ]
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                HStack {
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        gameManagerGatesOfHelios.completeOnboardingGatesOfHelios()
                    } content: {
                        Image("btn_backGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                            .opacity(UserDefaults.standard.bool(forKey: "hasCompletedOnboardingGatesOfHelios") ? 1 : 0)
                    }
                    .disabled(UserDefaults.standard.bool(forKey: "hasCompletedOnboardingGatesOfHelios") ? false : true)
                    Spacer()
                }
                .padding(.horizontal)
                Spacer()
                TabView(selection: $currentPageGatesOfHelios) {
                    ForEach(0..<onboardingPagesGatesOfHelios.count, id: \.self) { index in
                        OnboardingPageViewGatesOfHelios(
                            page: onboardingPagesGatesOfHelios[index],
                            isLastPage: index == onboardingPagesGatesOfHelios.count - 1,
                            gameManagerGatesOfHelios: gameManagerGatesOfHelios
                        ) {
                            handleButtonTapGatesOfHelios()
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.5), value: currentPageGatesOfHelios)
            }
        }
    }
    
    private func handleButtonTapGatesOfHelios() {
        if currentPageGatesOfHelios == onboardingPagesGatesOfHelios.count - 1 {
            gameManagerGatesOfHelios.completeOnboardingGatesOfHelios()
        } else {
            withAnimation {
                currentPageGatesOfHelios += 1
            }
        }
    }
}

struct OnboardingPageGatesOfHelios {
    let image: String
    let buttonImage: String
}

struct OnboardingPageViewGatesOfHelios: View {
    let page: OnboardingPageGatesOfHelios
    let isLastPage: Bool
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    let onButtonTap: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            Image(page.image)
                .resizable()
                .scaledToFit()
                .padding(.horizontal, 20)
            
            Spacer()
            
            ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                onButtonTap()
            } content: {
                Image(page.buttonImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 60)
            }
           
        }
    }
}

#Preview {
    ZStack {
    Image("bg_mianGatesOfHelios")
        .resizable()
        .ignoresSafeArea(.all)
    
    OnboardingViewGatesOfHelios(gameManagerGatesOfHelios: GameManagerGatesOfHelios())
}
}
