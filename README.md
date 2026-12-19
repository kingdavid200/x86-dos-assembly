# x86 DOS Assembly

16-bit x86 assembly programs I wrote in late 2023 while learning low-level programming. They run in real-mode DOS and talk to the hardware through BIOS and DOS interrupts: `INT 21h` for character and string output, `INT 10h` for cursor control, screen scrolling, colour attributes and writing strings with attributes.

They're coursework, so most are short drills. The four programs in `projects/` are the larger pieces. I've kept the code as I wrote it, bugs included, and listed the known ones below. The original files had my class details and university name in a few output strings; those strings have been replaced with neutral text, and nothing else in the logic was changed.

## Projects

| File | What it does |
|------|--------------|
| `projects/christmas-scene.asm` | Draws Santa riding a reindeer with a "MERRY CHRISTMAS" greeting, built from dozens of coloured `INT 10h` scroll-window rectangles plus `AH=13h` string writes. Turns off the blink bit (`AX=1003h`) to get bright background colours. |
| `projects/playing-cards.asm` | Draws a bordered window and four aces (hearts, diamonds, clubs, spades) using box-drawing characters and CP437 suit symbols, with red or black text on white cards. |
| `projects/ascii-table.asm` | Prints the printable ASCII range (`21h` to `7Eh`) as a colour-coded CHAR/HEX table with a legend for special characters, numbers and letters. |
| `projects/ascii-art.asm` | Prints a 22-line ASCII-art picture stored as `$`-terminated strings. |

![Christmas scene](screenshots/christmas-scene.png)
![Playing cards](screenshots/playing-cards.png)
![ASCII table](screenshots/ascii-table.png)

## Exercises

| File | Output |
|------|--------|
| `exercises/name-v1.asm`, `name-v2.asm` | Prints my name one character at a time with `INT 21h AH=02h` |
| `exercises/prog02.asm` | Green screen with a grey panel and a double-line box around three lines of text |
| `exercises/prog03.asm` | `AAAAAAAAAA` using `LOOP` |
| `exercises/prog04.asm` | `A` and `U` on separate lines |
| `exercises/prog05.asm` | `0123456789` |
| `exercises/prog06.asm` | `02468` |
| `exercises/prog07a.asm` | Vowels `AEIOU` |
| `exercises/prog07b.asm` | Consonants `BCDFGHJKLMNPQRSTVWXYZ` |
| `exercises/prog08a.asm` | `Hello World` with `INT 21h AH=09h` |
| `exercises/prog08b.asm` | Two strings on two lines |
| `exercises/prog09.asm` | Digits 0 to 9, one per line |
| `exercises/prog10.asm` | `A-Z`, `a-z` and `0-9` on three lines, using `CMP`/`JG` instead of `LOOP` |
| `exercises/prog11.asm` | Same as prog10 with labels, plus the special characters `!` to `/` |
| `exercises/prog12a.asm` | `0505050505` |
| `exercises/prog12b.asm` | Every third letter `A D G J M P S V Y` then `\`, one per line |
| `exercises/prog13.asm` | A five-row star triangle |
| `exercises/prog14.asm` | `01` to `09`, one per line |
| `exercises/prog15.asm` | `Aa` to `Zz` pairs, one per line |
| `exercises/prog16a.asm` | A run of dots (see known issues) |
| `exercises/prog16b.asm` | Alternating `.` and `:` |
| `exercises/prog16c.asm` | `AAAAAAAAAA` |
| `exercises/prog17a.asm` | Clears the screen and prints `A` at row 12, column 40 |
| `exercises/prog18.asm` | `0123456789` at row 12, column 40 |
| `exercises/prog19.asm` | A string at row 12, column 40 |
| `exercises/prog20.asm` | A header screen with text placed in the corners and centre |
| `exercises/prog21.asm` | Header screen plus a boxed list of upper case, lower case, digits and special characters |
| `exercises/prog22.asm` | Ten blinking `A`s with a colour attribute via `INT 10h AH=09h` |
| `exercises/prog23.asm` | Prints a word from a string stored backwards: each character is written at the same spot with a repeat count one less than the last, so the overlapping writes spell the word forwards |
| `exercises/prog24.asm` | The alphabet with vowels and consonants in different colours |

## Building and running

These target Turbo Assembler (TASM) and Turbo Link (TLINK), which aren't included here. Run them in DOSBox or any real-mode DOS environment:

```
TASM PROG05.ASM
TLINK PROG05.OBJ
PROG05.EXE
```

DOS uses 8.3 file names, so rename the longer files before assembling (for example `christmas-scene.asm` to `XMAS.ASM`). `TLINK` prints a harmless "No stack" warning for `name-v1.asm`, which has no `.STACK` directive.

Every program here was assembled with TASM and TLINK and run under DOSBox 0.74 in December 2026. The outputs in the tables above come from those runs. The screenshots were taken from the same runs. I haven't tested them on real hardware.

## Known issues

- `ascii-art.asm` calls `INT 21h AH=09h` once before `DX` points at the first string, so a stray line prints at the top and the last line of the picture never prints. It also uses line feeds without carriage returns, which only works because every line has the same width.
- `prog16a.asm` and `prog16b.asm` never set `CX` before `LOOP`, so the number of characters printed depends on whatever `CX` holds when the program starts.
- `prog16c.asm` reloads `DL` with `A` every pass, so it prints the same letter ten times rather than counting up.
- `prog21.asm`'s special-characters string contains a `$`, which ends the `AH=09h` print early, and some of the text runs past the box.
- `prog22.asm` and `prog23.asm` use attribute `9Eh`, which is blinking yellow on blue, not green and cyan as the comments say.
