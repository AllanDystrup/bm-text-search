
A Tuned Boyer-Moore (TBM) algorithm for *fast* a string search.
-

FUNCTION
-
This module implements a compact, portable and *fast* BM algorithm (ie. a classic BM including a skip-loop)
for quickly finding a string of text in a larger text input stream.


ALGORITHM
-
Search algorithms have a common structure performing a repeated loop through a sequence of positions in the text 
being searched, and testing whether the search pattern does or does not match the text at each position :

     FOR pos in text DO {           // SEARCH LOOP:
	      skiploop                  // 1: skip past immediate mismatch
     	  match(pattern,text[pos])	// 2: compare pattern against text
	      pos += shift(pos, off)    // 3: text[pos+off] != pattern[off]
     }

Several choices of algorithm exist for the 3 steps of the search loop;
In the Tuned BM (TBM) algorithm we use the following components :

	(1) TBM skip  : A portable, *unrolled* variant of 'search forward'
	                for last (rightmost) char in the pattern; (i.e. a fast BM)
	(2) TBM match : test guard before forward (l->r) linear scan.
	(3) TBM shift : "mini Sunday DELTA-2(pattern)".

For a further description of these (and alternative) components: cf. the references given in the 
start comment block of the tbm.c module.


USAGE
-
Module tbm.c features the following public routines for performing fast string search in text :

	vBuildTBM() // prepare pattern for search function
	iRunTBM()   // perform search for pattern in text

See the headerfile tbm.h and the documentation in this file for a detailed description of the 
user accessible compile-time switches, datastructures and functions.

The module can also be compiled with the main test-driver (#define MAIN), in which case it can be used 
as a stand-alone utility for grep'ing a text string in an input stream:

	USAGE: tbm <pattern> <file>
	where       <pattern>  is string to find
	            <file>     is file to search
	example: tbm  fee  foo.bar  /* output all lines in 'foo.bar' that includes pattern 'fee' */


DISCLAIMER
-
The module contains highly optimized code for maximum speed; As a consequence the algorithms may not 
be immediately comprehensible. I have tried to counter this effect by an extensive documentation 
of the program, but if in doubt, please consult the references.

The code was developed in K&R/ANSI C back in 1992, but for fun I have now (as of 2025) ported it 
to C11 (ISO/IEC 2011) using the JetBrains CLion IDE. The code was developed and used in a commercial 
product runnable on DOS as well as UNIX (POSIX) machines. The product was based on lexical searching 
through large texts and thus required a *fast* algorithm, which back in those days implied (among other 
tricks) explicit loop unrolling and *register* type modifier.

With todays highly optimized compilers using inlining, peepholing, LTO and other wizzardry, this kind
of C-source optimization is probably not the way to go anymore, -- but it still works and could still
be interesting if nothing else, then for educational purposes...

