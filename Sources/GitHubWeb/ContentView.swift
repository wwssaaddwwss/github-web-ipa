import SwiftUI

struct ContentView: View {
    @StateObject private var model = WebViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // 載入進度條
            ZStack(alignment: .leading) {
                Color.clear.frame(height: 2)
                if model.isLoading {
                    GeometryReader { geo in
                        Rectangle()
                            .fill(Color.accentColor)
                            .frame(width: geo.size.width * model.progress, height: 2)
                            .animation(.easeOut(duration: 0.2), value: model.progress)
                    }
                    .frame(height: 2)
                }
            }

            WebView(model: model)
                .ignoresSafeArea(.container, edges: .bottom)

            Divider()

            // 底部工具列：後退 / 前進 / 首頁 / 重新整理
            HStack(spacing: 36) {
                Button(action: model.goBack) {
                    Image(systemName: "chevron.left")
                }
                .disabled(!model.canGoBack)

                Button(action: model.goForward) {
                    Image(systemName: "chevron.right")
                }
                .disabled(!model.canGoForward)

                Button(action: model.goHome) {
                    Image(systemName: "house")
                }

                Button(action: model.reload) {
                    Image(systemName: "arrow.clockwise")
                }
            }
            .font(.system(size: 18))
            .padding(.vertical, 10)
        }
    }
}
