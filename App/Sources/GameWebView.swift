import SwiftUI
import WebKit

struct GameWebView: UIViewRepresentable {
    let url: URL
    let isLocal: Bool

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()

        webView.allowsBackForwardNavigationGestures = true

        return webView
    }

    func updateUIView(
        _ webView: WKWebView,
        context: Context
    ) {
        guard webView.url == nil else {
            return
        }

        if isLocal {
            webView.loadFileURL(
                url,
                allowingReadAccessTo: url.deletingLastPathComponent()
            )
        } else {
            webView.load(
                URLRequest(url: url)
            )
        }
    }
}
