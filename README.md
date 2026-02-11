```
 
 Bibliographic search
 -
An elementary problem in information retrieval is searching for a specific substring or "pattern" 
(length p) in a larger string of text (length t), where pattern and text are composed of characters
from a fixed alphabet(length a).

The Boyer-More (BM) algorithm  is a good candidate for a simple bibliographic *one-word* search text search. 
The "sublinear" search time of predefined shift functions makes BM more than three times as fast as SF 
(Straight Forward) or KMP (Knuth-Morris-Pratt) algorithms in most practical situations, and with the same 
desirable worst-case performance as KMP.

Pros & Cons
-
With a small modification of the original BM algorithm, it is even possible to get a simpler and faster 
implementation that does not depend on a specific pattern scan order and thus may be coded to avoid 
backtracking! The advantage of BM increases with the length of the search pattern (p) and of the 
alphabet (a). A bibliographic search for a long keyword or phrase in a text over the full (255 char) 
alphabet is an ideal application for BM. 

BM, however, has one drawback : it can not easily be extended to search for *multiple* patterns in a text. 
For this type of application it is better to use the technique applied by KMP: building a transition graph 
(also called a "Finite State Automaton") to perform the search. This is precisely the scope of the Aho-Corasic 
algorithm for multiple string search (see my project: ac-text-search here at GitHub).

```
