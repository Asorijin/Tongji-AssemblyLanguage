#include <stdio.h>

char *months[12] = {
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December"
};

int mdays[12] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

int is_leap(int y)
{
    return (y % 4 == 0 && y % 100 != 0) || y % 400 == 0;
}

int days_in_month(int y, int m)
{
    if (m == 2 && is_leap(y))
        return 29;
    return mdays[m - 1];
}

int first_weekday(int y, int m)
{
    int total = 0;
    int i;

    /* accumulate modulo 7: normal year +1, leap year +2 */
    for (i = 1900; i < y; i++)
        total += 1 + is_leap(i);
    for (i = 1; i < m; i++)
        total += days_in_month(y, i);
    return (total + 1) % 7;   /* 1900-01-01 is Monday (1) */
}

int main(void)
{
    int y, m, fd, dim, day, col, i;

    printf("Please input year (1900-2099): ");
    scanf("%d", &y);
    printf("Please input month (1-12): ");
    scanf("%d", &m);

    if (y < 1900 || y > 2099 || m < 1 || m > 12) {
        printf("Input error!\n");
        return 1;
    }

    fd = first_weekday(y, m);
    dim = days_in_month(y, m);

    printf("\n%d  %s\n", y, months[m - 1]);
    printf("Su Mo Tu We Th Fr Sa\n");

    for (i = 0; i < fd; i++)
        printf("   ");

    col = fd;
    for (day = 1; day <= dim; day++) {
        printf("%2d ", day);
        if (++col == 7) {
            printf("\n");
            col = 0;
        }
    }
    if (col != 0)
        printf("\n");

    return 0;
}
