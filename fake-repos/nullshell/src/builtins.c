#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
static int builtin_cd(char **argv) {
    const char *dir = argv[1] ? argv[1] : getenv("HOME");
    if (chdir(dir) != 0) perror("cd");
    return 1;
}
static int builtin_exit(char **argv) { (void)argv; exit(0); }
static int builtin_pwd(char **argv) {
    char cwd[512];
    (void)argv;
    if (getcwd(cwd, sizeof(cwd))) puts(cwd);
    return 1;
}
static struct { const char *name; int (*fn)(char **); } builtins[] = {
    {"cd", builtin_cd}, {"exit", builtin_exit}, {"pwd", builtin_pwd},
};
int run_builtin(char **argv) {
    for (size_t i = 0; i < sizeof(builtins) / sizeof(builtins[0]); i++)
        if (strcmp(argv[0], builtins[i].name) == 0)
            return builtins[i].fn(argv);
    return 0;
}
