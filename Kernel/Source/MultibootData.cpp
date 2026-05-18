#include <Kernel/MultibootData.hpp>
#include <Kernel/Panic.hpp>

constexpr int MULTIBOOT1_MAGIC = 0x2BADB002;

namespace XNLR
{

MultibootData::MultibootData(int mbMagic, const multiboot_info* mbInfoPtr)
  : mbMagic(mbMagic)
  , mbInfoPtr(mbInfoPtr)
{
  if (mbMagic != MULTIBOOT1_MAGIC)
    panic("Bootloader did not pass a valid header code");
}

}
