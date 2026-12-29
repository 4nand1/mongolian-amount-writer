import AppKit

func selftest() {
    var failed = false
    func expect(_ input: String, _ want: String?) {
        let got = Words.amount(input)
        if got != want { failed = true }
        print(got == want ? "PASS" : "FAIL", input.debugDescription, "→", got ?? "nil")
    }
    expect("1,250,000", "Нэг сая хоёр зуун тавин мянган төгрөг")
    expect("0", "Тэг төгрөг")
    expect("5", "Таван төгрөг")
    expect("10", "Арван төгрөг")
    expect("100", "Нэг зуун төгрөг")
    expect("1000", "Нэг мянган төгрөг")
    expect("2026", "Хоёр мянга хорин зургаан төгрөг")
    expect("3 500₮", "Гурван мянга таван зуун төгрөг")
    expect("101000", "Нэг зуун нэг мянган төгрөг")
    expect("2000000000", "Хоёр тэрбум төгрөг")
    expect("1000000000007", "Нэг их наяд долоон төгрөг")
    expect("1500.5", "Нэг мянга таван зуун төгрөг тавин мөнгө")
    expect("7.05", "Долоон төгрөг таван мөнгө")
    expect(" 1 250 000 төг.\n", "Нэг сая хоёр зуун тавин мянган төгрөг")
    expect("₮1'500", "Нэг мянга таван зуун төгрөг")
    expect("1,250.00 MNT", "Нэг мянга хоёр зуун тавин төгрөг")
    expect("1\u{00a0}000", "Нэг мянган төгрөг")
    // Not one clear number: a wrong amount on a contract is worse than none.
    for unclear in ["1,50", "5,5", "12 34", "100\n200", "100 200\n300", "1,2345", "1,000 000", "0,500", ",500", "₮", "1,,000", "5 төгрөг төгрөг"] { expect(unclear, nil) }
    for junk in ["", "abc", "-5", "1.234", "1.2.3", "12a", "1000000000000000", "١٢"] { expect(junk, nil) }
    let plain = [(5, "тав"), (20, "хорь"), (100, "нэг зуу"), (2026, "хоёр мянга хорин зургаа")]
    for (number, want) in plain where Words.spell(number) != want { failed = true; print("FAIL plain", number, Words.spell(number)) }
    let board = NSPasteboard(name: NSPasteboard.Name("usgeer-selftest"))
    board.clearContents()
    board.setString("42", forType: .string)
    let ok = App.convert(board) && board.string(forType: .string) == "Дөчин хоёр төгрөг"
    board.releaseGlobally()
    if !ok { failed = true }
    print(ok ? "PASS" : "FAIL", "service replaces text")
    exit(failed ? 1 : 0)
}

let arguments = CommandLine.arguments
if arguments.contains("--selftest") {
    selftest()
} else if arguments.count > 1, let words = Words.amount(arguments[1]) {
    print(words)
} else {
    let app = NSApplication.shared
    let delegate = App()
    app.delegate = delegate
    app.setActivationPolicy(.accessory)
    app.run()
}
