// Compiles one Objective-C case with the stock clang, captures its LLVM IR
// and assembly, compares them with the golden files, and lists what the
// output takes from outside: the runtime's symbols.
#pragma once

#include <ostream>
#include <set>
#include <string>
#include <vector>

struct Case {
    std::string name;                 // golden files: golden/NAME.ll, NAME.s
    std::string file;                 // source in cases/
    std::vector<std::string> flags;   // added to the common flags
    std::vector<std::string> symbols; // undefined symbols the object must have
    std::vector<std::string> absent;  // undefined symbols it must not have
    std::vector<std::string> sections;// sections the IR must use
    std::string target = "";          // empty: OBJC_TARGET
    std::string error = "";           // non-empty: clang must fail with this text
    bool ir_only = false;             // the target has no backend in this clang:
                                      // no assembly; symbols from the IR
};

// For gtest's messages.
inline void PrintTo(const Case &c, std::ostream *os) { *os << c.name; }

struct Output {
    bool ok = false;           // clang succeeded
    std::string diagnostics;   // clang's stderr
    std::string ir;            // normalized LLVM IR
    std::string as;            // normalized assembly
    std::set<std::string> undefined; // undefined symbols of the object (nm -u)
    std::set<std::string> sections;  // sections of globals in the IR
};

// Compiles c to IR, to assembly and to an object; lists the object's
// undefined symbols and the IR's sections. Nothing is linked. With
// ir_only, the undefined symbols are the IR's declarations and external
// globals; ARC calls, lowered only by the backend, are then missing.
Output Compile(const Case &c);

// The runtime's symbols of o: its undefined symbols less the cases' own
// helpers (t_*), with class, protocol and ivar names replaced by *
// (._OBJC_CLASS_NSNumber is ._OBJC_CLASS_*).
std::set<std::string> RuntimeSymbols(const Output &o);

// Compares text with golden/NAME.EXT, or rewrites the file when the
// environment has UPDATE_GOLDEN=1. Returns an empty string on a match,
// else a description of the first difference.
std::string CheckGolden(const std::string &name, const std::string &ext,
                        const std::string &text);

std::string ReadFile(const std::string &path);
