#include "harness.h"

#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <regex>
#include <sstream>

namespace fs = std::filesystem;

std::string ReadFile(const std::string &path)
{
    std::ifstream in(path, std::ios::binary);
    std::stringstream ss;
    ss << in.rdbuf();
    return ss.str();
}

static void WriteFile(const std::string &path, const std::string &text)
{
    std::ofstream out(path, std::ios::binary);
    out << text;
}

static std::string Quote(const std::string &s)
{
    std::string q = "'";
    for (char ch : s) {
        if (ch == '\'')
            q += "'\\''";
        else
            q += ch;
    }
    return q + "'";
}

// Lines that tell about the build, not about the code: dropped, so that the
// goldens do not depend on paths or the compiler's version string.
static std::string Normalize(const std::string &text)
{
    static const std::regex drop(
        R"(^(; ModuleID = .*|source_filename = .*|!llvm\.ident = .*|!\d+ = !\{!".*clang version.*"\}|\s*\.file\s.*|\s*\.ident\s.*)$)");
    std::istringstream in(text);
    std::string line, out;
    while (std::getline(in, line)) {
        if (std::regex_match(line, drop))
            continue;
        out += line + "\n";
    }
    return out;
}

static int Run(const Case &c, const std::string &mode, const std::string &out,
               const std::string &err)
{
    std::string target = c.target.empty() ? OBJC_TARGET : c.target;
    std::string cmd = std::string("cd ") + Quote(CASES_DIR) + " && " + Quote(OBJC_CLANG);
    bool cxx = c.file.size() > 3 && c.file.substr(c.file.size() - 3) == ".mm";
    cmd += cxx ? " -x objective-c++" : " -x objective-c";
    cmd += " -target " + target;
    cmd += " -fobjc-runtime=gnustep-2.0 -fobjc-exceptions -fblocks";
    cmd += " -fno-ident -nostdinc -I.";
    cmd += " -fno-color-diagnostics -fno-caret-diagnostics";
    for (const auto &f : c.flags)
        cmd += " " + Quote(f);
    cmd += " " + mode + " " + Quote(c.file) + " -o " + Quote(out) + " 2>" + Quote(err);
    return std::system(cmd.c_str());
}

Output Compile(const Case &c)
{
    Output o;
    fs::create_directories(OUT_DIR);
    std::string base = std::string(OUT_DIR) + "/" + c.name;
    int rc = Run(c, "-S -emit-llvm", base + ".ll", base + ".err");
    o.diagnostics = ReadFile(base + ".err");
    if (rc != 0)
        return o;
    o.ir = Normalize(ReadFile(base + ".ll"));
    std::istringstream in(o.ir);
    std::string line;
    std::smatch m;
    static const std::regex section(R"re(, section "([^"]+)")re");
    static const std::regex declare(R"re(^declare .*?@([-A-Za-z$._0-9]+)\()re");
    static const std::regex external(R"re(^@("[^"]*"|[-A-Za-z$._0-9]+) = (?:external|extern_weak) )re");
    while (std::getline(in, line)) {
        if (line.rfind("@", 0) == 0 && std::regex_search(line, m, section))
            o.sections.insert(m[1]);
        if (!c.ir_only)
            continue;
        if (std::regex_search(line, m, declare) && m.str(1).rfind("llvm.", 0) != 0)
            o.undefined.insert(m[1]);
        else if (std::regex_search(line, m, external))
            o.undefined.insert(m[1]);
    }
    if (c.ir_only) {
        o.ok = true;
        return o;
    }

    if (Run(c, "-S", base + ".s", base + ".err") != 0 ||
        Run(c, "-c", base + ".o", base + ".err") != 0) {
        o.diagnostics += ReadFile(base + ".err");
        return o;
    }
    std::string nm = Quote(OBJC_NM) + " -u " + Quote(base + ".o") + " >" + Quote(base + ".nm");
    if (std::system(nm.c_str()) != 0) {
        o.diagnostics += "nm failed";
        return o;
    }
    o.ok = true;
    o.as = Normalize(ReadFile(base + ".s"));

    // nm -u prints "  U name" or "  w name" (weak).
    std::istringstream nmout(ReadFile(base + ".nm"));
    while (std::getline(nmout, line)) {
        std::istringstream ls(line);
        std::string kind, name;
        if (ls >> kind >> name)
            o.undefined.insert(name);
    }
    return o;
}
std::set<std::string> RuntimeSymbols(const Output &o)
{
    static const std::regex named(R"(^(\._OBJC_(?:CLASS|REF_CLASS|PROTOCOL)_|__objc_ivar_offset_).+$)");
    std::set<std::string> out;
    for (const auto &s : o.undefined) {
        if (s.rfind("t_", 0) != 0)
            out.insert(std::regex_replace(s, named, "$1*"));
    }
    return out;
}

std::string CheckGolden(const std::string &name, const std::string &ext,
                        const std::string &text)
{
    std::string path = std::string(GOLDEN_DIR) + "/" + name + "." + ext;
    const char *update = std::getenv("UPDATE_GOLDEN");
    if (update && std::string(update) == "1") {
        WriteFile(path, text);
        return "";
    }
    if (!fs::exists(path))
        return path + ": missing; run `make golden`";
    std::string want = ReadFile(path);
    if (want == text)
        return "";
    std::istringstream a(want), b(text);
    std::string la, lb;
    for (int n = 1;; ++n) {
        bool ga = bool(std::getline(a, la)), gb = bool(std::getline(b, lb));
        if (!ga && !gb)
            break;
        if (!ga || !gb || la != lb) {
            std::ostringstream ss;
            ss << path << ":" << n << ": differs\n  golden: " << (ga ? la : "<end>")
               << "\n  now:    " << (gb ? lb : "<end>")
               << "\n(run `make golden` if the change is expected)";
            return ss.str();
        }
    }
    return path + ": differs";
}
