target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_extra = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_extra_i16\010:8" = comdat any

$.objc_sel_name_print = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_print_v16\010:8" = comdat any

$.objc_sel_name_computed = comdat any

$".objc_selector_computed_i16\010:8" = comdat any

$.objc_sel_name_classExtra = comdat any

$".objc_selector_classExtra_i16\010:8" = comdat any

$._OBJC_PROTOCOL_Printable = comdat any

$.objc_sel_name_helper = comdat any

$".objc_selector_helper_i16\010:8" = comdat any

$.objc_sel_name_secret = comdat any

$".objc_selector_secret_i16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [5 x i8] c"Mine\00", align 1
@._OBJC_METACLASS_Mine = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@._OBJC_CLASS_Mine = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Mine, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Mine = global ptr @._OBJC_CLASS_Mine, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Mine = global ptr @._OBJC_CLASS_Mine, section "__objc_classes"
@1 = private unnamed_addr constant [6 x i8] c"Extra\00", align 1
@.objc_sel_name_extra = linkonce_odr hidden constant [6 x i8] c"extra\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_extra_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_extra, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@2 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@.objc_sel_name_print = linkonce_odr hidden constant [6 x i8] c"print\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_print_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_print, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@3 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_sel_name_computed = linkonce_odr hidden constant [9 x i8] c"computed\00", comdat
@".objc_selector_computed_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_computed, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list = internal global { ptr, i32, i64, [3 x { ptr, ptr, ptr }] } { ptr null, i32 3, i64 24, [3 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Mine_Extra_extra, ptr @".objc_selector_extra_i16\010:8", ptr @2 }, { ptr, ptr, ptr } { ptr @_i_Mine_Extra_print, ptr @".objc_selector_print_v16\010:8", ptr @3 }, { ptr, ptr, ptr } { ptr @_i_Mine_Extra_computed, ptr @".objc_selector_computed_i16\010:8", ptr @2 }] }, align 8
@.objc_sel_name_classExtra = linkonce_odr hidden constant [11 x i8] c"classExtra\00", comdat
@".objc_selector_classExtra_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_classExtra, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.1 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Mine_Extra_classExtra, ptr @".objc_selector_classExtra_i16\010:8", ptr @2 }] }, align 8
@.objc_protocol_list = internal global { ptr, i64, [0 x ptr] } zeroinitializer, align 8
@.objc_protocol_method_list = internal global { i32, i32, [1 x { ptr, ptr }] } { i32 1, i32 16, [1 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_print_v16\010:8", ptr @".objc_sel_types_v16\010:8" }] }, align 8
@.objc_protocol_method_list.2 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@.objc_protocol_method_list.3 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@.objc_protocol_method_list.4 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@4 = private unnamed_addr constant [10 x i8] c"Printable\00", align 1
@._OBJC_PROTOCOL_Printable = global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr inttoptr (i32 4 to ptr), ptr @4, ptr @.objc_protocol_list, ptr @.objc_protocol_method_list, ptr @.objc_protocol_method_list.3, ptr @.objc_protocol_method_list.2, ptr @.objc_protocol_method_list.4, ptr null, ptr null, ptr null, ptr null }, section "__objc_protocols", comdat, align 8
@.objc_protocol_list.5 = internal global { ptr, i64, [1 x ptr] } { ptr null, i64 1, [1 x ptr] [ptr @._OBJC_PROTOCOL_Printable] }, align 8
@5 = private unnamed_addr constant [9 x i8] c"computed\00", align 1
@6 = private unnamed_addr constant [5 x i8] c"Ti,R\00", align 1
@7 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @5, ptr @6, ptr @7, ptr @".objc_selector_computed_i16\010:8", ptr null }] }, align 8
@.objc_category_MineExtra = internal global { ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr @1, ptr @0, ptr @.objc_method_list, ptr @.objc_method_list.1, ptr @.objc_protocol_list.5, ptr @.objc_property_list, ptr null }, section "__objc_cats", align 8
@8 = private unnamed_addr constant [8 x i8] c"Helpers\00", align 1
@9 = private unnamed_addr constant [7 x i8] c"Object\00", align 1
@.objc_sel_name_helper = linkonce_odr hidden constant [7 x i8] c"helper\00", comdat
@".objc_selector_helper_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_helper, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.6 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Object_Helpers_helper, ptr @".objc_selector_helper_i16\010:8", ptr @2 }] }, align 8
@.objc_protocol_list.7 = internal global { ptr, i64, [0 x ptr] } zeroinitializer, align 8
@.objc_category_ObjectHelpers = internal global { ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr @8, ptr @9, ptr @.objc_method_list.6, ptr null, ptr @.objc_protocol_list.7, ptr null, ptr null }, section "__objc_cats", align 8
@10 = private unnamed_addr constant [4 x i8] c"Ext\00", align 1
@._OBJC_METACLASS_Ext = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @10, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@.objc_sel_name_secret = linkonce_odr hidden constant [7 x i8] c"secret\00", comdat
@".objc_selector_secret_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_secret, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.8 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Ext__secret, ptr @".objc_selector_secret_i16\010:8", ptr @2 }] }, align 8
@._OBJC_CLASS_Ext = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Ext, ptr @._OBJC_CLASS_Object, ptr @10, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.8, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Ext = global ptr @._OBJC_CLASS_Ext, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Ext = global ptr @._OBJC_CLASS_Ext, section "__objc_classes"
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
@.objc_null_protocol_ref = linkonce_odr hidden global { ptr } zeroinitializer, section "__objc_protocol_refs", comdat, align 8
@.objc_null_class_alias = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_aliases", comdat, align 8
@.objc_null_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } zeroinitializer, section "__objc_constant_string", comdat, align 8
@llvm.used = appending global [9 x ptr] [ptr @._OBJC_INIT_CLASS_Mine, ptr @._OBJC_INIT_CLASS_Ext, ptr @.objc_ctor, ptr @.objc_category_MineExtra, ptr @.objc_category_ObjectHelpers, ptr @.objc_null_selector, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Mine_Extra_extra(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 1
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_c_Mine_Extra_classExtra(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 2
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Mine_Extra_print(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Mine_Extra_computed(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 3
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Object_Helpers_helper(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 4
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Ext__secret(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 5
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
