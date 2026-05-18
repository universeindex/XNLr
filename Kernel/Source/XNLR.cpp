#include <Kernel/XNLR.hpp>

namespace XNLR
{

XNLR::XNLR() {}

XNLR::~XNLR()
{
  for (;;)
    asm("hlt");
}

}
