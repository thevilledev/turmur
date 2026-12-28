# Playing and exporting animations

After [building turmur](../README.md#run-the-gallery), run `./turmur` for
the built-in gallery or pass pictures in the order you want them to appear.

```sh
./turmur pictures/ship.txt pictures/whale.txt
./turmur --text HELLO --text WORLD --once
ls -l | ./turmur - pictures/ship.txt
```

Use `-` to read one picture from standard input. Playback loops by default.
With `--once`, turmur leaves the last picture on screen. If you redirect
standard output, you get the last picture as plain text.

Press `Space` to pause or resume. Press `n` to start the next flight or
land immediately mid-flight. Quit with `q`, `Esc` or `Ctrl-C`.

## Make your own pictures

A picture is a plain UTF-8 text file. Spaces are empty and everything else flies.

- Margins are ignored. Pictures are centred on each other.
- Pictures can differ in size. Characters split when the next picture needs
  more of them and merge when it needs fewer.
- Shapes with solid areas look best. A few hundred characters is a good size.
- Tabs stop every eight columns. Files with colour codes are refused.

The four drawings in [`pictures/`](../pictures) are a good place to start.

## Limits

- The window must be at least as big as the largest picture. If it isn't,
  turmur says what size it needs and continues once you resize.
- A picture can have up to 10,000 characters, 1,000 columns and 1,000 rows.
- Chinese, Japanese and Korean characters and emoji take two columns. A
  terminal that disagrees on a character's width will show it out of line.
- `--text` knows A-Z, 0-9 and `! ? . , : - + / & ' #`.

## Export

```sh
./turmur --text HELLO pictures/whale.txt -o hello.svg
./turmur --text HELLO --text WORLD --once -o greeting.cast
```

The file extension selects the format. Embed the SVG in a GitHub README
with `![HELLO turns into a whale](hello.svg)`. It needs no scripts or fonts.
Open the cast with `asciinema play greeting.cast`.

## Options

| Option | Meaning |
| --- | --- |
| `-t`, `--text TEXT` | Add TEXT in big letters. Repeat it, and mix it with files |
| `--once` | Stop after the last picture instead of starting over |
| `--hold SECONDS` | Rest on each picture (0–60, default 1.5) |
| `--flight SECONDS` | Time for each change (0.1–60, default 1.7) |
| `--fps N` | Frames per second (1–120, default 30 live or 20 in files) |
| `--color WHEN` | `auto`, `always` or `never`. `auto` obeys `NO_COLOR` |
| `-o`, `--output FILE` | Write `FILE.svg`, or `FILE.cast` for asciinema players |
| `--stats` | Print planning times and average trips instead of playing or exporting |

Run `./turmur --help` for examples or `./turmur --version` for the version.
