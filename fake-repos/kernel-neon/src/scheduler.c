#include <stddef.h>
#include "task.h"
#define MAX_TASKS 64
static task_t *run_queue[MAX_TASKS];
static task_t *current;
static uint32_t tick_count;
static task_t *pick_next(void) {
    task_t *best = NULL;
    for (int i = 0; i < MAX_TASKS; i++) {
        task_t *t = run_queue[i];
        if (!t || t->state != TASK_READY) continue;
        if (!best || t->priority > best->priority) best = t;
    }
    return best;
}
void schedule(void) {
    task_t *next = pick_next();
    if (!next || next == current) return;
    next->state = TASK_RUNNING;
    context_switch(current, next);
    current = next;
}
void timer_tick(void) {
    if (++tick_count % 10 == 0) schedule();
}
