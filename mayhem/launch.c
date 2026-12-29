// Pass-through launcher used by mayhem/test.sh: exec's argv[1] with argv[2..].
// aqcc's tools are static -nostdlib binaries, so test.sh's sabotage check (LD_PRELOAD that
// neuters the project's own dynamic executables) could never reach them; running them through this
// dynamically linked launcher gives it something to neuter without changing what the tools do.
#include <unistd.h>
int main(int argc, char **argv)
{
    if (argc < 2) return 2;
    execv(argv[1], argv + 1);
    return 127;
}
