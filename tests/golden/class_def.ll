target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_alloc = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_alloc_\0116\010:8" = comdat any

$.objc_sel_name_init = comdat any

$".objc_selector_init_\0116\010:8" = comdat any

$.objc_sel_name_count = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_count_i16\010:8" = comdat any

$.objc_sel_name_value = comdat any

$".objc_selector_value_i16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [5 x i8] c"Root\00", align 1
@.objc_sel_name_alloc = linkonce_odr hidden constant [6 x i8] c"alloc\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_alloc_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_alloc, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Root__alloc, ptr @".objc_selector_alloc_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Root = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@2 = private unnamed_addr constant [4 x i8] c"isa\00", align 1
@3 = private unnamed_addr constant [2 x i8] c"#\00", align 1
@"__objc_ivar_offset_Root.isa.#" = dso_local global i32 0
@.objc_ivar_list = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @2, ptr @3, ptr @"__objc_ivar_offset_Root.isa.#", i32 8, i32 28 }] }, align 8
@.objc_sel_name_init = linkonce_odr hidden constant [5 x i8] c"init\00", comdat
@".objc_selector_init_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_init, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.1 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Root__init, ptr @".objc_selector_init_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_CLASS_Root = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Root, ptr null, ptr @0, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Root = global ptr @._OBJC_CLASS_Root, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Root = global ptr @._OBJC_CLASS_Root, section "__objc_classes"
@4 = private unnamed_addr constant [6 x i8] c"Child\00", align 1
@.objc_sel_name_count = linkonce_odr hidden constant [6 x i8] c"count\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_count_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_count, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@5 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@.objc_method_list.2 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Child__count, ptr @".objc_selector_count_i16\010:8", ptr @5 }] }, align 8
@._OBJC_METACLASS_Child = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @4, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list.2, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@.objc_sel_name_value = linkonce_odr hidden constant [6 x i8] c"value\00", comdat
@".objc_selector_value_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_value, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.3 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Child__value, ptr @".objc_selector_value_i16\010:8", ptr @5 }] }, align 8
@._OBJC_CLASS_Child = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Child, ptr @._OBJC_CLASS_Root, ptr @4, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.3, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Child = global ptr @._OBJC_CLASS_Child, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Child = global ptr @._OBJC_CLASS_Child, section "__objc_classes"
@6 = private unnamed_addr constant [6 x i8] c"Local\00", align 1
@._OBJC_METACLASS_Local = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @6, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@._OBJC_CLASS_Local = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Local, ptr @._OBJC_CLASS_Object, ptr @6, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Local = global ptr @._OBJC_CLASS_Local, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Local = global ptr @._OBJC_CLASS_Local, section "__objc_classes"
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
@llvm.used = appending global [10 x ptr] [ptr @._OBJC_INIT_CLASS_Root, ptr @._OBJC_INIT_CLASS_Child, ptr @._OBJC_INIT_CLASS_Local, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Root__alloc(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret ptr null
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Root__init(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  ret ptr %5
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Child__value(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 1
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_c_Child__count(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 2
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
