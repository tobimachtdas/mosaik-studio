import AppKit

func bundledPage() -> URL? {
    guard let url = Bundle.main.url(forResource: "Mosaik Studio", withExtension: "html"),
          FileManager.default.isReadableFile(atPath: url.path) else { return nil }
    return url
}

func supportedBrowser() -> URL? {
    for identifier in ["com.google.Chrome", "com.microsoft.edgemac"] {
        if let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: identifier) {
            return url
        }
    }
    return nil
}

// Used on both Intel and Apple Silicon build runners. Does not launch a browser.
if CommandLine.arguments.contains("--self-test") {
    guard let page = bundledPage(), let data = try? Data(contentsOf: page),
          data.count > 1_000_000 else {
        fputs("Bundled HTML is missing or incomplete\n", stderr)
        exit(1)
    }
    print("Bundled HTML verified: \(data.count) bytes")
    print("Browser: \(supportedBrowser()?.lastPathComponent ?? "not installed")")
    exit(0)
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    func fail(_ message: String) {
        let alert = NSAlert()
        alert.messageText = "Mosaik Studio"
        alert.informativeText = message
        alert.addButton(withTitle: "OK")
        alert.runModal()
        NSApplication.shared.terminate(nil)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        guard let page = bundledPage() else {
            fail("Die eingebettete App fehlt. Bitte lade Mosaik Studio erneut herunter.")
            return
        }
        guard let browser = supportedBrowser() else {
            fail("Bitte installiere Google Chrome oder Microsoft Edge. Mosaik Studio öffnet die lokale App in diesem Browser; deine Fotos bleiben auf deinem Mac.")
            return
        }
        NSWorkspace.shared.open([page], withApplicationAt: browser,
                                configuration: NSWorkspace.OpenConfiguration()) { _, error in
            DispatchQueue.main.async {
                if let error = error {
                    self.fail("Der Browser konnte nicht geöffnet werden: \(error.localizedDescription)")
                } else {
                    NSApplication.shared.terminate(nil)
                }
            }
        }
    }
}

let application = NSApplication.shared
let delegate = AppDelegate()
application.delegate = delegate
application.setActivationPolicy(.accessory)
application.run()
