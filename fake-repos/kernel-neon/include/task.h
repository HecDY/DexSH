#ifndef TASK_H
#define TASK_H
#include <stdint.h>
typedef enum { TASK_READY, TASK_RUNNING, TASK_BLOCKED, TASK_DEAD } task_state_t;
typedef struct task {
    uint32_t id;
    uint8_t priority;
    task_state_t state;
    uintptr_t stack_ptr;
    struct task *next;
} task_t;
void schedule(void);
task_t *task_create(void (*entry)(void), uint8_t priority);
#endif
