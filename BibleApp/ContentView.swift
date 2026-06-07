import SwiftUI
import AppKit

struct ContentView: View {
    @State private var currentPage: AppPage = .tableOfContents
    @State private var selectedBook: BibleBook? = nil
    @State private var selectedChapter: BibleChapter? = nil
    @State private var flipDirection: FlipDirection = .forward
    
    let bible = BibleLoader.shared.bible
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.06, blue: 0.05) // Nâu đen tối
                   .ignoresSafeArea()
            
            BookView(
                currentPage: $currentPage,
                selectedBook: $selectedBook,
                selectedChapter: $selectedChapter,
                flipDirection: $flipDirection,
                bible: bible
            )
        }
        .ignoresSafeArea()
        .onAppear {
            if let window = NSApplication.shared.windows.first {
                window.titleVisibility = .hidden
                window.titlebarAppearsTransparent = true
                window.styleMask.insert(.fullSizeContentView)
                window.backgroundColor = .clear
                window.isOpaque = false
            }
        }
    }
    
    // MARK: - Page types
    enum AppPage {
        case tableOfContents
        case bookIntro(BibleBook)
        case chapter(BibleBook, BibleChapter)
    }
    
    enum FlipDirection {
        case forward, backward
    }
    
    // MARK: - Book container
    struct BookView: View {
        @Binding var currentPage: AppPage
        @Binding var selectedBook: BibleBook?
        @Binding var selectedChapter: BibleChapter?
        @Binding var flipDirection: FlipDirection
        let bible: BibleData?
        
        @StateObject private var pageTurnManager = PageTurnManager()
        @State private var displayedPage: AppPage = .tableOfContents
        
        var body: some View {
            HStack(spacing: 0) {
                // Trang trái
                ZStack {
                    Color(red: 0.96, green: 0.92, blue: 0.84)
                    PageView(side: .left, currentPage: displayedPage, bible: bible) { page in
                        navigate(to: page)
                    }
                    .padding(28)
                }
                .frame(width: 380, height: 560)
                
                // Gáy sách
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.6, green: 0.5, blue: 0.35),
                                Color(red: 0.4, green: 0.3, blue: 0.2),
                                Color(red: 0.6, green: 0.5, blue: 0.35),
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: 12, height: 560)
                
                // Trang phải
                ZStack {
                    // Trang cũ (đang curl đi)
                    ZStack {
                        Color(red: 0.96, green: 0.92, blue: 0.84)
                        PageView(side: .right, currentPage: displayedPage, bible: bible) { page in
                            navigate(to: page)
                        }
                        .padding(28)
                    }
                    .modifier(PageCurlModifier(progress: pageTurnManager.flipProgress))
                    
                    // Trang mới (hiện ra phía sau)
                    ZStack {
                        Color(red: 0.94, green: 0.90, blue: 0.82)
                        PageView(side: .right, currentPage: currentPage, bible: bible) { page in
                            navigate(to: page)
                        }
                        .padding(28)
                    }
                    .opacity(pageTurnManager.flipProgress > 0.3 ? 1 : 0)
                }
                .frame(width: 380, height: 560)
            }
            .background(
                ZStack {
                    // Chiều dày sách (offset xuống dưới tạo cảm giác 3D)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 0.75, green: 0.62, blue: 0.45))
                        .offset(x: 3, y: 6)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 0.80, green: 0.67, blue: 0.50))
                        .offset(x: 2, y: 4)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 0.85, green: 0.72, blue: 0.55))
                        .offset(x: 1, y: 2)
                    
                    // Bìa chính
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(red: 0.95, green: 0.91, blue: 0.82))
                }
                    .shadow(color: .black.opacity(0.6), radius: 30, x: 6, y: 16)
                    .shadow(color: .black.opacity(0.2), radius: 8, x: 2, y: 4)
            )
            .padding(40)
        }
        
        func navigate(to page: AppPage) {
            pageTurnManager.flipForward {
                displayedPage = page
            }
            currentPage = page
        }
    }
    
    // MARK: - Page side
    enum PageSide { case left, right }
    
    // MARK: - Single page
    struct PageView: View {
        let side: PageSide
        let currentPage: AppPage
        let bible: BibleData?
        let onNavigate: (AppPage) -> Void
        
        var body: some View {
            ZStack {
                // Nền trang giấy
                Color(red: 0.96, green: 0.92, blue: 0.84)
                
                content
                    .padding(28)
            }
            .clipShape(Rectangle())
        }
        
        @ViewBuilder
        var content: some View {
            Group {
                    switch currentPage {
                    case .tableOfContents:
                        if side == .left {
                            TOCLeftPage(bible: bible, onNavigate: onNavigate)
                        } else {
                            TOCRightPage(bible: bible, onNavigate: onNavigate)
                        }
                    case .bookIntro(let book):
                        if side == .left {
                            BookIntroLeftPage(book: book, onNavigate: onNavigate)
                        } else {
                            BookIntroRightPage(book: book, onNavigate: onNavigate)
                        }
                    case .chapter(let book, let chapter):
                        if side == .left {
                            ChapterLeftPage(book: book, chapter: chapter)
                        } else {
                            ChapterRightPage(book: book, chapter: chapter)
                        }
                    }
                }
                .foregroundColor(.black.opacity(0.8))
        }
    }
    
    // MARK: - Table of Contents
    struct TOCLeftPage: View {
        let bible: BibleData?
        let onNavigate: (AppPage) -> Void
        
        var body: some View {
            VStack(alignment: .leading, spacing: 0) {
                Text("Kinh Thánh")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .padding(.bottom, 4)
                    .foregroundColor(.black.opacity(0.8))
                Text("Bản dịch 1925")
                    .font(.system(size: 12, design: .serif))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 24)
                    .foregroundColor(.black.opacity(0.8))
                
                Divider()
                    .padding(.bottom, 16)
                
                Text("Cựu Ước")
                    .font(.system(size: 11, weight: .semibold, design: .serif))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 8)
                    .foregroundColor(.black.opacity(0.8))
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 4) {
                        ForEach(Array((bible?.books.prefix(39) ?? []).enumerated()), id: \.offset) { index, book in
                            Button(action: { onNavigate(.bookIntro(book)) }) {
                                HStack {
                                    Text(book.name)
                                        .font(.system(size: 13, design: .serif))
                                    Spacer()
                                    Text("\(index + 1)")
                                        .font(.system(size: 11, design: .serif))
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .buttonStyle(.plain)
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
        }
    }
    
    struct TOCRightPage: View {
        let bible: BibleData?
        let onNavigate: (AppPage) -> Void
        
        var body: some View {
            VStack(alignment: .leading, spacing: 0) {
                Text("Tân Ước")
                    .font(.system(size: 11, weight: .semibold, design: .serif))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 8)
                    .foregroundColor(.black.opacity(0.8))
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 4) {
                        ForEach(Array((bible?.books.dropFirst(39) ?? []).enumerated()), id: \.offset) { index, book in
                            Button(action: { onNavigate(.bookIntro(book)) }) {
                                HStack {
                                    Text(book.name)
                                        .font(.system(size: 13, design: .serif))
                                    Spacer()
                                    Text("\(index + 40)")
                                        .font(.system(size: 11, design: .serif))
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .buttonStyle(.plain)
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Book Intro
    struct BookIntroLeftPage: View {
        let book: BibleBook
        let onNavigate: (AppPage) -> Void
        
        var body: some View {
            VStack(alignment: .leading) {
                Spacer()
                Text(book.name)
                    .font(.system(size: 36, weight: .bold, design: .serif))
                    .padding(.bottom, 8)
                Text("\(book.chapters.count) chương")
                    .font(.system(size: 13, design: .serif))
                    .foregroundStyle(.secondary)
                Spacer()
                
                Button(action: { onNavigate(.tableOfContents) }) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("Mục lục")
                    }
                    .font(.system(size: 12, design: .serif))
                    .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    struct BookIntroRightPage: View {
        let book: BibleBook
        let onNavigate: (AppPage) -> Void
        
        var body: some View {
            VStack(alignment: .leading, spacing: 0) {
                Text("Các chương")
                    .font(.system(size: 11, weight: .semibold, design: .serif))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 12)
                
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 8) {
                        ForEach(book.chapters) { chapter in
                            Button(action: { onNavigate(.chapter(book, chapter)) }) {
                                Text("\(chapter.chapter)")
                                    .font(.system(size: 13, design: .serif))
                                    .frame(width: 36, height: 36)
                                    .background(Color.black.opacity(0.06))
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Chapter pages
    struct ChapterLeftPage: View {
        let book: BibleBook
        let chapter: BibleChapter
        
        var body: some View {
            VStack(alignment: .leading, spacing: 0) {
                Text(book.name)
                    .font(.system(size: 10, design: .serif))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 2)
                Text("Chương \(chapter.chapter)")
                    .font(.system(size: 11, weight: .semibold, design: .serif))
                    .padding(.bottom, 16)
                
                Divider().padding(.bottom, 12)
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(chapter.verses.filter { $0.verse % 2 != 0 }) { verse in
                            HStack(alignment: .top, spacing: 6) {
                                Text("\(verse.verse)")
                                    .font(.system(size: 9, design: .serif))
                                    .foregroundStyle(.secondary)
                                    .frame(width: 16, alignment: .trailing)
                                    .padding(.top, 2)
                                Text(verse.text)
                                    .font(.system(size: 12, design: .serif))
                                    .lineSpacing(4)
                            }
                        }
                    }
                }
            }
        }
    }
    
    struct ChapterRightPage: View {
        let book: BibleBook
        let chapter: BibleChapter
        
        var body: some View {
            VStack(alignment: .leading, spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(chapter.verses.filter { $0.verse % 2 == 0 }) { verse in
                            HStack(alignment: .top, spacing: 6) {
                                Text("\(verse.verse)")
                                    .font(.system(size: 9, design: .serif))
                                    .foregroundStyle(.secondary)
                                    .frame(width: 16, alignment: .trailing)
                                    .padding(.top, 2)
                                Text(verse.text)
                                    .font(.system(size: 12, design: .serif))
                                    .lineSpacing(4)
                            }
                        }
                    }
                }
            }
        }
    }
    
        }
