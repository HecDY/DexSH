#include "mutex.h"
#include "sched.h"

int mutex_lock(struct mutex *m)
{
    if (!m->owner) {
        m->owner = current_task;
        return 0;
    }
    current_task->state = TASK_BLOCKED;
    wait_queue_push(&m->waiters, current_task);
    if (current_task->prio > m->owner->prio)
        m->owner->prio = current_task->prio;
    sched_yield();
    return 0;
}

void mutex_unlock(struct mutex *m)
{
    struct task *next = wait_queue_pop(&m->waiters);
    m->owner = next;
    if (next) {
        next->state = TASK_READY;
        sched_wake(next);
    }
}
