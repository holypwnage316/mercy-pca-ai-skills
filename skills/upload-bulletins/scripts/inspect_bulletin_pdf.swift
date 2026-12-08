import Foundation
import PDFKit
import AppKit

let paths = Array(CommandLine.arguments.dropFirst())
if paths.isEmpty {
    fputs("Usage: swift scripts/inspect_bulletin_pdf.swift <bulletin.pdf> [...]\n", stderr)
    exit(2)
}

var failed = false
for path in paths {
    let url = URL(fileURLWithPath: path)
    guard let document = PDFDocument(url: url) else {
        fputs("ERROR|\(path)|unable to open PDF\n", stderr)
        failed = true
        continue
    }

    print("FILE|\(url.lastPathComponent)|PAGES|\(document.pageCount)")
    for index in 0..<document.pageCount {
        print("PAGE|\(index + 1)")
        print(document.page(at: index)?.string ?? "")
    }

    guard document.pageCount >= 2, let page = document.page(at: 1) else {
        fputs("ERROR|\(path)|missing page 2\n", stderr)
        failed = true
        continue
    }

    let image = page.thumbnail(of: NSSize(width: 1800, height: 2400), for: .mediaBox)
    guard let tiff = image.tiffRepresentation,
          let bitmap = NSBitmapImageRep(data: tiff),
          let png = bitmap.representation(using: .png, properties: [:]) else {
        fputs("ERROR|\(path)|unable to render page 2\n", stderr)
        failed = true
        continue
    }

    let output = url.deletingPathExtension().appendingPathExtension("page2.png")
    do {
        try png.write(to: output)
        print("RENDER|\(output.path)")
    } catch {
        fputs("ERROR|\(path)|unable to write page 2 render: \(error)\n", stderr)
        failed = true
    }
}

exit(failed ? 1 : 0)
