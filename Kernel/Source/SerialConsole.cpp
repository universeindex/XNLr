#include <Kernel/SerialConsole.hpp>

namespace XNLR
{

static inline unsigned char inb(int port)
{
  unsigned char data = 0;
  __asm__ __volatile__("inb %%dx, %%al" : "=a"(data) : "d"(port));
  return data;
}

static inline void outb(int port, unsigned char data)
{
  __asm__ __volatile__("outb %%al, %%dx" ::"a"(data), "d"(port));
}

SerialConsole::SerialConsole()
{
  outb(PORT + 1, 0x00);
  outb(PORT + 3, 0x80);
  outb(PORT + 0, 0x03);
  outb(PORT + 1, 0x00);
  outb(PORT + 3, 0x03);
  outb(PORT + 2, 0xC7);
  outb(PORT + 4, 0x08);
  outb(PORT + 4, 0x1E);
  outb(PORT + 0, 0xAE);

  if (inb(PORT) != 0xAE)
  {
    available = false;
    return;
  }

  outb(PORT + 4, 0x0F);
  available = true;

  putString("\r\nSerial text console OK\n\r");
}

void SerialConsole::putChar(char c)
{
  if (available)
    outb(PORT, c);
}

void SerialConsole::putString(const char* str)
{
  if (available)
  {
    while (*str != '\0')
    {
      outb(PORT, *str);
      str++;
    }
  }
}

}
