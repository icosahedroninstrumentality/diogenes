module kernel.main;
import core.volatile;
import vga;

extern (C) void kmain (uint magic, uint addr) {
	vga.clearAll();

	vga.writeln("Hello from Diogenes!");

	for (;;) {}
}
