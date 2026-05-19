#include <Kernel/Panic.hpp>

namespace XNLR
{

void panic(const char* message)
{
  for (;;)
    asm("hlt");
}

}
