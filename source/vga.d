module vga;

import core.volatile;

enum ubyte* vidmem = cast (ubyte*) 0xFFFF_8000_000B_8000; //Video memory address

// VGA Text Mode Color Attributes
enum Color : ubyte {
	Black        = 0,
	Blue         = 1,
	Green        = 2,
	Cyan         = 3,
	Red          = 4,
	Magenta      = 5,
	Brown        = 6,
	LightGrey    = 7,
	DarkGrey     = 8,
	LightBlue    = 9,
	LightGreen   = 10,
	LightCyan    = 11,
	LightRed     = 12,
	LightMagenta = 13,
	Yellow       = 14,
	White        = 15
}

void setChar (uint x, uint y, ubyte ch, Color fg = Color.White, Color bg = Color.Black) {
	volatileStore(vidmem + (x + y * 80) * 2, ch);
	volatileStore(vidmem + (x + y * 80) * 2 + 1, cast (ubyte) (fg | (bg << 4)));
}

void scroll () {
	for (int i = 0; i < 80*24*2; i++) {
		volatileStore(vidmem + i, volatileLoad(vidmem + i + 80 * 2));
	}
	clearLast();
}

void clearLast () {
	for (int i = 80*24*2; i < 80*25*2; i++) {
		volatileStore(vidmem + i, 0);
	}
}

void clearAll () {
	for (int i = 0; i < 80*25*2; i++) {
		volatileStore(vidmem + i, 0);
	}
}

void writeln (string str, Color fg = Color.White, Color bg = Color.Black) {
	scroll();

	string remainder = str;

	for (int i = 0; i < 80 && i < remainder.length; i++) {
		setChar(i, 24, remainder[i], fg, bg);
	}

	while (remainder.length > 80) {
		remainder = remainder[80 .. $];
		scroll();
		for (int i = 0; i < 80 && i < remainder.length; i++) {
			setChar(i, 24, remainder[i], fg, bg);
		}
	}
}