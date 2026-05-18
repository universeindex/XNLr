#include <Kernel/XNLR.hpp>

namespace XNLR
{

XNLR::XNLR(MultibootData&& multibootData)
  : multibootData(multibootData)
{
  for (;;)
    asm("hlt");
}

XNLR::~XNLR() {}

}

void kinit(int mbMagic, struct multiboot_info* mbInfoPtr)
{
  XNLR::XNLR xnlr(XNLR::MultibootData(mbMagic, mbInfoPtr));
}
