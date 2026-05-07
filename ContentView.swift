import SwiftUI

struct ZenTheme {
    static let ink = Color.primary.opacity(0.8)
    static let secondaryInk = Color.primary.opacity(0.4)
    static let accentRed = Color(red: 0.75, green: 0.2, blue: 0.2)
}

struct ContentView: View {
    @State private var question: String = ""
    @State private var answer: String? = nil
    @State private var isSilent: Bool = false
    @State private var isThinking: Bool = false
    @State private var textOpacity: Double = 0
    
    var body: some View {
        ZStack {
            // macOS 原生毛玻璃背景
            VisualEffectView(material: .sidebar, blendingMode: .behindWindow)
                .ignoresSafeArea()
            
            VStack {
                if answer == nil && !isSilent {
                    // --- 初始状态：极致横排简约 ---
                    VStack(spacing: 20) {
                        Text("遇事不决，可问春风")
                            .font(.custom("Songti SC", size: 14))
                            .fontWeight(.light)
                            .tracking(5)
                            .foregroundColor(ZenTheme.secondaryInk)
                        
                        VStack(spacing: 6) {
                            TextField("书汝心事...", text: $question)
                                .textFieldStyle(PlainTextFieldStyle())
                                .font(.custom("Songti SC", size: 13))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: 160)
                            
                            Rectangle()
                                .frame(width: 20, height: 0.5)
                                .foregroundColor(ZenTheme.secondaryInk.opacity(0.15))
                        }
                        
                        Button(action: askBreeze) {
                            if isThinking {
                                ProgressView().controlSize(.small)
                            } else {
                                Text("问")
                                    .font(.custom("Songti SC", size: 12))
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 5)
                                    .background(Capsule().stroke(ZenTheme.secondaryInk.opacity(0.15), lineWidth: 0.5))
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .disabled(isThinking)
                    }
                    .transition(.opacity)
                } else {
                    // --- 结果状态：精致竖排 ---
                    VStack(spacing: 40) {
                        Spacer()
                        
                        HStack(alignment: .top, spacing: 18) {
                            if let ans = answer {
                                let columns = splitText(ans)
                                ForEach(columns.reversed(), id: \.self) { col in
                                    VerticalText(text: col, size: 15)
                                }
                                
                                // 极小印章
                                Text("春")
                                    .font(.custom("Kaiti SC", size: 7))
                                    .foregroundColor(.white)
                                    .padding(1.5)
                                    .background(ZenTheme.accentRed.opacity(0.7))
                                    .cornerRadius(0.5)
                                    .padding(.top, 4)
                            } else if isSilent {
                                VerticalText(text: "春风不语，即随本心", size: 15)
                            }
                        }
                        .opacity(textOpacity)
                        
                        Spacer()
                        
                        Button(action: reset) {
                            Text("随风而去")
                                .font(.custom("Songti SC", size: 10))
                                .foregroundColor(ZenTheme.secondaryInk)
                                .padding(.horizontal, 15)
                                .padding(.vertical, 5)
                                .background(Capsule().stroke(ZenTheme.secondaryInk.opacity(0.1), lineWidth: 0.5))
                        }
                        .buttonStyle(PlainButtonStyle())
                        .opacity(textOpacity)
                        .padding(.bottom, 10)
                    }
                }
            }
            .padding(.vertical, 35)
            .padding(.horizontal, 40)
        }
        .frame(width: 300, height: 320)
    }
    
    func splitText(_ text: String) -> [String] {
        let maxLen = 8
        if text.count <= maxLen { return [text] }
        
        var results: [String] = []
        var remaining = text
        while !remaining.isEmpty {
            let limit = min(remaining.count, maxLen)
            let chunk = String(remaining.prefix(limit))
            results.append(chunk)
            remaining = String(remaining.dropFirst(limit))
        }
        return results
    }
    
    func askBreeze() {
        withAnimation { isThinking = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isThinking = false
            answer = springBreezeQuotes.randomElement()
            withAnimation(.easeOut(duration: 1.2)) { textOpacity = 1.0 }
        }
    }
    
    func reset() {
        withAnimation(.easeInOut(duration: 0.5)) {
            textOpacity = 0
            question = ""
            answer = nil
        }
    }
}

// 竖排文字
struct VerticalText: View {
    let text: String
    let size: CGFloat
    
    var body: some View {
        VStack(alignment: .center, spacing: 2) {
            ForEach(Array(text), id: \.self) { char in
                Text(String(char))
                    .font(.custom("Kaiti SC", size: size))
                    .kerning(0.5)
            }
        }
    }
}

// macOS 毛玻璃背景桥接
struct VisualEffectView: NSViewRepresentable {
    let material: NSVisualEffectView.Material
    let blendingMode: NSVisualEffectView.BlendingMode
    
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = material
        view.blendingMode = blendingMode
        view.state = .active
        return view
    }
    
    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {
        nsView.material = material
        nsView.blendingMode = blendingMode
    }
}
