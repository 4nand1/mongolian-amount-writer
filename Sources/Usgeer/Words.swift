import Foundation

/// Spells numbers in Mongolian, e.g. 1 250 000 → "нэг сая хоёр зуун тавин мянган төгрөг".
/// Most numerals have two forms: the plain one ends a phrase (тав), the linking one precedes another word (таван).
enum Words {
    typealias Word = (plain: String, linking: String)

    static let units: [Word] = [("", ""), ("нэг", "нэг"), ("хоёр", "хоёр"), ("гурав", "гурван"),
                                ("дөрөв", "дөрвөн"), ("тав", "таван"), ("зургаа", "зургаан"),
                                ("долоо", "долоон"), ("найм", "найман"), ("ес", "есөн")]
    static let tens: [Word] = [("", ""), ("арав", "арван"), ("хорь", "хорин"), ("гуч", "гучин"),
                               ("дөч", "дөчин"), ("тавь", "тавин"), ("жар", "жаран"),
                               ("дал", "далан"), ("ная", "наян"), ("ер", "ерэн")]
    static let largest = 999_999_999_999_999

    /// `followed` is true when a noun comes after the number (төгрөг), so the last word links too.
    static func spell(_ number: Int, followed: Bool = false) -> String {
        precondition((0 ... largest).contains(number))
        if number == 0 { return "тэг" }
        var words: [String] = []
        var rest = number
        let scales: [(Int, Word)] = [(1_000_000_000_000, ("их наяд", "их наяд")), (1_000_000_000, ("тэрбум", "тэрбум")),
                                     (1_000_000, ("сая", "сая")), (1000, ("мянга", "мянган"))]
        for (size, name) in scales {
            let count = rest / size
            rest %= size
            guard count > 0 else { continue }
            words += group(count, followed: true)
            // "мянга" stays plain before further digits (хоёр мянга хорин зургаа).
            words.append(rest == 0 && followed ? name.linking : name.plain)
        }
        words += group(rest, followed: followed)
        return words.joined(separator: " ")
    }

    /// 1...999
    private static func group(_ number: Int, followed: Bool) -> [String] {
        let hundreds = number / 100, ten = number / 10 % 10, unit = number % 10
        var words: [String] = []
        if hundreds > 0 {
            words.append(units[hundreds].linking)
            words.append(ten + unit > 0 || followed ? "зуун" : "зуу")
        }
        if ten > 0 { words.append(unit > 0 || followed ? tens[ten].linking : tens[ten].plain) }
        if unit > 0 { words.append(followed ? units[unit].linking : units[unit].plain) }
        return words
    }

    /// Turns text such as "1,250,000₮" or "1500.50" into a capitalised amount in tögrög.
    /// Returns nil for anything that is not clearly a non-negative amount.
    static func amount(_ text: String) -> String? {
        var cleaned = text.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        for currency in ["төгрөг", "төг.", "төг", "mnt", "₮"] {
            if cleaned.hasSuffix(currency) { cleaned = String(cleaned.dropLast(currency.count)) }
            else if cleaned.hasPrefix(currency) { cleaned = String(cleaned.dropFirst(currency.count)) }
            else { continue }
            break
        }
        cleaned = cleaned.trimmingCharacters(in: .whitespaces)
        // Separators count only between groups of three, always the same one. Otherwise "1,50" would become 150,
        // and two numbers copied together would become one.
        let grouped = "^([0-9]+|[1-9][0-9]{0,2}([,'’ \u{00a0}\u{202f}])[0-9]{3}(\\2[0-9]{3})*)(\\.[0-9]{1,2})?$"
        guard cleaned.range(of: grouped, options: .regularExpression) != nil else { return nil }
        let parts = cleaned.filter { "0123456789.".contains($0) }.split(separator: ".")
        guard let whole = Int(parts[0]), whole <= largest else { return nil }
        var mongo = 0
        if parts.count == 2 {
            mongo = Int(parts[1])! * (parts[1].count == 1 ? 10 : 1)
        }
        var result = spell(whole, followed: true) + " төгрөг"
        if mongo > 0 { result += " " + spell(mongo, followed: true) + " мөнгө" }
        return result.prefix(1).uppercased() + result.dropFirst()
    }
}
