target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_classDirect = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_classDirect_i16\010:8" = comdat any

$.objc_sel_name_direct = comdat any

$".objc_selector_direct_i16\010:8" = comdat any

$.objc_sel_name_dynamic = comdat any

$".objc_selector_dynamic_i16\010:8" = comdat any

$.objc_sel_name_member = comdat any

$".objc_selector_member_i16\010:8" = comdat any

$.objc_sel_name_prop = comdat any

$".objc_selector_prop_i16\010:8" = comdat any

$".objc_sel_name_setProp:" = comdat any

$".objc_sel_types_v20\010:8i16" = comdat any

$".objc_selector_setProp:_v20\010:8i16" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@__objc_ivar_offset_Direct._prop.i = hidden global i32 0
@0 = private unnamed_addr constant [7 x i8] c"Direct\00", align 1
@.objc_sel_name_classDirect = linkonce_odr hidden constant [12 x i8] c"classDirect\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_classDirect_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_classDirect, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Direct__classDirect, ptr @".objc_selector_classDirect_i16\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Direct = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@2 = private unnamed_addr constant [6 x i8] c"_prop\00", align 1
@3 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@.objc_ivar_list = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @2, ptr @3, ptr @__objc_ivar_offset_Direct._prop.i, i32 4, i32 20 }] }, align 8
@.objc_sel_name_direct = linkonce_odr hidden constant [7 x i8] c"direct\00", comdat
@".objc_selector_direct_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_direct, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_dynamic = linkonce_odr hidden constant [8 x i8] c"dynamic\00", comdat
@".objc_selector_dynamic_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dynamic, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_member = linkonce_odr hidden constant [7 x i8] c"member\00", comdat
@".objc_selector_member_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_member, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_prop = linkonce_odr hidden constant [5 x i8] c"prop\00", comdat
@".objc_selector_prop_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_prop, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setProp:" = linkonce_odr hidden constant [9 x i8] c"setProp:\00", comdat
@".objc_sel_types_v20\010:8i16" = linkonce_odr hidden constant [11 x i8] c"v20@0:8i16\00", comdat
@".objc_selector_setProp:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setProp:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@4 = private unnamed_addr constant [11 x i8] c"v20@0:8i16\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [5 x { ptr, ptr, ptr }] } { ptr null, i32 5, i64 24, [5 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Direct__direct, ptr @".objc_selector_direct_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Direct__dynamic, ptr @".objc_selector_dynamic_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Direct__member, ptr @".objc_selector_member_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Direct__prop, ptr @".objc_selector_prop_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Direct__setProp_, ptr @".objc_selector_setProp:_v20\010:8i16", ptr @4 }] }, align 8
@5 = private unnamed_addr constant [5 x i8] c"prop\00", align 1
@6 = private unnamed_addr constant [12 x i8] c"Ti,N,V_prop\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @5, ptr @6, ptr @3, ptr @".objc_selector_prop_i16\010:8", ptr @".objc_selector_setProp:_v20\010:8i16" }] }, align 8
@._OBJC_CLASS_Direct = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Direct, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr @.objc_property_list }, align 8
@._OBJC_REF_CLASS_Direct = global ptr @._OBJC_CLASS_Direct, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Direct = global ptr @._OBJC_CLASS_Direct, section "__objc_classes"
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Direct, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Direct__direct(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 1
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_c_Direct__classDirect(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 2
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Direct__dynamic(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 3
}

; Function Attrs: noinline optnone uwtable
define hidden i32 @_i_Direct__member(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  %4 = load ptr, ptr %3, align 8
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7, !prof !5

6:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr align 4 %2, i8 0, i64 4, i1 false)
  br label %8

7:                                                ; preds = %1
  store i32 4, ptr %2, align 4
  br label %8

8:                                                ; preds = %7, %6
  %9 = load i32, ptr %2, align 4
  ret i32 %9
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Direct__prop(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Direct._prop.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Direct__setProp_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @__objc_ivar_offset_Direct._prop.i, align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i32 %7, ptr %11, align 4
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local i32 @t_call(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i32 @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_direct_i16\010:8"), !GNUObjCMessageSend !6
  %5 = load ptr, ptr @._OBJC_REF_CLASS_Direct, align 8
  %6 = call i32 @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_classDirect_i16\010:8"), !GNUObjCMessageSend !7
  %7 = add nsw i32 %4, %6
  %8 = load ptr, ptr %2, align 8
  %9 = call i32 @_i_Direct__member(ptr noundef %8)
  %10 = add nsw i32 %7, %9
  %11 = load ptr, ptr %2, align 8
  %12 = call i32 @objc_msgSend(ptr noundef %11, ptr noundef @".objc_selector_prop_i16\010:8"), !GNUObjCMessageSend !8
  %13 = add nsw i32 %10, %12
  %14 = load ptr, ptr %2, align 8
  %15 = call i32 @objc_msgSend(ptr noundef %14, ptr noundef @".objc_selector_dynamic_i16\010:8"), !GNUObjCMessageSend !9
  %16 = add nsw i32 %13, %15
  ret i32 %16
}

declare ptr @objc_msgSend(ptr, ...)

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"branch_weights", i32 1, i32 1048575}
!6 = !{!"direct", !"", i1 false}
!7 = !{!"classDirect", !"Direct", i1 true}
!8 = !{!"prop", !"", i1 false}
!9 = !{!"dynamic", !"", i1 false}
