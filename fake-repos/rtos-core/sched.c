#include "sched.h"

static struct task *run_queue[MAX_TASKS];
static int queue_len;

struct task *sched_pick_next(void)
{
    struct task *best = NULL;
    for (int i = 0; i < queue_len; i++) {
        struct task *t = run_queue[i];
        if (t->state != TASK_READY)
            continue;
        if (!best || t->deadline < best->deadline)
            best = t;
    }
    return best;
}

void sched_tick(void)
{
    struct task *next = sched_pick_next();
    if (next && next != current_task)
        context_switch(current_task, next);
}
