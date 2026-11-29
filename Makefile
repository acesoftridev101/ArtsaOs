CXX = i686-elf-g++
AS  = i686-elf-as

CXXFLAGS = -std=gnu++17 -ffreestanding -O2 -Wall -Wextra \
           -fno-exceptions -fno-rtti -fno-stack-protector \
           -fno-pic -fno-pie -fno-threadsafe-statics \
           -fno-use-cxa-atexit -fno-builtin

TARGET_ISO = ArtsaOs.iso
TARGET_ELF = build/ArtsaOs.elf

all: $(TARGET_ISO)

build:
	mkdir -p build/isodir/boot/grub

build/boot.o: boot.s | build
	$(AS) --32 $< -o $@

build/ArtsaOs.o: ArtsaOs.cpp | build
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(TARGET_ELF): build/boot.o build/ArtsaOs.o linker.ld
	$(CXX) -T linker.ld -o $@ \
		-ffreestanding -nostdlib -no-pie -Wl,--build-id=none \
		build/boot.o build/ArtsaOs.o -lgcc

$(TARGET_ISO): $(TARGET_ELF) grub.cfg
	grub-file --is-x86-multiboot $(TARGET_ELF)
	cp $(TARGET_ELF) build/isodir/boot/ArtsaOs.elf
	cp grub.cfg build/isodir/boot/grub/grub.cfg
	grub-mkrescue -o $@ build/isodir

run: $(TARGET_ISO)
	qemu-system-i386 -cdrom $(TARGET_ISO)

clean:
	rm -rf build $(TARGET_ISO)

.PHONY: all clean run
  
