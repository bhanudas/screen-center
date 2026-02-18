import AppKit

final class OverlayWindowController {
    static let shared = OverlayWindowController()

    private var overlayWindow: NSWindow?
    private var eventMonitor: Any?

    func show() {
        dismiss()

        guard let screen = NSScreen.main else { return }

        let window = NSWindow(
            contentRect: screen.frame,
            styleMask: .borderless,
            backing: .buffered,
            defer: false
        )
        window.level = NSWindow.Level(rawValue: Int(CGShieldingWindowLevel()))
        window.backgroundColor = .white
        window.isOpaque = true
        window.hasShadow = false
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]

        let overlayView = CenterLineView(frame: screen.frame)
        window.contentView = overlayView
        window.makeKeyAndOrderFront(nil)
        window.makeFirstResponder(overlayView)

        overlayWindow = window

        eventMonitor = NSEvent.addLocalMonitorForEvents(
            matching: [.keyDown, .leftMouseDown, .rightMouseDown, .otherMouseDown]
        ) { [weak self] event in
            self?.dismiss()
            return nil
        }
    }

    func dismiss() {
        if let monitor = eventMonitor {
            NSEvent.removeMonitor(monitor)
            eventMonitor = nil
        }

        overlayWindow?.orderOut(nil)
        overlayWindow = nil

        NSApp.activate(ignoringOtherApps: true)
    }
}

private final class CenterLineView: NSView {
    override var acceptsFirstResponder: Bool { true }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)

        NSColor.white.setFill()
        bounds.fill()

        let centerX = bounds.midX
        let path = NSBezierPath()
        path.move(to: NSPoint(x: centerX, y: 0))
        path.line(to: NSPoint(x: centerX, y: bounds.height))
        path.lineWidth = 1.0
        NSColor.black.setStroke()
        path.stroke()
    }
}
