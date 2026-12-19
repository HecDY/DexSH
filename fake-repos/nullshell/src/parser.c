#include <ctype.h>
#include <string.h>
#define MAX_TOKENS 32
typedef struct { char *argv[MAX_TOKENS]; int argc; int background; } command_t;
int parse_command(char *line, command_t *cmd) {
    cmd->argc = 0;
    cmd->background = 0;
    char *p = line;
    while (*p && cmd->argc < MAX_TOKENS - 1) {
        while (isspace((unsigned char)*p)) p++;
        if (!*p) break;
        if (*p == '&') { cmd->background = 1; break; }
        cmd->argv[cmd->argc++] = p;
        while (*p && !isspace((unsigned char)*p)) p++;
        if (*p) *p++ = '\0';
    }
    cmd->argv[cmd->argc] = NULL;
    return cmd->argc;
}
