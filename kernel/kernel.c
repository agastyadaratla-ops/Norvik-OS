// Norvik kernel - version 0.0.1
// This is the first code that runs after the bootloader

// VGA text mode buffer lives at this memory address
unsigned char* video = (unsigned char*)0xB8000;

void print(const char* str) {
    int i = 0;
    int pos = 0;
    while(str[i] != '\0') {
        video[pos]   = str[i];  // the character
        video[pos+1] = 0x0F;    // white text on black background
        i++;
        pos += 2;
    }
}

void kernel_main(void) {
    // Clear the screen first
    int i;
    for(i = 0; i < 80*25*2; i++) {
        video[i] = 0;
    }

    // Print Norvik's first words
    print("Norvik 0.0.1");
    print(" - Welcome.");

    // Hang forever, kernel is running
    while(1) {}
}