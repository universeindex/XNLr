#pragma once

namespace XNLR
{

// Initiate a kernel panic.
// This will halt the system without returning
void panic(const char* message);

}
