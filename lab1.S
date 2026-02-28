.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // Збереження регістрів

  mov  r0, #20 // a=20
  mov  r1, #13 // b=13
  mov  r2, #5 // c=5

  sub  r3, r0, r1 // r3=a-b
  mov  r4, #3 // множник 3
  mul  r3, r3, r4 // r3=(a-b)*3

  mov  r5, #1 // r5=1 (2^c)
  mov  r6, r2 // r6=c

pow_loop:
  cmp  r6, #0 // Умова завершення
  beq  pow_done
  lsls r5, r5, #1 // r5*=2
  subs r6, r6, #1 // r6--
  b    pow_loop

pow_done:
  add  r0, r3, r5 // r0=(a-b)*3 + 2^c

  pop  {r4, r5, r6, lr} // Відновлення регістрів
  bx   lr
