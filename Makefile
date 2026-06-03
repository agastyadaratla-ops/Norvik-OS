CC = i686-elf-gcc
AS = i686-elf-as
CFLAGS = -ffreestanding -O2 -Wall

all: norvik.iso

boot/boot.o: boot/boot.s
	$(AS) boot/boot.s -o boot/boot.o

kernel/kernel.o: kernel/kernel.c
	$(CC) $(CFLAGS) -c kernel/kernel.c -o kernel/kernel.o

kernel.bin: boot/boot.o kernel/kernel.o linker.ld
	$(CC) -T linker.ld -o kernel.bin -ffreestanding -O2 \
	-nostdlib boot/boot.o kernel/kernel.o -lgcc

norvik.iso: kernel.bin
	cp kernel.bin iso/boot/
	grub-mkrescue -o norvik.iso iso

clean:
	rm -f boot/boot.o kernel/kernel.o kernel.bin norvik.iso