#pragma once

namespace XNLR
{

class SerialConsole
{
public:
  static constexpr int PORT = 0x3F8;

  SerialConsole();

  void putChar(char c);
  void putString(const char* str);

  inline bool isAvailable() const { return available; }

private:
  bool available = false;
};

}
