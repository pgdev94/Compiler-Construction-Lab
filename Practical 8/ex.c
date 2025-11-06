#include <stdio.h>

int main() {
    char buffer[100];
    printf("Enter something: ");
    fgets(buffer, sizeof(buffer), stdin);
    printf("You typed: %s", buffer);
    return 0;
}

