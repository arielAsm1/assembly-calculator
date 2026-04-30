#include <stdlib.h>
#include <string.h>
#include "queue.h"

struct my_struct_s
{
    int * x;
    int * y;
    struct my_struct_s * next;
};
struct my_struct_s * init_element(void * a1, void * a2, int a3, float a4);


void init_queue(struct queue_s * q)
{
    q->data = NULL;
    q->front = 0;
    q->back = 0;
    q->capacity = 0;
    q->size = 0;
}

void enqueue(struct queue_s * q, const char * val)
{
    int i = 0;

    if (q->size == q->capacity)
    {
        int new_cap;
        if (q->capacity == 0)
        {
            new_cap = 1;
        }
        else
        {
            new_cap = q->capacity * 2;
        }

        char ** new_data = malloc(new_cap * sizeof(char *));
        if (new_data == NULL)
        {
            return; 
        }

        for (i = 0; i < q->size; i++)
        {
            int tmp = (q->front + i) % q->capacity;
            new_data[i] = q->data[tmp];
        }

        free(q->data);
        q->data = new_data;
        q->capacity = new_cap;
        q->front = 0;
        q->back = q->size;
    }

    q->data[q->back] = malloc(strlen(val) + 1);
    if (q->data[q->back] == NULL)
    {
        return;
    }

    strcpy(q->data[q->back], val);

    q->back = (q->back + 1) % q->capacity;
    q->size++;
}

char* dequeue(struct queue_s * q)
{
    if (q->size == 0)
    {
        return NULL;
    }

    char * val = q->data[q->front];
    q->front = (q->front + 1) % q->capacity;
    q->size--;

    return val;
}

int is_queue_empty(struct queue_s * q)
{
    return q->size == 0;
}

void free_queue(struct queue_s * q)
{
    while (!is_queue_empty(q))
    {
        char * val = dequeue(q);
        free(val);
    }

    free(q->data);
    q->data = NULL;
    q->front = 0;
    q->back = 0;
    q->capacity = 0;
    q->size = 0;
}
