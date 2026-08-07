# NyxOS-Ada - a freestanding Ada Multiboot kernel (no GNAT runtime).
# Uses gcc-14 (matches the installed GNAT 14); GNAT requires the object be
# named after the unit, so the kernel object is kmain.o.
KERNEL   := nyxos-ada.elf
ADAFLAGS := -c -m32 -gnatp -fno-stack-protector -fno-pic

$(KERNEL): boot.o kmain.o linker.ld
	ld -m elf_i386 -T linker.ld -o $@ boot.o kmain.o
	@grub-file --is-x86-multiboot $@ && echo "multiboot: OK"

boot.o: boot.asm
	nasm -f elf32 $< -o $@

kmain.o: kmain.adb kmain.ads
	gcc-14 $(ADAFLAGS) kmain.adb

run: $(KERNEL)
	qemu-system-x86_64 -kernel $(KERNEL)

clean:
	rm -f *.o *.ali $(KERNEL)

.PHONY: run clean
