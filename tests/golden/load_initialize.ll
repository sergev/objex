target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_load = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_load_v16\010:8" = comdat any

$.objc_sel_name_initialize = comdat any

$".objc_selector_initialize_v16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [7 x i8] c"Loaded\00", align 1
@.objc_sel_name_load = linkonce_odr hidden constant [5 x i8] c"load\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_load_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_load, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_sel_name_initialize = linkonce_odr hidden constant [11 x i8] c"initialize\00", comdat
@".objc_selector_initialize_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_initialize, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list = internal global { ptr, i32, i64, [2 x { ptr, ptr, ptr }] } { ptr null, i32 2, i64 24, [2 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Loaded__load, ptr @".objc_selector_load_v16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_c_Loaded__initialize, ptr @".objc_selector_initialize_v16\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Loaded = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@._OBJC_CLASS_Loaded = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Loaded, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Loaded = global ptr @._OBJC_CLASS_Loaded, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Loaded = global ptr @._OBJC_CLASS_Loaded, section "__objc_classes"
@2 = private unnamed_addr constant [4 x i8] c"Cat\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Loaded_Cat_load, ptr @".objc_selector_load_v16\010:8", ptr @1 }] }, align 8
@.objc_protocol_list = internal global { ptr, i64, [0 x ptr] } zeroinitializer, align 8
@.objc_category_LoadedCat = internal global { ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr @2, ptr @0, ptr null, ptr @.objc_method_list.1, ptr @.objc_protocol_list, ptr null, ptr null }, section "__objc_cats", align 8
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
@.objc_null_protocol = linkonce_odr hidden global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer, section "__objc_protocols", comdat, align 8
@.objc_null_protocol_ref = linkonce_odr hidden global { ptr } zeroinitializer, section "__objc_protocol_refs", comdat, align 8
@.objc_null_class_alias = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_aliases", comdat, align 8
@.objc_null_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } zeroinitializer, section "__objc_constant_string", comdat, align 8
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @t_ctor, ptr null }]
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Loaded, ptr @.objc_ctor, ptr @.objc_category_LoadedCat, ptr @.objc_null_selector, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal void @_c_Loaded__load(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @t_use(ptr noundef null)
  ret void
}

declare void @t_use(ptr noundef) #1

; Function Attrs: noinline optnone uwtable
define internal void @_c_Loaded__initialize(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @t_use(ptr noundef null)
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @_c_Loaded_Cat_load(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @t_use(ptr noundef null)
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @t_ctor() #0 {
  call void @t_use(ptr noundef null)
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
