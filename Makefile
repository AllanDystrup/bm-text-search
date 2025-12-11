#============================================================================#
# Project 		<bm-text-search>\TBM\MAKEFILE
#				For command-line build (i.e. outside the CLion IDE ninja env.)
#============================================================================#
# FUNCTION 	    Plain vanilla Makefile for proj. Tuned Boyer-Moore (tbm) search
# SYSTEM 	    Standard: ANSI/ISO C99 (1992); Ported to ISO/IEC C11 (2025).
#		        Tested on PC/MS DOS 5.0 (MSC 600A), Windows 10 and WSL/UBUNTU.
# SEE ALSO 	    Modules  general.h error.h error.c stack.h stack.c bm.h bm.c
# PROGRAMMER 	Allan Dystrup.
# 		        COPYRIGHT (c) Allan Dystrup, 1991, 2025.
# VERSION 	    $Header: d:/cwk/kf/bm/RCS/makefile 1.1 92/10/25 17:03:29
#				Revision 1.1 1992/10/25 17:03	Allan_Dystrup
#					Initial version for DOS & POSIX UNIX.
#				Revision 1.2 2025/12/11 10:11	Allan Dystrup
# 		           Port to UBUNTU  on Win.10 / WSL, Using CLion for Linux
# 				   Port to Win.10 native/terminal,  Using CLion for Windows
#=============================================================================

# BUILD CONFIG
HEADERS = general.h error.h stack.h tbm.h
TARGET = bm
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
	./bm can /home/allan/CLionProjects/bm/bm.c

# CLEAN
clean:
	-rm -f *.o
	-rm -f $(TARGET)

# END makefile
#=============================================================================