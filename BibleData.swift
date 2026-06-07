import Foundation

// MARK: - Models
struct BibleVerse: Codable, Identifiable, Hashable {
    let verse: Int
    let text: String
    var id: Int { verse }
}

struct BibleChapter: Codable, Identifiable, Hashable {
    let chapter: Int
    let verses: [BibleVerse]
    var id: Int { chapter }
}

struct BibleBook: Codable, Identifiable, Hashable {
    let name: String
    let chapters: [BibleChapter]
    var id: String { name }
}

struct BibleData: Codable {
    let books: [BibleBook]
}

// MARK: - Loader
class BibleLoader {
    static let shared = BibleLoader()
    private(set) var bible: BibleData?

    private init() {
        load()
    }

    private func load() {
        guard let url = Bundle.main.url(forResource: "bible_vi", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode(BibleData.self, from: data)
        else {
            print("❌ Không load được bible_vi.json")
            return
        }
        bible = decoded
        print("✅ Load xong: \(decoded.books.count) sách")
    }

    // Lấy câu theo ngày — cùng ngày luôn ra cùng câu
    func verseOfTheDay() -> (book: BibleBook, chapter: BibleChapter, verse: BibleVerse)? {
        guard let bible = bible else { return nil }

        let dayNumber = Calendar.current.ordinality(of: .day, in: .era, for: Date()) ?? 1
        let allVerses = bible.books.flatMap { book in
            book.chapters.flatMap { chapter in
                chapter.verses.map { (book, chapter, $0) }
            }
        }
        guard !allVerses.isEmpty else { return nil }
        let index = dayNumber % allVerses.count
        let item = allVerses[index]
        return (item.0, item.1, item.2)
    }
}
