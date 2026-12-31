# Gives lldb the symbols of an objex program run by objex-host:
#
#   lldb -o 'command script import host/objex_lldb.py' -- build/host/objex-host PROGRAM
#
# objex-host calls objex_host_loaded(path, entry) once the program is in
# memory. At that call the program is added as a module, at the address it
# was linked for, and lldb resolves breakpoints in it (such as
# `b objex_dispatch`, set before `run`).
import lldb


def loaded(frame, bp_loc, extra_args, internal_dict):
    process = frame.GetThread().GetProcess()
    target = process.GetTarget()
    error = lldb.SBError()
    path = process.ReadCStringFromMemory(frame.FindRegister("x0").GetValueAsUnsigned(), 4096, error)
    if error.Fail():
        print("objex_lldb: cannot read the program's path:", error)
        return True
    module = target.AddModule(path, None, None)
    if not module.IsValid():
        print("objex_lldb: cannot add", path)
        return True
    # Linked at a fixed address: nothing moves.
    target.SetModuleLoadAddress(module, 0)
    return False  # go on


def __lldb_init_module(debugger, internal_dict):
    target = debugger.GetSelectedTarget()
    bp = target.BreakpointCreateByName("objex_host_loaded")
    bp.SetScriptCallbackFunction("objex_lldb.loaded")
    bp.SetAutoContinue(True)
