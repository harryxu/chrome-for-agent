import AppKit

let svgPath = "/Users/harry/dev/chrome-for-agent/chrome-devtools.svg"
let iconsetDir = "/Users/harry/dev/chrome-for-agent/ChromeForAgent.iconset"

let fm = FileManager.default
try? fm.removeItem(atPath: iconsetDir)
try? fm.createDirectory(atPath: iconsetDir, withIntermediateDirectories: true, attributes: nil)

guard let rawSvg = try? String(contentsOfFile: svgPath, encoding: .utf8) else {
    print("Failed to read SVG file")
    exit(1)
}

let fixedSvg = rawSvg.replacingOccurrences(of: "#a,#b,#c,#d{display:none}", with: "#d{display:block}")
guard let data = fixedSvg.data(using: .utf8), let image = NSImage(data: data) else {
    print("Failed to create NSImage from SVG")
    exit(1)
}

let specs: [(String, Int)] = [
    ("icon_16x16.png", 16),
    ("icon_16x16@2x.png", 32),
    ("icon_32x32.png", 32),
    ("icon_32x32@2x.png", 64),
    ("icon_128x128.png", 128),
    ("icon_128x128@2x.png", 256),
    ("icon_256x256.png", 256),
    ("icon_256x256@2x.png", 512),
    ("icon_512x512.png", 512),
    ("icon_512x512@2x.png", 1024)
]

for (filename, px) in specs {
    let targetPath = "\(iconsetDir)/\(filename)"
    let bitmapRep = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: px,
        pixelsHigh: px,
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    )!
    
    NSGraphicsContext.saveGraphicsState()
    let context = NSGraphicsContext(bitmapImageRep: bitmapRep)!
    NSGraphicsContext.current = context
    
    image.draw(in: NSRect(x: 0, y: 0, width: px, height: px),
               from: .zero,
               operation: .copy,
               fraction: 1.0)
    
    NSGraphicsContext.restoreGraphicsState()
    
    if let pngData = bitmapRep.representation(using: .png, properties: [:]) {
        try? pngData.write(to: URL(fileURLWithPath: targetPath))
    }
}
print("Done writing sRGB iconset")
