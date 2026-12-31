target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_alloc = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_alloc_\0116\010:8" = comdat any

$.objc_sel_name_viaSelf = comdat any

$".objc_selector_viaSelf_\0116\010:8" = comdat any

$.objc_sel_name_cmd = comdat any

$".objc_sel_types_:16\010:8" = comdat any

$".objc_selector_cmd_:16\010:8" = comdat any

$.objc_sel_name_isaOf = comdat any

$".objc_sel_types_#16\010:8" = comdat any

$".objc_selector_isaOf_#16\010:8" = comdat any

$.objc_sel_name_class = comdat any

$".objc_selector_class_#16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@"__objc_ivar_offset_Object.isa.#" = external global i32
@.objc_sel_name_alloc = linkonce_odr hidden constant [6 x i8] c"alloc\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_alloc_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_alloc, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@0 = private unnamed_addr constant [5 x i8] c"Misc\00", align 1
@.objc_sel_name_viaSelf = linkonce_odr hidden constant [8 x i8] c"viaSelf\00", comdat
@".objc_selector_viaSelf_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_viaSelf, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Misc__viaSelf, ptr @".objc_selector_viaSelf_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Misc = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@.objc_sel_name_cmd = linkonce_odr hidden constant [4 x i8] c"cmd\00", comdat
@".objc_sel_types_:16\010:8" = linkonce_odr hidden constant [8 x i8] c":16@0:8\00", comdat
@".objc_selector_cmd_:16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_cmd, ptr @".objc_sel_types_:16\010:8" }, section "__objc_selectors", comdat, align 8
@2 = private unnamed_addr constant [8 x i8] c":16@0:8\00", align 1
@.objc_sel_name_isaOf = linkonce_odr hidden constant [6 x i8] c"isaOf\00", comdat
@".objc_sel_types_#16\010:8" = linkonce_odr hidden constant [8 x i8] c"#16@0:8\00", comdat
@".objc_selector_isaOf_#16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_isaOf, ptr @".objc_sel_types_#16\010:8" }, section "__objc_selectors", comdat, align 8
@3 = private unnamed_addr constant [8 x i8] c"#16@0:8\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [2 x { ptr, ptr, ptr }] } { ptr null, i32 2, i64 24, [2 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Misc__cmd, ptr @".objc_selector_cmd_:16\010:8", ptr @2 }, { ptr, ptr, ptr } { ptr @_i_Misc__isaOf, ptr @".objc_selector_isaOf_#16\010:8", ptr @3 }] }, align 8
@._OBJC_CLASS_Misc = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Misc, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Misc = global ptr @._OBJC_CLASS_Misc, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Misc = global ptr @._OBJC_CLASS_Misc, section "__objc_classes"
@4 = private unnamed_addr constant [8 x i8] c"Renamed\00", align 1
@._OBJC_METACLASS_Renamed = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @4, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Renamed = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Renamed, ptr @._OBJC_CLASS_Object, ptr @4, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Renamed = global ptr @._OBJC_CLASS_Renamed, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Renamed = global ptr @._OBJC_CLASS_Renamed, section "__objc_classes"
@5 = private unnamed_addr constant [6 x i8] c"Final\00", align 1
@._OBJC_METACLASS_Final = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @5, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Final = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Final, ptr @._OBJC_CLASS_Object, ptr @5, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Final = global ptr @._OBJC_CLASS_Final, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Final = global ptr @._OBJC_CLASS_Final, section "__objc_classes"
@6 = private unnamed_addr constant [6 x i8] c"Eager\00", align 1
@._OBJC_METACLASS_Eager = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @6, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Eager = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Eager, ptr @._OBJC_CLASS_Object, ptr @6, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Eager = global ptr @._OBJC_CLASS_Eager, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Eager = global ptr @._OBJC_CLASS_Eager, section "__objc_classes"
@7 = private unnamed_addr constant [7 x i8] c"Hidden\00", align 1
@._OBJC_METACLASS_Hidden = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @7, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Hidden = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Hidden, ptr @._OBJC_CLASS_Object, ptr @7, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Hidden = global ptr @._OBJC_CLASS_Hidden, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Hidden = global ptr @._OBJC_CLASS_Hidden, section "__objc_classes"
@.objc_sel_name_class = linkonce_odr hidden constant [6 x i8] c"class\00", comdat
@".objc_selector_class_#16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_class, ptr @".objc_sel_types_#16\010:8" }, section "__objc_selectors", comdat, align 8
@__start___objc_selectors = external hidden global ptr
@__stop___objc_selectors = external hidden global ptr
@__start___objc_classes = external hidden global ptr
@__stop___objc_classes = external hidden global ptr
@__start___objc_class_refs = external hidden global ptr
@__stop___objc_class_refs = external hidden global ptr
@__start___objc_cats = external hidden global ptr
@__stop___objc_cats = external hidden global ptr
@__start___objc_protocols = external hidden global ptr
@__stop___objc_protocols = external hidden global ptr
@__start___objc_protocol_refs = external hidden global ptr
@__stop___objc_protocol_refs = external hidden global ptr
@__start___objc_class_aliases = external hidden global ptr
@__stop___objc_class_aliases = external hidden global ptr
@__start___objc_constant_string = external hidden global ptr
@__stop___objc_constant_string = external hidden global ptr
@.objc_init = linkonce_odr hidden global { i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } { i64 0, ptr @__start___objc_selectors, ptr @__stop___objc_selectors, ptr @__start___objc_classes, ptr @__stop___objc_classes, ptr @__start___objc_class_refs, ptr @__stop___objc_class_refs, ptr @__start___objc_cats, ptr @__stop___objc_cats, ptr @__start___objc_protocols, ptr @__stop___objc_protocols, ptr @__start___objc_protocol_refs, ptr @__stop___objc_protocol_refs, ptr @__start___objc_class_aliases, ptr @__stop___objc_class_aliases, ptr @__start___objc_constant_string, ptr @__stop___objc_constant_string }, comdat, align 8
@.objc_ctor = linkonce hidden global ptr @.objcv2_load_function, section ".init_array", comdat
@.objc_null_selector = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_selectors", comdat, align 8
@.objc_null_category = linkonce_odr hidden global { ptr, ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer, section "__objc_cats", comdat, align 8
@.objc_null_protocol = linkonce_odr hidden global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer, section "__objc_protocols", comdat, align 8
@.objc_null_protocol_ref = linkonce_odr hidden global { ptr } zeroinitializer, section "__objc_protocol_refs", comdat, align 8
@.objc_null_class_alias = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_aliases", comdat, align 8
@.objc_null_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } zeroinitializer, section "__objc_constant_string", comdat, align 8
@llvm.used = appending global [12 x ptr] [ptr @._OBJC_INIT_CLASS_Misc, ptr @._OBJC_INIT_CLASS_Renamed, ptr @._OBJC_INIT_CLASS_Final, ptr @._OBJC_INIT_CLASS_Eager, ptr @._OBJC_INIT_CLASS_Hidden, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Misc__cmd(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  ret ptr %5
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Misc__isaOf(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Object.isa.#", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load ptr, ptr %8, align 8
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Misc__viaSelf(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call ptr @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !5
  ret ptr %6
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_class(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_class_#16\010:8"), !GNUObjCMessageSend !6
  ret ptr %4
}

; Function Attrs: noinline optnone uwtable
define dso_local i32 @t_is(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = load ptr, ptr @._OBJC_REF_CLASS_Misc, align 8
  %5 = call ptr @objc_msgSend(ptr noundef %4, ptr noundef @".objc_selector_class_#16\010:8"), !GNUObjCMessageSend !7
  %6 = icmp eq ptr %3, %5
  %7 = zext i1 %6 to i32
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @t_available() #1 {
  %1 = alloca i32, align 4
  br i1 true, label %2, label %3

2:                                                ; preds = %0
  store i32 1, ptr %1, align 4
  br label %4

3:                                                ; preds = %0
  store i32 0, ptr %1, align 4
  br label %4

4:                                                ; preds = %3, %2
  %5 = load i32, ptr %1, align 4
  ret i32 %5
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"alloc", !"", i1 false}
!6 = !{!"class", !"", i1 false}
!7 = !{!"class", !"Misc", i1 true}
