#include <stdio.h>

int main(void)
{
    int line, i;
    char ch = 'a';

    for (line = 0; line < 2; line++) {
        for (i = 0; i < 13; i++) {
            putchar(ch);
            putchar(' ');
            ch++;
        }
        putchar('\n');
    }
    return 0;
}
