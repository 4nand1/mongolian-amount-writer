# Usgeer (Үсгээр)

<img src="icon.png" width="96" alt="Usgeer icon">

Мөнгөн дүнг монголоор үсгээр бичнэ. Гэрээ, нэхэмжлэх, баримт бичихэд.

`1,250,000` → **Нэг сая хоёр зуун тавин мянган төгрөг**

*Mongolian number-to-words for amounts of money, from any text field on macOS.*

## Хэрэглэх

- Menu bar цэснээс **Mac асахад нээх**-ийг идэвхжүүлж болно
- Ямар ч app дээр тоогоо **сонгоод** → баруун товч → **Services → Дүнг үсгээр бичих**. Тоо шууд үсгээр солигдоно.
- Эсвэл тоогоо copy хийгээд menu bar дээрх icon → **Хуулсан дүнг үсгээр болгох** → paste.
- `1500.50` → «Нэг мянга таван зуун төгрөг тавин мөнгө»

## Суулгах

Apple silicon болон Intel-д зориулж build хийсэн. Intel Mac дээр туршаагүй.

1. [Releases](../../releases)-ээс `Usgeer.zip` татаад задалж, `Usgeer.app`-ыг **Applications** хавтсанд зөө.
2. App notarize хийгдээгүй тул эхний удаа **System Settings → Privacy & Security → Open Anyway** дарна.
3. Services цэсэнд харагдахгүй бол **System Settings → Keyboard → Keyboard Shortcuts → Services → Text** дотор идэвхжүүл.

Эсвэл өөрөө build хийх: `./build.sh`

macOS 13+. Интернэт, нэмэлт зөвшөөрөл шаардахгүй.

## Төлөв

Дүрмийг нэг нийтлэгдсэн жишээтэй (1,250,000) тулгасан, бусад тестийн хариуг гараар зохиосон тул хэлний талаас нь бүрэн баталгаажаагүй. Services цэс болон menu-г гараар хараахан туршаагүй. Дүрэмд алдаа олбол issue нээнэ үү.

## More small Mac tools

- [Mixi](https://github.com/4nand1/mixi): per-app volume
- [TextCrop](https://github.com/4nand1/textcrop): copy text from anywhere on screen
- [Shahagch](https://github.com/4nand1/shahagch): shrink files to fit an upload limit
- [Bileg](https://github.com/4nand1/bileg): Mongolian lunar calendar

MIT
