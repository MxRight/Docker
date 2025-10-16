#include <fcgi_stdio.h>

int main(void) {
    while (FCGI_Accept() >= 0) {
        printf("Content-type: text/html\r\n");
        printf("Status: 200 OK\r\n\r\n");
        printf("<title>Hello World</title>\n");
        printf("<h1>Hello, World!</h1>\n");
    }
    return 0;
}
