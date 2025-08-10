import SwiftUI

@main
struct ScratchPadApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var window: NSWindow?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create the status bar item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        
        if let statusButton = statusItem.button {
            statusButton.image = NSImage(systemSymbolName: "note.text", accessibilityDescription: "ScratchPad")
            statusButton.action = #selector(toggleWindow)
        }
        
        // Create the window with larger default size
        let contentRect = NSRect(x: 0, y: 0, width: 600, height: 400)
        window = NSWindow(
            contentRect: contentRect,
            styleMask: [.titled, .closable, .resizable],
            backing: .buffered,
            defer: false
        )
        
        window?.title = "Scratch Pad"
        window?.contentView = NSHostingView(rootView: ContentView())
        
        // Enhanced floating behavior
        window?.level = .floating
        window?.isMovable = true
        window?.isReleasedWhenClosed = false
        
        // Make it visible in fullscreen and across all spaces
        window?.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        
        // Critical: Don't let the window close when clicking away
        if let window = window as? NSPanel {
            window.becomesKeyOnlyIfNeeded = true
        }
    }
    
    @objc func toggleWindow() {
        if let window = window, let statusButton = statusItem.button {
            if window.isVisible {
                window.orderOut(nil)
            } else {
                // Get the status item's location in screen coordinates
                if let buttonWindow = statusButton.window,
                   let screen = buttonWindow.screen ?? NSScreen.main {
                    let buttonFrame = buttonWindow.convertToScreen(statusButton.frame)
                    
                    // Calculate window position relative to the status item
                    let xPos = buttonFrame.midX - window.frame.width / 2
                    let yPos = screen.frame.maxY - 22  // Position at the top of the screen
                    
                    window.setFrameTopLeftPoint(NSPoint(x: xPos, y: yPos))
                    window.makeKeyAndOrderFront(nil)
                    window.orderFrontRegardless()
                    NSApp.activate(ignoringOtherApps: true)
                }
            }
        }
    }
}

struct ContentView: View {
    @AppStorage("scratchPadContent") private var text: String = ""
    
    var body: some View {
        TextEditor(text: $text)
            .font(.system(size: 16))
            .lineSpacing(4)
            .padding(5)
    }
}
