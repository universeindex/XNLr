#pragma once

#include <Kernel/MultibootData.hpp>
#include <multiboot.h>

#if defined(__cplusplus)

namespace XNLR
{

class XNLR
{
public:
  XNLR(MultibootData&& multibootData);
  ~XNLR();

  const MultibootData& getMultibootData();

private:
  const MultibootData multibootData;
};

}

extern "C"
{
#endif
  void kinit(int mb_magic, struct multiboot_info* mb_info_ptr);

#if defined(__cplusplus)
}
#endif
