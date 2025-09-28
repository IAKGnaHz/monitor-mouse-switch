import Foundation
import CoreGraphics

// Toggle the mouse cursor between connected displays, preserving relative position.
let maxDisplays: UInt32 = 16
var onlineDisplays = [CGDirectDisplayID](repeating: 0, count: Int(maxDisplays))
var displayCount: UInt32 = 0

let err = CGGetOnlineDisplayList(maxDisplays, &onlineDisplays, &displayCount)
if err != .success {
    fputs("Failed to read display list (error: \(err.rawValue))\n", stderr)
    exit(EXIT_FAILURE)
}

if displayCount < 2 {
    fputs("Need at least two displays to toggle cursor\n", stderr)
    exit(EXIT_FAILURE)
}

let event = CGEvent(source: nil)
let cursorLocation = event?.location ?? .zero

// Identify which display currently contains the cursor.
var currentIndex: Int?
for idx in 0..<Int(displayCount) {
    let displayID = onlineDisplays[idx]
    let bounds = CGDisplayBounds(displayID)

    if bounds.contains(cursorLocation) {
        currentIndex = idx
        break
    }
}

guard let sourceIndex = currentIndex else {
    fputs("Could not locate cursor on any display\n", stderr)
    exit(EXIT_FAILURE)
}

let destinationIndex = (sourceIndex + 1) % Int(displayCount)
let sourceBounds = CGDisplayBounds(onlineDisplays[sourceIndex])
let destinationBounds = CGDisplayBounds(onlineDisplays[destinationIndex])

func clamp(_ value: CGFloat, min minValue: CGFloat, max maxValue: CGFloat) -> CGFloat {
    return max(minValue, min(value, maxValue))
}

let relativeX = (cursorLocation.x - sourceBounds.origin.x) / sourceBounds.width
let relativeY = (cursorLocation.y - sourceBounds.origin.y) / sourceBounds.height

let clampedX = clamp(relativeX, min: 0.0, max: 1.0)
let clampedY = clamp(relativeY, min: 0.0, max: 1.0)

let targetX = destinationBounds.origin.x + destinationBounds.width * clampedX
let targetY = destinationBounds.origin.y + destinationBounds.height * clampedY

CGWarpMouseCursorPosition(CGPoint(x: targetX, y: targetY))
CGAssociateMouseAndMouseCursorPosition(boolean_t(1))
