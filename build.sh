#!/bin/bash



nasm -f elf -o o_files/test.o test.s
nasm -f elf -o o_files/alignment.o allocator/alignment.s
nasm -f elf -o o_files/free_list.o allocator/free_list.s
nasm -f elf -o o_files/malloc.o allocator/malloc.s
nasm -f elf -o o_files/memory.o allocator/memory.s
nasm -f elf -o o_files/flags.o allocator/flags.s
nasm -f elf -o o_files/free.o allocator/free.s
nasm -f elf -o o_files/dequeue.o queue/dequeue.s
nasm -f elf -o o_files/enqueue.o queue/enqueue.s
nasm -f elf -o o_files/queue_free.o queue/queue_free.s
nasm -f elf -o o_files/queue_init.o queue/queue_init.s
nasm -f elf -o o_files/queue_is_empty.o queue/queue_is_empty.s
nasm -f elf -o o_files/stack_init.o stack/stack_init.s
nasm -f elf -o o_files/stack_is_empty.o stack/stack_is_empty.s
nasm -f elf -o o_files/stack_pop.o stack/stack_pop.s
nasm -f elf -o o_files/stack_push.o stack/stack_push.s
nasm -f elf -o o_files/stack_top.o stack/stack_top.s
nasm -f elf -o o_files/shunting_yard.o shunting_yard.s
nasm -f elf -o o_files/tokenizer.o tokenizer.s
nasm -f elf -o o_files/build_expression_tree.o build_expression_tree.s
nasm -f elf -o o_files/calculation.o calculation.s

ld -m elf_i386 -o test o_files/calculation.o o_files/build_expression_tree.o o_files/tokenizer.o o_files/test.o o_files/alignment.o o_files/free_list.o o_files/malloc.o o_files/memory.o o_files/flags.o o_files/free.o o_files/dequeue.o o_files/enqueue.o o_files/queue_free.o o_files/queue_init.o o_files/queue_is_empty.o o_files/stack_init.o o_files/stack_is_empty.o o_files/stack_pop.o o_files/stack_push.o o_files/stack_top.o o_files/shunting_yard.o
