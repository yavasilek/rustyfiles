import AppKit

// `RustyFiles --state`: the running rustyfiles' open folders and selection as JSON, when allowed (StateAPI)
if CommandLine.arguments.dropFirst().first == "--state" { exit(StateAPI.cliMain()) }

// Velopack's hooks, and an update downloaded before put in place, come first (rf-mac updates.rs)
updatesStartup()

// A fresh profile starts in Russian; the marker also preserves an explicit System choice.
let prefs = UserDefaults.standard
if !prefs.bool(forKey: "forkLanguageInitialized") {
    if let id = Bundle.main.bundleIdentifier, prefs.persistentDomain(forName: id)?["AppleLanguages"] == nil, prefs.object(forKey: "firstStart") == nil {
        prefs.set(["ru"], forKey: "AppleLanguages")
    }
    prefs.set(true, forKey: "forkLanguageInitialized")
}

MainActor.assumeIsolated {
    let app = NSApplication.shared
    let delegate = AppDelegate()
    app.delegate = delegate
    app.setActivationPolicy(.regular)
    app.run()
}
