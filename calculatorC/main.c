#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "queue.h"
#include "shunting_yard.h"
#include "expression.h"

int main()
 {
    char expression[256];
    char * token = NULL;


    fgets(expression, sizeof(expression), stdin);
    expression[strcspn(expression, "\n")] = '\0';


    struct queue_s* output = (struct queue_s*)malloc(sizeof(struct queue_s));
    init_queue(output);

    shunting_yard(expression, output);

    /*while (!is_queue_empty(output))
    {
        token = dequeue(output);
        printf("%s ", token);
        free(token);
    }*/

    struct expr_node_s * res = build_expression_tree(output);
    print_infix(res);
    printf("\n");

    int num = calculate_expression_tree(res);
    printf("%d\n", num);

    return 0;
}
