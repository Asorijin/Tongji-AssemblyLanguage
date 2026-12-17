#include <stdio.h>

/* 101 rows x 24 decimal digits, little-endian */
unsigned char res[101][24];
unsigned char flag[101];

void fib(int n)
{
    int i, s, carry;

    if (n <= 1)
        return;
    if (flag[n])
        return;

    fib(n - 1);
    fib(n - 2);

    carry = 0;
    for (i = 0; i < 24; i++) {
        s = res[n - 1][i] + res[n - 2][i] + carry;
        res[n][i] = s % 10;
        carry = s / 10;
    }
    flag[n] = 1;
}

int main(void)
{
    int n, i;

    res[1][0] = 1;
    flag[0] = 1;
    flag[1] = 1;

    printf("Please input n (1-100): ");
    scanf("%d", &n);
    if (n < 1 || n > 100) {
        printf("Input error!\n");
        return 1;
    }

    fib(n);

    i = 23;
    while (i > 0 && res[n][i] == 0)
        i--;
    for (; i >= 0; i--)
        putchar(res[n][i] + '0');
    putchar('\n');
    return 0;
}
