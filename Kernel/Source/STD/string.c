#include <Kernel/STD/string.h>

// TODO optimize this
void* memcpy(void* restrict dest, const void* restrict src, size_t bytes)
{
  char* cdest = (char*)dest;
  char* csrc = (char*)src;

  size_t i = 0;
  while (i < bytes)
  {
    *cdest = csrc[i];
    i++;
  }

  return dest;
}

void* memccpy(void* restrict dest, const void* restrict src, int c, size_t bytes)
{
  unsigned char ucc = (unsigned char)c;

  char* cdest = (char*)dest;
  char* csrc = (char*)src;

  size_t i = 0;
  while (i < bytes)
  {
    *cdest = csrc[i];

    if ((unsigned char)csrc[i] == ucc)
      return cdest + 1;

    i++;
  }

  return NULL;
}

void* memmove(void* dest, const void* src, size_t bytes)
{
  // TODO put old memcpy here after optimizing it
  memcpy(dest, src, bytes);
}

/*int memcmp(const void* lhs, const void* rhs, size_t bytes)
{
  // ???????
  unsigned char* uclhs = (char*)lhs;
  unsigned char* ucrhs = (char*)rhs;
}*/

void* memset(void* s, int c, size_t n)
{
  unsigned char* p = s;
  while (n > 0)
  {
    *p = c;
    p++;
    n--;
  }
  return s;
};

// void* memset_explicit(void* s, int c, size_t n);

// Don't ever fucking use this
char* strcpy(char* restrict dest, const char* restrict src)
{
  size_t i = 0;
  while (*(src - 1) != '\0')
  {
    dest[i] = src[i];
    i++;
  }
  return dest;
};

char* strncpy(char* restrict dest, const char* restrict src, size_t bytes)
{
  size_t i = 0;
  while (*(src - 1) != '\0' && i < bytes)
  {
    dest[i] = src[i];
    i++;
  }
  return dest;
}

char* strdup(const char* s);
char* strndup(const char* s, size_t n);

char* strcat(char* restrict dest, const char* restrict src)
{
  while (*dest != '\0')
    dest++;

  // waiecrstgcrenirs
}

char* strncat(char* restrict s1, const char* restrict s2, size_t n);
int strcmp(const char* s1, const char* s2);
int strcoll(const char* s1, const char* s2);
int strncmp(const char* s1, const char* s2, size_t n);
size_t strxfrm(char* restrict s1, const char* restrict s2, size_t n);
void* memchr(void* s, int c, size_t n);
char* strchr(char* s, int c);
size_t strcspn(const char* s1, const char* s2);
char* strpbrk(char* s1, const char* s2);
char* strrchr(char* s, int c);
size_t strspn(const char* s1, const char* s2);
char* strstr(char* s1, const char* s2);
char* strtok(char* restrict s1, const char* restrict s2);
char* strerror(int errnum);
size_t strlen(const char* s);
size_t strnlen(const char* s, size_t n);
