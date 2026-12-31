import AppKit
import ServiceManagement

private func text(_ mn: String, _ en: String) -> String {
    Locale.preferredLanguages.first?.hasPrefix("mn") == true ? mn : en
}

final class App: NSObject, NSApplicationDelegate {
    private let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

    func applicationDidFinishLaunching(_ notification: Notification) {
        setIcon("textformat.123")
        let menu = NSMenu()
        menu.addItem(withTitle: text("Хуулсан дүнг үсгээр болгох", "Turn copied number into words"),
                     action: #selector(convertClipboard), keyEquivalent: "").target = self
        let hint = menu.addItem(withTitle: text("Эсвэл дүнгээ сонгоод: Services → Usgeer", "Or select a number: Services → Usgeer"),
                                action: nil, keyEquivalent: "")
        hint.isEnabled = false
        menu.addItem(.separator())
        let login = menu.addItem(withTitle: text("Mac асахад нээх", "Open at login"), action: #selector(toggleLogin), keyEquivalent: "")
        login.target = self
        login.state = SMAppService.mainApp.status == .enabled ? .on : .off
        menu.addItem(withTitle: text("Гарах", "Quit"), action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        item.menu = menu
        NSApp.servicesProvider = self
        NSUpdateDynamicServices()
    }

    private func setIcon(_ symbol: String) {
        item.button?.image = NSImage(systemSymbolName: symbol, accessibilityDescription: "Usgeer")
    }

    /// Replaces the number on the pasteboard with words. Leaves it untouched if it is not a number.
    @discardableResult
    static func convert(_ pasteboard: NSPasteboard) -> Bool {
        guard let text = pasteboard.string(forType: .string), let words = Words.amount(text) else { return false }
        pasteboard.clearContents()
        pasteboard.setString(words, forType: .string)
        return true
    }

    @objc private func toggleLogin() {
        let service = SMAppService.mainApp
        try? service.status == .enabled ? service.unregister() : service.register()
        item.menu?.items.first { $0.action == #selector(toggleLogin) }?.state = service.status == .enabled ? .on : .off
    }

    @objc private func convertClipboard() {
        setIcon(App.convert(.general) ? "checkmark.circle.fill" : "xmark.circle")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { self.setIcon("textformat.123") }
    }

    /// The Services menu item: macOS swaps the selected text for what we write back.
    @objc func spell(_ pasteboard: NSPasteboard, userData: String, error: AutoreleasingUnsafeMutablePointer<NSString>) {
        if !App.convert(pasteboard) { error.pointee = text("Сонгосон текст дүн биш байна.", "The selected text is not an amount.") as NSString }
    }
}
