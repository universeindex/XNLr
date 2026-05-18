#if defined(__linux__)
#error "A bare-metal cross compiler is required to build XNLR. Your compiler is targetting Linux."
#endif

#if defined(__APPLE__)
#error "A bare-metal cross compiler is required to build XNLR. Your compiler is targetting macOS."
#endif

// Put a message at the top line of the VGA text-mode screen.
// This won't work if the display is not a VGA-compatible text-mode display...

#include <Kernel/Cstd/string.h>
#include <Kernel/XNLR.hpp>

#include <multiboot.h>

#include <limits.h>
#include <stdint.h>

extern inline unsigned char inportb(int portnum)
{
  unsigned char data = 0;
  __asm__ __volatile__("inb %%dx, %%al" : "=a"(data) : "d"(portnum));
  return data;
}

extern inline void outportb(int portnum, unsigned char data)
{
  __asm__ __volatile__("outb %%al, %%dx" ::"a"(data), "d"(portnum));
}

#define PORT 0x3f8 // COM1

static int init_serial()
{
  outportb(PORT + 1, 0x00); // Disable all interrupts
  outportb(PORT + 3, 0x80); // Enable DLAB (set baud rate divisor)
  outportb(PORT + 0, 0x03); // Set divisor to 3 (lo byte) 38400 baud
  outportb(PORT + 1, 0x00); //                  (hi byte)
  outportb(PORT + 3, 0x03); // 8 bits, no parity, one stop bit
  outportb(PORT + 2, 0xC7); // Enable FIFO, clear them, with 14-byte threshold
  outportb(PORT + 4, 0x0B); // IRQs enabled, RTS/DSR set
  outportb(PORT + 4, 0x1E); // Set in loopback mode, test the serial chip
  outportb(PORT + 0, 0xAE); // Send a test byte

  // Check that we receivesd the same test byte we sent
  if (inportb(PORT + 0) != 0xAE)
  {
    return 1;
  }

  // If serial is not faulty set it in normal operation mode:
  // not-loopback with IRQs enabled and OUT#1 and OUT#2 bits enabled
  outportb(PORT + 4, 0x0F);
  return 0;
}

void kprint(const char* msg)
{
  while (*msg != '\0')
  {
    outportb(PORT, *msg);
    msg++;
  }
}

void main64(int mb_magic, struct multiboot_info* mb_info_ptr)
{
  init_serial();
  kprint("\n\nI stuck my dick into a blender");

  kinit(mb_magic, mb_info_ptr);

  return;

  if (mb_magic != 0x2BADB002)
    return;

  volatile char* framebuffer;
  uint8_t bpp;
  uint16_t width, height;

  // First, check "framebuffer" information
  if (mb_info_ptr->flags & (1u << 12))
  {
    if (mb_info_ptr->framebuffer_type == MULTIBOOT_FRAMEBUFFER_TYPE_RGB)
    {
      framebuffer = (char*)mb_info_ptr->framebuffer_addr;
      bpp = mb_info_ptr->framebuffer_bpp;
      width = mb_info_ptr->framebuffer_width;
      height = mb_info_ptr->framebuffer_height;
    }
  }

  memset(framebuffer, INT_MAX, (width * height * bpp) / 8);

  for (;;)
    asm("hlt");

  // 2nd, Qemu generally always boots in 80x25 mode, standard VGA mode
  // (Qemu doesn't provide the framebuffer information, making this kludge necessary)
  /*if (!have_tm && (mb_info_ptr->flags & (1u << 9)))
  {
    char* bl_name = (char*)(uintptr_t)mb_info_ptr->boot_loader_name;
    if (bl_name[0] == 'q' && bl_name[1] == 'e' && bl_name[2] == 'm' && bl_name[3] == 'u' && bl_name[4] == 0)
    {
      tm = (char*)0xB8000;
      tm_pitch = 160;
      have_tm = 1;
    }
  }

  if (!have_tm)
  {
    return;
  }

  volatile char* ss = tm;
  for (int i = 0; i < sizeof(msg1) - 1; i++)
  {
    *ss++ = msg1[i];
    *ss++ = 0x40;
  }

  ss = tm + tm_pitch; // i.e. next line
  for (int i = 0; i < sizeof(msg2) - 1; i++)
  {
    *ss++ = msg2[i];
    *ss++ = 0x40;
    }*/

  return;
}
