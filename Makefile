MCU = atmega32u4
F_CPU = 16000000
TARGET = app

SRC = *.c

CC = avr-gcc
OBJCOPY = avr-objcopy

CFLAGS = -mmcu=$(MCU) -DF_CPU=$(F_CPU)UL -Os -Wall
LDFLAGS = -mmcu=$(MCU)

all: $(TARGET).hex

$(TARGET).elf:
	$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $(TARGET).elf

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex -R .eeprom $(TARGET).elf $(TARGET).hex

size:
	avr-size $(TARGET).elf

upload:
	stty -F /dev/ttyACM0 1200
	sleep 1

	avrdude \
	-p atmega32u4 \
	-c avr109 \
	-P /dev/ttyACM0 \
	-b 57600 \
	-U flash:w:app.hex

dump:
	stty -F /dev/ttyACM0 1200
	sleep 1

	avrdude \
	-p atmega32u4 \
	-c avr109 \
	-P /dev/ttyACM0 \
	-b 57600 \
	-U flash:r:dump.hex:r

clean:
	rm -f *.elf *.hex
