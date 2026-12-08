import SwiftUI
import WebKit

// Retro GTA as a real iOS app: one full-screen web view running the bundled game file.
// Landscape only, no status bar, no home-bar hint, no zoom, no scrolling, saves kept between launches.
@main
struct RetroGTAApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
                .background(Color(red: 29 / 255, green: 26 / 255, blue: 38 / 255))
        }
    }
}

struct GameView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.websiteDataStore = .default()              // keeps the game's save (localStorage)
        if #available(iOS 15.4, *) { config.preferences.isElementFullscreenEnabled = true }
        // tell the page it's inside the app (hides the full screen button) and lock the zoom
        let js = """
        window.__retroApp = true;
        document.addEventListener('DOMContentLoaded', function () {
          var m = document.querySelector('meta[name=viewport]');
          if (m) m.content = 'width=device-width,initial-scale=1,maximum-scale=1,minimum-scale=1,user-scalable=no,viewport-fit=cover';
        });
        """
        config.userContentController.addUserScript(WKUserScript(source: js, injectionTime: .atDocumentStart, forMainFrameOnly: true))

        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 29 / 255, green: 26 / 255, blue: 38 / 255, alpha: 1)
        web.scrollView.isScrollEnabled = false
        web.scrollView.bounces = false
        web.scrollView.pinchGestureRecognizer?.isEnabled = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.scrollView.delegate = context.coordinator
        web.allowsBackForwardNavigationGestures = false
        web.allowsLinkPreview = false
        if #available(iOS 16.4, *) { web.isInspectable = true }

        if let url = Bundle.main.url(forResource: "game", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, UIScrollViewDelegate {
        // no zooming at all, even if the page asks for it
        func viewForZooming(in scrollView: UIScrollView) -> UIView? { nil }
        func scrollViewDidZoom(_ scrollView: UIScrollView) { scrollView.zoomScale = 1 }
    }
}
