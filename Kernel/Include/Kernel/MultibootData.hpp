#pragma once

#include <multiboot.h>

namespace XNLR
{

class MultibootData
{
public:
  MultibootData(int mbMagic, const multiboot_info* mbIntoPtr);

  inline int getMbMagic() { return mbMagic; }
  inline const multiboot_info* getMbInfoPtr() const { return mbInfoPtr; }

private:
  int mbMagic;
  const multiboot_info* mbInfoPtr;
};

}
