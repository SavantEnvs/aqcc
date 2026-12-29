// aqcc's own stdlib.c (not linked into the fuzz builds, which use libc) provides assert() as a plain
// function taking an int. libc has no such symbol, so provide it; abort() gives a real crash report
// instead of upstream's exit(1).
#include <stdlib.h>
void assert(int cond)
{
    if (!cond) abort();
}
