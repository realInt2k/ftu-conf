# Define the assembler and linker
AS = as
LD = ld

# Define the source files and object files
SRCS = ftu-conf.s
OBJS = $(SRCS:.s=.o)

# Define the executable name
TARGET = ftu-conf

all: $(TARGET) run

# Rule to build the executable
$(TARGET): $(OBJS)
	$(LD) -o $(TARGET) $(OBJS)

run:
	@if test -f $(TARGET); then \
		./$(TARGET); \
	else \
		echo "Executable $(TARGET) not found. Please build it first."; \
		@exit 1; \
	fi

# Rule to assemble .S files into .o files
%.o: %.S
	$(AS) -g -o $@ $<

# Clean rule to remove generated files
clean:
	rm -f $(OBJS) $(TARGET)
