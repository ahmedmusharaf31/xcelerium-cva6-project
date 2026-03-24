CC = riscv64-unknown-elf-gcc
OBJCOPY = riscv64-unknown-elf-objcopy

CFLAGS = -march=rv64imac -mabi=lp64 -mcmodel=medany -nostdlib -nostartfiles -Wall
LDFLAGS = -T link.ld

TARGET = test

all: $(TARGET).elf

startup.o: startup.S
	$(CC) $(CFLAGS) -c startup.S

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

uart.o: uart.c
	$(CC) $(CFLAGS) -c uart.c

$(TARGET).elf: startup.o main.o uart.o
	$(CC) $(CFLAGS) $(LDFLAGS) startup.o main.o uart.o -o $(TARGET).elf

clean:
	rm -f *.o *.elf
