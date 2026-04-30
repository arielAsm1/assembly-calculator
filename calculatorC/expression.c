#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "expression.h"
#include "queue.h"
#include "stack.h"
#include "shunting_yard.h" 


struct expr_node_s * build_expression_tree(struct queue_s * output) 
{
    int size = 128;
    struct expr_node_s ** tree = malloc(size * sizeof(struct expr_node_s *));
    if (!tree) 
    {
        return NULL;
    }

    int top = -1;
    int i = 0;  

    while (!is_queue_empty(output))
    {
        char * token = dequeue(output);

        struct expr_node_s * node = malloc(sizeof(struct expr_node_s));
        if (!node) 
        {
            for (i = 0; i <= top; i++) 
            {
                free(tree[i]->value);
                free(tree[i]);
            }

            free(tree);
            return NULL;
        }

        node->value = token;
        node->left = NULL;
        node->right = NULL;

        if (is_operator(token)) 
        {
            if (top < 1) 
            { 
                free(node);
                for (i = 0; i <= top; i++) 
                {
                    free(tree[i]->value);
                    free(tree[i]);
                }
                
                free(tree);
                return NULL;
            }

            node->right = tree[top--];
            node->left = tree[top--];
        }

        if (top + 1 >= size) 
        {
            size *= 2;
            struct expr_node_s ** new_tree = realloc(tree, size * sizeof(struct expr_node_s *));
            if (!new_tree) 
            {
                free(node);
                for (i = 0; i <= top; i++) 
                {
                    free(tree[i]->value);
                    free(tree[i]);
                }

                free(tree);
                return NULL;
            }
            tree = new_tree;
        }

        tree[++top] = node;
    }

    if (top != 0)
    {
        for (i = 0; i <= top; i++) 
        {
            free(tree[i]->value);
            free(tree[i]);
        }

        free(tree);
        return NULL;
    }

    struct expr_node_s *root = tree[top];
    free(tree);

    return root;
}

void free_expression_tree(struct expr_node_s * root)
{
    if(!root)
    {
        return;
    }

    free_expression_tree(root->left);
    free_expression_tree(root->right);

    free(root->value);
    free(root);
    return;
}

void print_infix(struct expr_node_s * root)
{
    if(!root)
    {
        return;
    }

    int parens = is_operator(root->value);

    if(parens == 1)
    {
        printf("(");
    }

    print_infix(root->left);
    printf("%s", root->value);
    print_infix(root->right);
    
    if(parens == 1)
    {
        printf(")");
    }

    return;
}

int calculate_expression_tree(struct expr_node_s * root)
{
    if(!root)
    {
        return 0;
    }

    if(!is_operator(root->value))
    {
        return atoi(root->value);
    }

    int left = calculate_expression_tree(root->left);
    int right = calculate_expression_tree(root->right);

    if(strcmp(root->value, "+") == 0)
    {
        return left + right;
    }
    else if(strcmp(root->value, "-") == 0)
    {
        return left - right;
    }
    if(strcmp(root->value, "*") == 0)
    {
        return left * right;
    }
    if(strcmp(root->value, "/") == 0)
    {
        if(right == 0)
        {
            printf("dividing by 0");
            exit;
        }

        return left / right;
    }
}