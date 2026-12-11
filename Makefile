CC      ?= cc
CFLAGS  = -std=c11 -Wall -Wextra -pedantic -MMD -MP
SRC     = $(wildcard *.c)
OBJ     = $(SRC:%.c=build/%.o)
TARGET  = restaurant

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^

build/%.o: %.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	mkdir -p build

clean:
	rm -rf build $(TARGET)

-include $(OBJ:.o=.d)

.PHONY: all clean
