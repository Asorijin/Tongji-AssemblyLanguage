#include <stdio.h>
#include <dos.h>

/* Set by the rewritten INT 4 (INTO) handler. */
volatile int overflow_flag = 0;

/* Rewritten INT 4 handler: called when OF=1 and the CPU
   executes INTO.  It records that an overflow happened. */
void interrupt far new_int4(void)
{
    overflow_flag = 1;
}

/* Print the current INT 4 vector from the real-mode IVT
   at physical address 0000:0010. */
void print_int4_vector(const char *label)
{
    unsigned int far *ivt =
        (unsigned int far *) MK_FP(0x0000, 0x0010);

    /* ivt[0] = offset, ivt[1] = segment */
    printf("%s %04X:%04X\n", label, ivt[1], ivt[0]);
}

int main(void)
{
    int a = 32767;
    int b = 1;
    int c;
    void interrupt (*old_int4)(void);

    print_int4_vector("INT 4 vector before:");

    /* 1) Use the default (empty) INT 4 handler.
       ADD AX,B makes OF=1; INTO invokes INT 4.
       We do NOT use JO/JNO. */
    overflow_flag = 0;
    asm mov ax, a;
    asm add ax, b;
    asm into;
    asm mov c, ax;
    printf("Default handler: overflow_flag=%d, wrapped result c=%d\n",
           overflow_flag, c);

    /* 2) Install our rewritten INT 4 handler. */
    old_int4 = getvect(4);
    setvect(4, new_int4);
    print_int4_vector("INT 4 vector after install:");

    overflow_flag = 0;
    asm mov ax, a;
    asm add ax, b;
    asm into;
    asm mov c, ax;
    printf("New INT 4 handler: overflow_flag=%d, wrapped result c=%d\n",
           overflow_flag, c);

    /* 3) Restore the original vector. */
    setvect(4, old_int4);
    print_int4_vector("INT 4 vector restored:");

    return 0;
}
