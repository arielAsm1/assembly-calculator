#ifndef SHUNTING_YARD_H
#define SHUNTING_YARD_H

#include "queue.h"

void shunting_yard(char * expression, struct queue_s * output);
int is_operator(const char * token);

#endif