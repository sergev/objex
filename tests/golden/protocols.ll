target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_unit = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_unit_\0116\010:8" = comdat any

$.objc_sel_name_base = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_base_v16\010:8" = comdat any

$.objc_sel_name_area = comdat any

$".objc_sel_types_d16\010:8" = comdat any

$".objc_selector_area_d16\010:8" = comdat any

$.objc_sel_name_sides = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_sides_i16\010:8" = comdat any

$".objc_sel_name_setSides:" = comdat any

$".objc_sel_types_v20\010:8i16" = comdat any

$".objc_selector_setSides:_v20\010:8i16" = comdat any

$._OBJC_PROTOCOL_Base = comdat any

$.objc_sel_name_draw = comdat any

$".objc_selector_draw_v16\010:8" = comdat any

$.objc_sel_name_reset = comdat any

$".objc_selector_reset_v16\010:8" = comdat any

$._OBJC_PROTOCOL_Shape = comdat any

$._OBJC_REF_PROTOCOL_Shape = comdat any

$._OBJC_REF_PROTOCOL_Base = comdat any

$._OBJC_REF_PROTOCOL_Remote = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@__objc_ivar_offset_Circle.sides.i = hidden global i32 0
@0 = private unnamed_addr constant [7 x i8] c"Circle\00", align 1
@.objc_sel_name_unit = linkonce_odr hidden constant [5 x i8] c"unit\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_unit_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_unit, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Circle__unit, ptr @".objc_selector_unit_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Circle = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@2 = private unnamed_addr constant [6 x i8] c"sides\00", align 1
@3 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@.objc_ivar_list = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @2, ptr @3, ptr @__objc_ivar_offset_Circle.sides.i, i32 4, i32 20 }] }, align 8
@.objc_sel_name_base = linkonce_odr hidden constant [5 x i8] c"base\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_base_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_base, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@4 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_sel_name_area = linkonce_odr hidden constant [5 x i8] c"area\00", comdat
@".objc_sel_types_d16\010:8" = linkonce_odr hidden constant [8 x i8] c"d16@0:8\00", comdat
@".objc_selector_area_d16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_area, ptr @".objc_sel_types_d16\010:8" }, section "__objc_selectors", comdat, align 8
@5 = private unnamed_addr constant [8 x i8] c"d16@0:8\00", align 1
@.objc_sel_name_sides = linkonce_odr hidden constant [6 x i8] c"sides\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_sides_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_sides, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@6 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@".objc_sel_name_setSides:" = linkonce_odr hidden constant [10 x i8] c"setSides:\00", comdat
@".objc_sel_types_v20\010:8i16" = linkonce_odr hidden constant [11 x i8] c"v20@0:8i16\00", comdat
@".objc_selector_setSides:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setSides:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@7 = private unnamed_addr constant [11 x i8] c"v20@0:8i16\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [4 x { ptr, ptr, ptr }] } { ptr null, i32 4, i64 24, [4 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Circle__base, ptr @".objc_selector_base_v16\010:8", ptr @4 }, { ptr, ptr, ptr } { ptr @_i_Circle__area, ptr @".objc_selector_area_d16\010:8", ptr @5 }, { ptr, ptr, ptr } { ptr @_i_Circle__sides, ptr @".objc_selector_sides_i16\010:8", ptr @6 }, { ptr, ptr, ptr } { ptr @_i_Circle__setSides_, ptr @".objc_selector_setSides:_v20\010:8i16", ptr @7 }] }, align 8
@.objc_protocol_list = internal global { ptr, i64, [0 x ptr] } zeroinitializer, align 8
@.objc_protocol_method_list = internal global { i32, i32, [1 x { ptr, ptr }] } { i32 1, i32 16, [1 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_base_v16\010:8", ptr @".objc_sel_types_v16\010:8" }] }, align 8
@.objc_protocol_method_list.2 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@.objc_protocol_method_list.3 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@.objc_protocol_method_list.4 = internal global { i32, i32, [0 x { ptr, ptr }] } { i32 0, i32 16, [0 x { ptr, ptr }] zeroinitializer }, align 8
@8 = private unnamed_addr constant [5 x i8] c"Base\00", align 1
@._OBJC_PROTOCOL_Base = global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr inttoptr (i32 4 to ptr), ptr @8, ptr @.objc_protocol_list, ptr @.objc_protocol_method_list, ptr @.objc_protocol_method_list.3, ptr @.objc_protocol_method_list.2, ptr @.objc_protocol_method_list.4, ptr null, ptr null, ptr null, ptr null }, section "__objc_protocols", comdat, align 8
@.objc_protocol_list.5 = internal global { ptr, i64, [1 x ptr] } { ptr null, i64 1, [1 x ptr] [ptr @._OBJC_PROTOCOL_Base] }, align 8
@.objc_protocol_method_list.6 = internal global { i32, i32, [1 x { ptr, ptr }] } { i32 1, i32 16, [1 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_area_d16\010:8", ptr @".objc_sel_types_d16\010:8" }] }, align 8
@.objc_sel_name_draw = linkonce_odr hidden constant [5 x i8] c"draw\00", comdat
@".objc_selector_draw_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_draw, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_protocol_method_list.7 = internal global { i32, i32, [3 x { ptr, ptr }] } { i32 3, i32 16, [3 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_draw_v16\010:8", ptr @".objc_sel_types_v16\010:8" }, { ptr, ptr } { ptr @".objc_selector_sides_i16\010:8", ptr @".objc_sel_types_i16\010:8" }, { ptr, ptr } { ptr @".objc_selector_setSides:_v20\010:8i16", ptr @".objc_sel_types_v20\010:8i16" }] }, align 8
@.objc_protocol_method_list.8 = internal global { i32, i32, [1 x { ptr, ptr }] } { i32 1, i32 16, [1 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_unit_\0116\010:8", ptr @".objc_sel_types_\0116\010:8" }] }, align 8
@.objc_sel_name_reset = linkonce_odr hidden constant [6 x i8] c"reset\00", comdat
@".objc_selector_reset_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_reset, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_protocol_method_list.9 = internal global { i32, i32, [1 x { ptr, ptr }] } { i32 1, i32 16, [1 x { ptr, ptr }] [{ ptr, ptr } { ptr @".objc_selector_reset_v16\010:8", ptr @".objc_sel_types_v16\010:8" }] }, align 8
@9 = private unnamed_addr constant [6 x i8] c"Shape\00", align 1
@10 = private unnamed_addr constant [7 x i8] c"Ti,?,N\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @2, ptr @10, ptr @3, ptr @".objc_selector_sides_i16\010:8", ptr @".objc_selector_setSides:_v20\010:8i16" }] }, align 8
@._OBJC_PROTOCOL_Shape = global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } { ptr inttoptr (i32 4 to ptr), ptr @9, ptr @.objc_protocol_list.5, ptr @.objc_protocol_method_list.6, ptr @.objc_protocol_method_list.8, ptr @.objc_protocol_method_list.7, ptr @.objc_protocol_method_list.9, ptr null, ptr @.objc_property_list, ptr null, ptr null }, section "__objc_protocols", comdat, align 8
@.objc_protocol_list.10 = internal global { ptr, i64, [1 x ptr] } { ptr null, i64 1, [1 x ptr] [ptr @._OBJC_PROTOCOL_Shape] }, align 8
@11 = private unnamed_addr constant [14 x i8] c"Ti,?,N,Vsides\00", align 1
@.objc_property_list.11 = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @2, ptr @11, ptr @3, ptr @".objc_selector_sides_i16\010:8", ptr @".objc_selector_setSides:_v20\010:8i16" }] }, align 8
@._OBJC_CLASS_Circle = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Circle, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr @.objc_protocol_list.10, ptr null, i64 0, ptr @.objc_property_list.11 }, align 8
@._OBJC_REF_CLASS_Circle = global ptr @._OBJC_CLASS_Circle, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Circle = global ptr @._OBJC_CLASS_Circle, section "__objc_classes"
@._OBJC_REF_PROTOCOL_Shape = linkonce_odr global ptr @._OBJC_PROTOCOL_Shape, section "__objc_protocol_refs", comdat, align 8
@._OBJC_REF_PROTOCOL_Base = linkonce_odr global ptr @._OBJC_PROTOCOL_Base, section "__objc_protocol_refs", comdat, align 8
@._OBJC_PROTOCOL_Remote = external global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr }
@._OBJC_REF_PROTOCOL_Remote = linkonce_odr global ptr @._OBJC_PROTOCOL_Remote, section "__objc_protocol_refs", comdat, align 8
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
@.objc_null_class_alias = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_aliases", comdat, align 8
@.objc_null_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } zeroinitializer, section "__objc_constant_string", comdat, align 8
@llvm.used = appending global [6 x ptr] [ptr @._OBJC_INIT_CLASS_Circle, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal void @_i_Circle__base(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal double @_i_Circle__area(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret double 3.140000e+00
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Circle__unit(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret ptr null
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Circle__sides(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Circle.sides.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Circle__setSides_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @__objc_ivar_offset_Circle.sides.i, align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i32 %7, ptr %11, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_proto() #1 {
  %1 = load ptr, ptr @._OBJC_REF_PROTOCOL_Shape, align 8
  ret ptr %1
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_base() #1 {
  %1 = load ptr, ptr @._OBJC_REF_PROTOCOL_Base, align 8
  ret ptr %1
}

; Function Attrs: noinline optnone uwtable
define dso_local double @t_call(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = call double @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_area_d16\010:8"), !GNUObjCMessageSend !5
  br label %7

7:                                                ; preds = %5, %1
  %8 = phi double [ %6, %5 ], [ 0.000000e+00, %1 ]
  ret double %8
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_remote() #1 {
  %1 = load ptr, ptr @._OBJC_REF_PROTOCOL_Remote, align 8
  ret ptr %1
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
!5 = !{!"area", !"", i1 false}
