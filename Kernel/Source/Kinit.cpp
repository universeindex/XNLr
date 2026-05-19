#include <Kernel/Kinit.h>
#include <Kernel/XNLR.hpp>

void kinit(int mbMagic, struct multiboot_info* mbInfoPtr)
{
  XNLR::XNLR xnlr(XNLR::MultibootData(mbMagic, mbInfoPtr));
}
