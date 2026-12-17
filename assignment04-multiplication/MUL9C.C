#include <stdio.h>

int main(void)
{
    int a, b, p;

    printf("The 9mul9 table:\n");
    for (a = 9; a >= 1; a--) {
        for (b = 1; b <= a; b++) {
            p = a * b;
            printf("%d*%d=%d", a, b, p);
            if (p < 10)
                printf("   ");   /* 5 chars + 3 spaces = width 8 */
            else
                printf("  ");    /* 6 chars + 2 spaces = width 8 */
        }
        printf("\n");
    }
    return 0;
}
