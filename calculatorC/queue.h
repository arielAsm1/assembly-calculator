#ifndef QUEUE_H
#define QUEUE_H

struct queue_s
{
    char ** data;
    int front;
    int back;
    int capacity;
    int size;
};

void init_queue(struct queue_s * q);
void enqueue(struct queue_s * q, const char * val);
char * dequeue(struct queue_s * q);
int is_queue_empty(struct queue_s * q);
void free_queue(struct queue_s * q);

#endif
