import WidgetKit
import SwiftUI

// MARK: - Entry
struct BibleEntry: TimelineEntry {
    let date: Date
    let bookName: String
    let chapterVerse: String
    let verseText: String
}

// MARK: - Provider
struct BibleProvider: TimelineProvider {
    func placeholder(in context: Context) -> BibleEntry {
        BibleEntry(
            date: Date(),
            bookName: "Giăng",
            chapterVerse: "3:16",
            verseText: "Vì Đức Chúa Trời yêu thương thế gian, đến nỗi đã ban Con một của Ngài..."
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (BibleEntry) -> Void) {
        completion(makeEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<BibleEntry>) -> Void) {
        let entry = makeEntry()
        // Refresh lúc 0h ngày hôm sau
        let midnight = Calendar.current.startOfDay(for: Date().addingTimeInterval(86400))
        let timeline = Timeline(entries: [entry], policy: .after(midnight))
        completion(timeline)
    }

    private func makeEntry() -> BibleEntry {
        print("📖 Widget makeEntry called")
        print("📖 Bible loaded: \(BibleLoader.shared.bible != nil)")
        
        guard let result = BibleLoader.shared.verseOfTheDay() else {
            print("📖 verseOfTheDay returned nil")
            return BibleEntry(date: Date(), bookName: "–", chapterVerse: "–", verseText: "Không load được dữ liệu")
        }
        return BibleEntry(
            date: Date(),
            bookName: result.book.name,
            chapterVerse: "\(result.chapter.chapter):\(result.verse.verse)",
            verseText: result.verse.text
        )
    }
}

// MARK: - Widget View
struct BibleWidgetView: View {
    let entry: BibleEntry
    
    var body: some View {
        let _ = print("📖 Rendering verse: \(entry.verseText.prefix(50))")
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.verseText)
                .font(.system(size: 13, weight: .regular, design: .serif))
                .lineLimit(6)
                .minimumScaleFactor(0.8)

            Spacer()

            Text("\(entry.bookName) \(entry.chapterVerse)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
     }
}

// MARK: - Widget
struct DailyVerseWidget: Widget {
    let kind = "BibleWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: BibleProvider()) { entry in
            BibleWidgetView(entry: entry)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .containerBackground(.black.gradient, for: .widget)  // ← đặt ở đây
        }
        .containerBackgroundRemovable(false)
        .configurationDisplayName("Kinh Thánh Hằng Ngày")
        .description("Một câu Kinh Thánh mỗi ngày")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
