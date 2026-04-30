    #include <stdlib.h>
    #include <string.h>
    #include "stack.h"

    void init_stack(struct stack_s * s)
    {
        s->data = NULL;
        s->size = 0;
        s->capacity = 0;
    }

    void push(struct stack_s * s, const char * val)
    {
        int new_cap = 0;

        if (s->size == s->capacity)
        {
            if (s->capacity == 0)
            {
                new_cap = 1;
            }
            else
            {
                new_cap = s->capacity * 2;
            }

            s->data = realloc(s->data, new_cap * sizeof(char *));
            if (s->data == NULL)
            {
                return;
            }

            s->capacity = new_cap;
        }

        s->data[s->size] = malloc(strlen(val) + 1);
        if (s->data[s->size] == NULL)
        {
            return;
        }

        strcpy(s->data[s->size], val);
        s->size++;
    }

    char* pop(struct stack_s * s)
    {
        if (s->size == 0)
        {
            return NULL;
        }


        return s->data[--s->size];
    }

    char* top(struct stack_s * s)
    {
        if (s->size == 0)
        {
            return NULL;
        }

        return s->data[s->size - 1];
    }

    int is_stack_empty(struct stack_s * s)
    {
        return s->size == 0;
    }

    void free_stack(struct stack_s * s)
    {
        int i = 0;

        for (i = 0; i < s->size; i++)
        {
            free(s->data[i]);
        }

        free(s->data);
        s->data = NULL;
        s->size = 0;
        s->capacity = 0;
    }
