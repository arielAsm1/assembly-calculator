#include <stdlib.h>
#include <string.h>
#include "stack.h"
#include "shunting_yard.h"

int is_operator(const char * token)
{
    return (
        strcmp(token, "+") == 0 ||
        strcmp(token, "-") == 0 ||
        strcmp(token, "/") == 0 ||
        strcmp(token, "*") == 0
    );
}

static int precedence(const char * operator)
{
    if((strcmp(operator, "+") == 0) || (strcmp(operator, "-") == 0))
    {
        return 1;
    }
    
    if((strcmp(operator, "*") == 0) || (strcmp(operator, "/") == 0))
    {
        return 2;
    }

    return 0;
}

static int is_left_parentheses(char * token)
{
    return strcmp(token, "(") == 0;
}

static int is_right_parentheses(char * token)
{
    return strcmp(token, ")") == 0;
}

static char * get_token(char **p) 
{
    while (**p == ' ')
    { 
        (*p)++;
    }

    if (**p == '\0') 
    {
        return NULL;
    }

    char * token = (char *)malloc(sizeof(char) * 2);
    token[0] = **p;
    token[1] = '\0';
    (*p)++;
    
    if (token[0] >= '0' && token[0] <= '9') 
    {
        while (**p >= '0' && **p <= '9') 
        {
            token = realloc(token, strlen(token) + 2);
            token[strlen(token) + 1] = '\0';
            token[strlen(token)] = **p;
            (*p)++;
        }
    }

    return token;
}


void shunting_yard(char * expression, struct queue_s * output)
{
    struct stack_s op_stack;
    init_stack(&op_stack);

    char * p = expression;
    char * token = NULL;

    while ((token = get_token(&p)) != NULL)
    {
        if (is_operator(token)) 
        {
            while (!is_stack_empty(&op_stack)) 
            {
                const char *top_op = top(&op_stack);

                if (is_operator(top_op) && precedence(token) <= precedence(top_op))
                {
                    enqueue(output, pop(&op_stack));
                } 
                else 
                { 
                    break;
                }
            }
            push(&op_stack, token);
        }
        else if (is_left_parentheses(token))
        {
            push(&op_stack, token);
        }
        
        else if (is_right_parentheses(token)) 
        {
            while (!is_stack_empty(&op_stack) && !is_left_parentheses(top(&op_stack)))
            {
                enqueue(output, pop(&op_stack));
            }
            
            if (!is_stack_empty(&op_stack) && is_left_parentheses(top(&op_stack)))
            {
                free(pop(&op_stack));
            }
        }
        else 
        {
            enqueue(output, token);
        }
    }

    while (!is_stack_empty(&op_stack)) 
    {
        enqueue(output, pop(&op_stack));
    }

    free_stack(&op_stack);
}