#include <Kernel/XNLR.hpp>

namespace XNLR
{

char binToHex(const char*) {}

XNLR::XNLR(MultibootData&& multibootData)
  : multibootData(multibootData)
{
  serialConsole.putString("\r\n==== XNLr Kernel Booting ====\n\r");

  serialConsole.putString("framebuffer address: 0b");
  for (short i = 63; i >= 0; i--)
    serialConsole.putChar((this->multibootData.getMbInfoPtr()->framebuffer_addr & (1 << i)) > 0 ? '1' : '0');
}

XNLR::~XNLR()
{
  serialConsole.putString("\r\nHalting now.\n\r");

  for (;;)
    asm("hlt");
}

}
