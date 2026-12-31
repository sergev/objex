target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_make = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_make_\0116\010:8" = comdat any

$.objc_sel_name_answer = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_answer_i16\010:8" = comdat any

$.objc_sel_name_count = comdat any

$".objc_selector_count_i16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [5 x i8] c"Bare\00", align 1
@.objc_sel_name_make = linkonce_odr hidden constant [5 x i8] c"make\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_make_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_make, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Bare__make, ptr @".objc_selector_make_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Bare = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@.objc_sel_name_answer = linkonce_odr hidden constant [7 x i8] c"answer\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_answer_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_answer, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@2 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Bare__answer, ptr @".objc_selector_answer_i16\010:8", ptr @2 }] }, align 8
@._OBJC_CLASS_Bare = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Bare, ptr null, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Bare = global ptr @._OBJC_CLASS_Bare, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Bare = global ptr @._OBJC_CLASS_Bare, section "__objc_classes"
@__objc_ivar_offset_Leaf.n.i = dso_local global i32 0
@3 = private unnamed_addr constant [5 x i8] c"Leaf\00", align 1
@._OBJC_METACLASS_Leaf = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @3, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@4 = private unnamed_addr constant [2 x i8] c"n\00", align 1
@5 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@.objc_ivar_list = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @4, ptr @5, ptr @__objc_ivar_offset_Leaf.n.i, i32 4, i32 20 }] }, align 8
@.objc_sel_name_count = linkonce_odr hidden constant [6 x i8] c"count\00", comdat
@".objc_selector_count_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_count, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list.2 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Leaf__count, ptr @".objc_selector_count_i16\010:8", ptr @2 }] }, align 8
@._OBJC_CLASS_Leaf = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Leaf, ptr @._OBJC_CLASS_Bare, ptr @3, i64 0, i64 0, i64 -4, ptr @.objc_ivar_list, ptr @.objc_method_list.2, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Leaf = global ptr @._OBJC_CLASS_Leaf, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Leaf = global ptr @._OBJC_CLASS_Leaf, section "__objc_classes"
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
@llvm.used = appending global [9 x ptr] [ptr @._OBJC_INIT_CLASS_Bare, ptr @._OBJC_INIT_CLASS_Leaf, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Bare__make(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret ptr null
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Bare__answer(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 42
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Leaf__count(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Leaf.n.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: noinline optnone uwtable
define dso_local i32 @t_bare() #0 {
  %1 = alloca ptr, align 8
  %2 = load ptr, ptr @._OBJC_REF_CLASS_Leaf, align 8
  %3 = call ptr @objc_msgSend(ptr noundef %2, ptr noundef @".objc_selector_make_\0116\010:8"), !GNUObjCMessageSend !5
  store ptr %3, ptr %1, align 8
  %4 = load ptr, ptr %1, align 8
  %5 = call i32 @objc_msgSend(ptr noundef %4, ptr noundef @".objc_selector_answer_i16\010:8"), !GNUObjCMessageSend !6
  %6 = load ptr, ptr %1, align 8
  %7 = call i32 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_count_i16\010:8"), !GNUObjCMessageSend !7
  %8 = add nsw i32 %5, %7
  ret i32 %8
}

declare ptr @objc_msgSend(ptr, ...)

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
!5 = !{!"make", !"Leaf", i1 true}
!6 = !{!"answer", !"", i1 false}
!7 = !{!"count", !"", i1 false}
