import Foundation

enum Mood: String, CaseIterable, Identifiable {
    case sad = "Đang buồn"
    case strength = "Cần sức mạnh"
    case grateful = "Biết ơn"
    case anxious = "Lo lắng"
    case love = "Cần tình yêu thương"
    case worship = "Thờ phượng"

    var id: String { rawValue }
}

struct MoodVerse: Identifiable {
    let id = UUID()
    let book: String
    let chapter: Int
    let verse: Int
    let text: String
    let mood: Mood
}

let moodVerses: [MoodVerse] = [
    // MARK: - Đang buồn
    MoodVerse(book: "Thi-thiên", chapter: 34, verse: 18, text: "Đức Giê-hô-va ở gần những người có lòng tan vỡ, và cứu những ai có tâm thần thống hối.", mood: .sad),
    MoodVerse(book: "Ma-thi-ơ", chapter: 5, verse: 4, text: "Phước cho những kẻ than thở, vì sẽ được yên ủi!", mood: .sad),
    MoodVerse(book: "Thi-thiên", chapter: 147, verse: 3, text: "Ngài chữa lành những kẻ có lòng đau thương, và rịt vết thương của họ.", mood: .sad),
    MoodVerse(book: "Giăng", chapter: 14, verse: 27, text: "Ta để sự bình an lại cho các ngươi; ta ban sự bình an ta cho các ngươi.", mood: .sad),
    MoodVerse(book: "Thi-thiên", chapter: 30, verse: 5, text: "Sự khóc lóc đến trọ ban đêm, nhưng buổi sáng có sự vui mừng.", mood: .sad),
    MoodVerse(book: "Khải-huyền", chapter: 21, verse: 4, text: "Ngài sẽ lau ráo hết nước mắt khỏi mắt chúng, sẽ không có sự chết, cũng không có than thở, khóc lóc, hay là đau đớn nữa.", mood: .sad),

    // MARK: - Cần sức mạnh
    MoodVerse(book: "Ê-sai", chapter: 40, verse: 31, text: "Nhưng ai trông đợi Đức Giê-hô-va thì được thêm sức mới; họ ngồi lên cao như chim ưng.", mood: .strength),
    MoodVerse(book: "Phi-líp", chapter: 4, verse: 13, text: "Tôi làm được mọi sự nhờ Đấng ban thêm sức cho tôi.", mood: .strength),
    MoodVerse(book: "Giô-suê", chapter: 1, verse: 9, text: "Ta há chẳng phán dặn ngươi sao? Hãy vững lòng bền chí, chớ run sợ, chớ kinh khủng.", mood: .strength),
    MoodVerse(book: "II Cô-rinh-tô", chapter: 12, verse: 9, text: "Ân điển ta đủ cho ngươi rồi, vì sức mạnh của ta nên trọn vẹn trong sự yếu đuối.", mood: .strength),
    MoodVerse(book: "Thi-thiên", chapter: 46, verse: 1, text: "Đức Chúa Trời là nơi nương náu và sức lực của chúng tôi, là sự tiếp trợ, sẵn có trong cơn gian truân.", mood: .strength),
    MoodVerse(book: "Ê-phê-sô", chapter: 6, verse: 10, text: "Vả lại, anh em phải được mạnh mẽ trong Chúa, nhờ sức toàn năng của Ngài.", mood: .strength),

    // MARK: - Biết ơn
    MoodVerse(book: "I Tê-sa-lô-ni-ca", chapter: 5, verse: 18, text: "Hãy tạ ơn trong mọi hoàn cảnh, vì ý muốn của Đức Chúa Trời trong Đức Chúa Jêsus Christ đối với anh em là như vậy.", mood: .grateful),
    MoodVerse(book: "Thi-thiên", chapter: 107, verse: 1, text: "Hãy cảm tạ Đức Giê-hô-va, vì Ngài là thiện; Sự nhân từ Ngài còn đến đời đời.", mood: .grateful),
    MoodVerse(book: "Thi-thiên", chapter: 100, verse: 4, text: "Hãy vào các cửa Ngài với sự cảm tạ, vào hành lang Ngài với sự ngợi khen.", mood: .grateful),
    MoodVerse(book: "Cô-lô-se", chapter: 3, verse: 17, text: "Mọi điều anh em làm, bất kỳ nói hay làm, hãy nhân danh Đức Chúa Jêsus mà làm mọi điều, tạ ơn Đức Chúa Trời.", mood: .grateful),
    MoodVerse(book: "Thi-thiên", chapter: 136, verse: 1, text: "Hãy cảm tạ Đức Giê-hô-va, vì Ngài là thiện; Vì sự nhân từ Ngài còn đến đời đời.", mood: .grateful),
    MoodVerse(book: "Gia-cơ", chapter: 1, verse: 17, text: "Mọi ân điển tốt lành và mọi sự ban cho trọn vẹn đều đến từ trên cao.", mood: .grateful),

    // MARK: - Lo lắng
    MoodVerse(book: "Phi-líp", chapter: 4, verse: 6, text: "Chớ lo phiền chi hết, nhưng hãy dùng lời cầu nguyện và khẩn xin mà trình các sự cầu xin của mình cho Đức Chúa Trời.", mood: .anxious),
    MoodVerse(book: "I Phi-e-rơ", chapter: 5, verse: 7, text: "Hãy trao gánh lo lắng mình cho Ngài, vì Ngài hay săn sóc anh em.", mood: .anxious),
    MoodVerse(book: "Ma-thi-ơ", chapter: 6, verse: 34, text: "Vậy, chớ lo lắng chi cho ngày mai; vì ngày mai sẽ lo về việc ngày mai.", mood: .anxious),
    MoodVerse(book: "Giăng", chapter: 14, verse: 1, text: "Lòng các ngươi chớ hề bối rối; hãy tin Đức Chúa Trời, cũng hãy tin ta nữa.", mood: .anxious),
    MoodVerse(book: "Thi-thiên", chapter: 55, verse: 22, text: "Hãy trao gánh nặng ngươi cho Đức Giê-hô-va, Ngài sẽ nâng đỡ ngươi.", mood: .anxious),
    MoodVerse(book: "Ê-sai", chapter: 41, verse: 10, text: "Chớ sợ, vì ta ở với ngươi; chớ kinh khủng, vì ta là Đức Chúa Trời ngươi.", mood: .anxious),

    // MARK: - Cần tình yêu thương
    MoodVerse(book: "Giăng", chapter: 3, verse: 16, text: "Vì Đức Chúa Trời yêu thương thế gian, đến nỗi đã ban Con một của Ngài.", mood: .love),
    MoodVerse(book: "Rô-ma", chapter: 8, verse: 38, text: "Vì tôi chắc rằng bất kỳ sự chết, sự sống, các thiên sứ... chẳng có thể phân rẽ chúng ta khỏi sự yêu thương của Đức Chúa Trời.", mood: .love),
    MoodVerse(book: "I Giăng", chapter: 4, verse: 8, text: "Ai không yêu thương thì không biết Đức Chúa Trời, vì Đức Chúa Trời là sự yêu thương.", mood: .love),
    MoodVerse(book: "I Giăng", chapter: 4, verse: 19, text: "Chúng ta yêu, vì Chúa đã yêu chúng ta trước.", mood: .love),
    MoodVerse(book: "Giê-rê-mi", chapter: 31, verse: 3, text: "Ta đã yêu ngươi bằng sự yêu thương đời đời; nên đã lấy sự nhân từ mà dẫn ngươi đến.", mood: .love),
    MoodVerse(book: "Rô-ma", chapter: 8, verse: 39, text: "Chẳng có sự cao, hay là sự thấp, hay là một vật thọ tạo nào khác có thể phân rẽ chúng ta khỏi sự yêu thương của Đức Chúa Trời.", mood: .love),

    // MARK: - Thờ phượng
    MoodVerse(book: "Thi-thiên", chapter: 95, verse: 6, text: "Hãy đến, chúng ta hãy thờ lạy và sấp mình xuống; hãy quì gối trước mặt Giê-hô-va là Đấng tạo hóa chúng ta.", mood: .worship),
    MoodVerse(book: "Giăng", chapter: 4, verse: 24, text: "Đức Chúa Trời là Thần, nên ai thờ lạy Ngài thì phải lấy tâm thần và lẽ thật mà thờ lạy.", mood: .worship),
    MoodVerse(book: "Thi-thiên", chapter: 150, verse: 6, text: "Mọi vật có hơi thở hãy ngợi khen Đức Giê-hô-va! Ha-lê-lu-gia!", mood: .worship),
    MoodVerse(book: "Thi-thiên", chapter: 96, verse: 9, text: "Hãy thờ lạy Đức Giê-hô-va trong sự trang nghiêm của nơi thánh.", mood: .worship),
    MoodVerse(book: "Khải-huyền", chapter: 4, verse: 11, text: "Lạy Chúa là Đức Chúa Trời chúng tôi, Chúa đáng được vinh hiển, tôn quí và quyền năng.", mood: .worship),
    MoodVerse(book: "Thi-thiên", chapter: 100, verse: 2, text: "Hãy hầu việc Đức Giê-hô-va với sự vui vẻ; hãy hát xướng mà đến trước mặt Ngài.", mood: .worship),
]

func verses(for mood: Mood) -> [MoodVerse] {
    moodVerses.filter { $0.mood == mood }
}
