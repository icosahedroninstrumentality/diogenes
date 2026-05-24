#!/usr/bin/env sh
(
	cd temp
	nasm -f elf -o start.o ../source/start.asm
	gdc -fno-druntime -m32 -c ../source/*.d -o kernel.main.o -g
)
ld -melf_i386 -T source/linker.ld -o temp/kernel.bin temp/start.o temp/kernel.main.o
cp temp/kernel.bin diogenes