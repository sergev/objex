// The runtime boundary of Objective-C as Clang emits it for the GNUstep 2.0
// runtime. Each case compiles one source of cases/, compares its IR and
// assembly with golden/, and checks the runtime symbols it needs.
// docs/ObjC_Runtime.md describes what these tests capture.

#include <gtest/gtest.h>

#include <algorithm>
#include <fstream>
#include <map>
#include <sstream>

#include "harness.h"

namespace {

const std::vector<std::string> kArc = {"-fobjc-arc"};

// The sections every module with Objective-C code registers with
// __objc_load, through their __start_/__stop_ symbols.
const std::vector<std::string> kLoadSymbols = {
    "__objc_load",
    "__start___objc_selectors",       "__stop___objc_selectors",
    "__start___objc_classes",         "__stop___objc_classes",
    "__start___objc_class_refs",      "__stop___objc_class_refs",
    "__start___objc_cats",            "__stop___objc_cats",
    "__start___objc_protocols",       "__stop___objc_protocols",
    "__start___objc_protocol_refs",   "__stop___objc_protocol_refs",
    "__start___objc_class_aliases",   "__stop___objc_class_aliases",
    "__start___objc_constant_string", "__stop___objc_constant_string",
};

const std::vector<Case> kCases = {
    // Message sending.
    {"msg_send", "msg_send.m", {},
     {"objc_msgSend", "objc_msgSend_stret", "._OBJC_REF_CLASS_Foo"},
     {"objc_msgSend_fpret", "objc_msg_lookup", "objc_msg_lookup_sender"},
     {"__objc_selectors"}},
    {"msg_send_x86_64", "msg_send.m", {},
     {"objc_msgSend", "objc_msgSend_stret", "objc_msgSend_fpret"}, {}, {},
     "x86_64-unknown-linux-gnu"},
    {"msg_lookup_riscv64", "msg_send.m", {},
     {"objc_msg_lookup_sender"}, {"objc_msgSend", "objc_msgSend_stret"}, {},
     "riscv64-unknown-linux-gnu", "", true},
    {"super", "super.m", {},
     {"objc_msg_lookup_super", "objc_msgSend", "._OBJC_CLASS_Object"}, {}, {}},
    {"super_riscv64", "super.m", {},
     {"objc_msg_lookup_super", "objc_msg_lookup_sender"}, {"objc_msgSend"}, {},
     "riscv64-unknown-linux-gnu", "", true},

    // Metadata.
    {"class_def", "class_def.m", {}, kLoadSymbols, {"objc_msgSend"},
     {"__objc_classes", "__objc_class_refs", "__objc_selectors", "__objc_cats",
      "__objc_protocols", "__objc_protocol_refs", "__objc_class_aliases",
      "__objc_constant_string", ".init_array"}},
    {"ivars", "ivars.m", {},
     {"__objc_ivar_offset_Remote.remote.i", "._OBJC_CLASS_Object"}, {}, {}},
    {"class_refs", "class_refs.m", {},
     {"._OBJC_REF_CLASS_Elsewhere", "._OBJC_CLASS_Weak", "objc_msgSend"}, {},
     {"__objc_class_refs"}},
    {"selectors", "selectors.m", {}, {"__objc_load"}, {"objc_msgSend"},
     {"__objc_selectors"}},
    {"protocols", "protocols.m", {},
     {"._OBJC_PROTOCOL_Remote", "objc_msgSend"}, {},
     {"__objc_protocols", "__objc_protocol_refs"}},
    {"categories", "categories.m", {}, {"._OBJC_CLASS_Object"}, {},
     {"__objc_cats"}},
    {"encodings", "encodings.m", {}, {"__objc_load"}, {"objc_msgSend"}, {}},
    {"load_initialize", "load_initialize.m", {}, {"__objc_load"}, {}, {}},
    {"bare_root", "bare_root.m", {}, {"objc_msgSend"},
     {"__objc_ivar_offset_Object.isa.#"}, {"__objc_classes"}},
    {"ivars_O2", "ivars.m", {"-O2"},
     {"__objc_ivar_offset_Remote.remote.i"}, {}, {}},
    {"questions", "questions.m", {}, {"objc_msgSend"}, {}, {"__objc_selectors"}},
    {"class_alias", "class_alias.m", {}, {"objc_msgSend", "._OBJC_REF_CLASS_Box"}, {},
     {"__objc_class_aliases"}},
    {"misc", "misc.m", {},
     {"objc_msgSend", "__objc_ivar_offset_Object.isa.#"}, {}, {}},

    // Properties.
    {"properties", "properties.m", {},
     {"objc_getProperty", "objc_setProperty_atomic", "objc_setProperty_nonatomic",
      "objc_setProperty_atomic_copy", "objc_setProperty_nonatomic_copy",
      "objc_getPropertyStruct", "objc_setPropertyStruct"},
     {"objc_copyStruct"}, {}},
    {"properties_arc", "properties.m", kArc,
     {"objc_getProperty", "objc_setProperty_atomic", "objc_setProperty_atomic_copy",
      "objc_setProperty_nonatomic_copy", "objc_getPropertyStruct",
      "objc_setPropertyStruct", "objc_storeStrong", "objc_loadWeakRetained",
      "objc_storeWeak", "objc_autoreleaseReturnValue"},
     {}, {}},
    {"dot_syntax", "dot_syntax.m", {}, {"objc_msgSend"}, {}, {}},

    // Memory management.
    {"mrr", "mrr.m", {}, {"objc_msgSend", "objc_msg_lookup_super"},
     {"objc_retain", "objc_release", "objc_autorelease"}, {}},
    {"arc_basic", "arc_basic.m", kArc,
     {"objc_retain", "objc_release", "objc_storeStrong",
      "objc_autoreleaseReturnValue", "objc_retainAutoreleasedReturnValue"},
     {}, {}},
    {"arc_basic_O2", "arc_basic.m", {"-fobjc-arc", "-O2"},
     {"objc_retain", "objc_release", "objc_retainAutoreleaseReturnValue",
      "objc_retainAutoreleasedReturnValue"},
     {"objc_unsafeClaimAutoreleasedReturnValue"}, {}},
    {"arc_weak", "arc_weak.m", kArc,
     {"objc_initWeak", "objc_storeWeak", "objc_loadWeakRetained", "objc_copyWeak",
      "objc_moveWeak", "objc_destroyWeak"},
     {"objc_loadWeak"}, {}},
    {"weak_mrr", "arc_weak.m", {"-fobjc-weak"},
     {"objc_initWeak", "objc_storeWeak", "objc_loadWeak", "objc_copyWeak",
      "objc_moveWeak", "objc_destroyWeak"},
     {"objc_loadWeakRetained", "objc_retain", "objc_release"}, {}},
    {"arc_qualifiers", "arc_qualifiers.m", kArc,
     {"objc_retain", "objc_autorelease", "objc_storeStrong"}, {}, {}},
    {"arc_dealloc", "arc_dealloc.m", kArc,
     {"objc_storeStrong", "objc_destroyWeak", "objc_msg_lookup_super"}, {}, {}},
    {"alloc_init", "alloc_init.m", kArc,
     {"objc_msgSend", "objc_retain", "objc_release"},
     {"objc_alloc", "objc_alloc_init", "objc_opt_new", "objc_opt_class",
      "objc_opt_self"},
     {}},
    {"autoreleasepool", "autoreleasepool.m", kArc,
     {"objc_autoreleasePoolPush", "objc_autoreleasePoolPop"}, {}, {}},
    {"autoreleasepool_mrr", "autoreleasepool.m", {},
     {"objc_autoreleasePoolPush", "objc_autoreleasePoolPop"}, {}, {}},

    // Exceptions and locks.
    {"exceptions", "exceptions.m", {},
     {"objc_exception_throw", "objc_exception_rethrow", "objc_begin_catch",
      "objc_end_catch", "__gnustep_objc_personality_v0", "_Unwind_Resume"},
     {}, {}},
    {"exceptions_arc", "exceptions.m", {"-fobjc-arc", "-fobjc-arc-exceptions"},
     {"objc_exception_throw", "objc_begin_catch", "objc_end_catch",
      "objc_retainAutorelease"},
     {}, {}},
    {"synchronized", "synchronized.m", {},
     {"objc_sync_enter", "objc_sync_exit", "__gnustep_objc_personality_v0"}, {}, {}},
    {"pool_unwind", "pool_unwind.m", {},
     {"objc_autoreleasePoolPush", "objc_autoreleasePoolPop", "objc_sync_exit"}, {}, {}},
    {"pool_unwind_arc", "pool_unwind.m", kArc,
     {"objc_autoreleasePoolPush", "objc_autoreleasePoolPop", "objc_sync_exit"}, {}, {}},
    {"pool_unwind_arc_exceptions", "pool_unwind.m", {"-fobjc-arc", "-fobjc-arc-exceptions"},
     {"objc_autoreleasePoolPush", "objc_autoreleasePoolPop", "objc_sync_exit"}, {}, {}},
    {"objcxx", "objcxx.mm", {},
     {"__gnustep_objcxx_personality_v0", "__objc_id_type_info", "objc_exception_throw",
      "_ZTVN7gnustep7libobjc22__objc_class_type_infoE"},
     {}, {}},

    // Blocks.
    {"blocks_global", "blocks_global.m", {}, {"_NSConcreteGlobalBlock"},
     {"_NSConcreteStackBlock"}, {}},
    {"blocks_stack", "blocks_stack.m", {},
     {"_NSConcreteStackBlock", "_Block_object_assign", "_Block_object_dispose"},
     {}, {}},
    {"blocks_stack_arc", "blocks_stack.m", kArc,
     {"_NSConcreteStackBlock", "objc_retainBlock"}, {}, {}},
    {"blocks_byref", "blocks_byref.m", {},
     {"_Block_object_assign", "_Block_object_dispose"}, {}, {}},
    {"blocks_byref_arc", "blocks_byref.m", kArc,
     {"_Block_object_assign", "_Block_object_dispose"}, {}, {}},
    {"blocks_arc", "blocks_arc.m", kArc,
     {"objc_retainBlock", "_NSConcreteStackBlock"}, {}, {}},

    // Literals and syntax that becomes messages.
    {"literals", "literals.m", {},
     {"._OBJC_CLASS_NSConstantString", "._OBJC_REF_CLASS_NSNumber",
      "._OBJC_REF_CLASS_NSArray", "._OBJC_REF_CLASS_NSDictionary", "objc_msgSend"},
     {}, {"__objc_constant_string"}},
    {"literals_string_class", "literals.m", {"-fconstant-string-class=MyString"},
     {"._OBJC_CLASS_MyString"}, {"._OBJC_CLASS_NSConstantString"}, {}},
    {"subscripting", "subscripting.m", {}, {"objc_msgSend"}, {}, {}},
    {"fast_enum", "fast_enum.m", {}, {"objc_msgSend", "objc_enumerationMutation"},
     {}, {}},
    {"fast_enum_arc", "fast_enum.m", kArc,
     {"objc_msgSend", "objc_enumerationMutation", "objc_retain"}, {}, {}},

    // Features with no or a negative footprint.
    {"direct_methods", "direct_methods.m", {}, {"objc_msgSend"}, {}, {}},
    {"no_footprint", "no_footprint.m", {}, {"objc_msgSend"}, {}, {}},
    {"plain_footprint", "plain_footprint.m", {}, {"objc_msgSend"}, {}, {}},
};

std::string Join(const std::set<std::string> &s)
{
    std::string out;
    for (const auto &x : s)
        out += "\n  " + x;
    return out;
}

class Abi : public ::testing::TestWithParam<Case> {};

TEST_P(Abi, Compile)
{
    const Case &c = GetParam();
    Output o = Compile(c);
    if (!c.error.empty()) {
        EXPECT_FALSE(o.ok);
        EXPECT_NE(o.diagnostics.find(c.error), std::string::npos) << o.diagnostics;
        return;
    }
    ASSERT_TRUE(o.ok) << o.diagnostics;

    std::string diff = CheckGolden(c.name, "ll", o.ir);
    EXPECT_TRUE(diff.empty()) << diff;
    if (!c.ir_only) {
        diff = CheckGolden(c.name, "s", o.as);
        EXPECT_TRUE(diff.empty()) << diff;
    }

    for (const auto &s : c.symbols)
        EXPECT_TRUE(o.undefined.count(s)) << "missing " << s << "; has:" << Join(o.undefined);
    for (const auto &s : c.absent)
        EXPECT_FALSE(o.undefined.count(s)) << "unexpected " << s;
    for (const auto &s : c.sections)
        EXPECT_TRUE(o.sections.count(s)) << "missing section " << s << "; has:" << Join(o.sections);
}

// Generics, nullability, __kindof and instancetype leave no trace.
TEST(Abi, NoFootprint)
{
    Output a = Compile({"no_footprint", "no_footprint.m"});
    Output b = Compile({"plain_footprint", "plain_footprint.m"});
    ASSERT_TRUE(a.ok && b.ok) << a.diagnostics << b.diagnostics;
    EXPECT_EQ(a.ir, b.ir);
    EXPECT_EQ(a.as, b.as);
}

INSTANTIATE_TEST_SUITE_P(Cases, Abi, ::testing::ValuesIn(kCases),
                         [](const auto &info) { return info.param.name; });

// The full boundary: every runtime symbol of every case is listed in
// primitives.txt, and every listed symbol is used by some case.
TEST(Boundary, Complete)
{
    std::map<std::string, std::string> found;   // symbol -> first case
    for (const auto &c : kCases) {
        if (!c.error.empty())
            continue;
        Output o = Compile(c);
        ASSERT_TRUE(o.ok) << c.name << ": " << o.diagnostics;
        for (const auto &s : RuntimeSymbols(o))
            found.emplace(s, c.name);
    }

    std::set<std::string> listed;
    std::istringstream in(ReadFile(PRIMITIVES_FILE));
    std::string line;
    while (std::getline(in, line)) {
        auto hash = line.find('#');
        if (hash != std::string::npos)
            line.erase(hash);
        std::istringstream ls(line);
        std::string sym;
        if (ls >> sym)
            listed.insert(sym);
    }

    for (const auto &[sym, where] : found)
        EXPECT_TRUE(listed.count(sym)) << sym << " (from " << where << ") is not in primitives.txt";
    for (const auto &sym : listed)
        EXPECT_TRUE(found.count(sym)) << sym << " is in primitives.txt but no case uses it";
}

} // namespace
