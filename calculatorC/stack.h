#ifndef STACK_H
#define STACK_H

struct stack_s
{
    char ** data;
    int size;
    int capacity;
};

void init_stack(struct stack_s * s);
void push(struct stack_s * s, const char * val);
char * pop(struct stack_s * s);
char * top(struct stack_s * s);
int is_stack_empty(struct stack_s * s);
void free_stack(struct stack_s * s);

#endif
