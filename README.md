# Mongolian Amount Writer (Usgeer)

<img src="icon.png" width="96" alt="Usgeer icon">

Writes amounts of money in Mongolian words, from any text field on macOS. Handy for contracts, invoices and official documents.

`1,250,000` → **Нэг сая хоёр зуун тавин мянган төгрөг**

## Usage

- Enable **Open at login** from the menu bar menu if you want it always available
- In any app, **select** the number → right-click → **Services → Дүнг үсгээр бичих** ("Write amount in words"). The number is replaced with the words.
- Or copy the number, click the menu bar icon → **Хуулсан дүнг үсгээр болгох** ("Convert copied amount") → paste.
- `1500.50` → «Нэг мянга таван зуун төгрөг тавин мөнгө»
- Anything that is not clearly one amount, such as `1,50` or two numbers copied together, is left as it is.

## Install

Built for Apple silicon and Intel. Not tested on an Intel Mac.

1. Download `Usgeer.zip` from [Releases](../../releases), unzip it and move `Usgeer.app` to the **Applications** folder.
2. The app is not notarized, so the first time go to **System Settings → Privacy & Security → Open Anyway**.
3. If it does not show up in the Services menu, enable it under **System Settings → Keyboard → Keyboard Shortcuts → Services → Text**.

Or build it yourself: `./build.sh`

macOS 13+. Works offline, no extra permissions needed.

## Status

The rules were checked against one published example (1,250,000) and the other test answers were written by hand, so the Mongolian wording is not fully verified. The Services menu and the menu bar menu have not been tested by hand yet. If you find a mistake in the rules, please open an issue.

## More small Mac tools

- [Mixi](https://github.com/4nand1/mixi): per-app volume
- [TextCrop](https://github.com/4nand1/textcrop): copy text from anywhere on screen
- [File Shrinker](https://github.com/4nand1/file-shrinker): shrink files to fit an upload limit
- [Mongolian Lunar Calendar](https://github.com/4nand1/mongolian-lunar-calendar): Bileg, the Mongolian lunar calendar

MIT

## Design

The rules shared by all these tools: [DESIGN.md](DESIGN.md).
