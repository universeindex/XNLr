#pragma once

#include <Kernel/MultibootData.hpp>
#include <Kernel/SerialConsole.hpp>
#include <multiboot.h>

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

  SerialConsole serialConsole;
};

}
