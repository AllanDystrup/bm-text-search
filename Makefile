#============================================================================#
# Project 		<bm-text-search>\TBM\MAKEFILE
#				For command-line build (i.e. outside the CLion IDE ninja env.)
#============================================================================#
# FUNCTION 	    Plain vanilla Makefile for proj. Tuned Boyer-Moore (tbm) search
# SYSTEM 	    Standard: ANSI/ISO C99 (1992); Ported to ISO/IEC C11 (2025).
#		        Tested on PC/MS DOS 5.0 (MSC 600A), Windows 10 and WSL/UBUNTU.
# SEE ALSO 	    tbm.c tbm.c
# PROGRAMMER 	Allan Dystrup.
# 		        COPYRIGHT (c) Allan Dystrup, 1991, 2025.
# VERSION 	    Revision 1.0 1992/03/20 13:40	 	Allan_Dystrup
#				   Initial revision
# 				Revision 1.8 2025/12/09 11:00	 	Allan_Dystrup
# 		           Port to UBUNTU  on Win.10 / WSL, Using CLion for Linux
# 				   Port to Win.10 native/terminal,  Using CLion for Windows
#=============================================================================

# BUILD CONFIG
HEADERS = tbm.h
TARGET = tbm
LIBS = -lm
CC = gcc
CFLAGS = -std=c11 -Wall

# TARGETS
.PHONY: default all clean
default: $(TARGET)
all: default

# FILES
OBJECTS = $(patsubst %.c, %.o, $(wildcard *.c))
HEADERS = $(wildcard *.h)

# COMPILE
%.o: %.c $(HEADERS)
	$(CC) $(CFLAGS) -c $< -o $@

.PRECIOUS: $(TARGET) $(OBJECTS)

# LINK
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS)  $(LIBS) -o $@

# TEST
test:
	./tbm p ./tbm.c

# CLEAN
clean:
	-rm -f *.o
	-rm -f $(TARGET)

# END makefile
#=============================================================================