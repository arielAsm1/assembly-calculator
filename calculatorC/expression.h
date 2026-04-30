#ifndef EXPRESSION_H
#define EXPRESSION_H
#include "queue.h"

struct expr_node_s
{
    char * value;
    struct expr_node_s * left;
    struct expr_node_s * right;
};

struct expr_node_s * build_expression_tree(struct queue_s * output);

void free_expression_tree(struct expr_node_s * root);

void print_infix(struct expr_node_s * root);

int calculate_expression_tree(struct expr_node_s * root);

#endif