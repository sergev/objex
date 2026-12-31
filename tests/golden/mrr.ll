target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_retain = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_retain_\0116\010:8" = comdat any

$.objc_sel_name_release = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_release_v16\010:8" = comdat any

$.objc_sel_name_autorelease = comdat any

$".objc_selector_autorelease_\0116\010:8" = comdat any

$.objc_sel_name_dealloc = comdat any

$.objc_selector_dealloc_ = comdat any

$".objc_selector_dealloc_v16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@.objc_sel_name_retain = linkonce_odr hidden constant [7 x i8] c"retain\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_retain_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_retain, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_release = linkonce_odr hidden constant [8 x i8] c"release\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_release_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_release, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_autorelease = linkonce_odr hidden constant [12 x i8] c"autorelease\00", comdat
@".objc_selector_autorelease_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_autorelease, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@"__objc_ivar_offset_Owner.ivar.\01" = dso_local global i32 0
@.objc_sel_name_dealloc = linkonce_odr hidden constant [8 x i8] c"dealloc\00", comdat
@.objc_selector_dealloc_ = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dealloc, ptr null }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Object = external global ptr
@0 = private unnamed_addr constant [6 x i8] c"Owner\00", align 1
@._OBJC_METACLASS_Owner = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [5 x i8] c"ivar\00", align 1
@2 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@.objc_ivar_list = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @1, ptr @2, ptr @"__objc_ivar_offset_Owner.ivar.\01", i32 8, i32 28 }] }, align 8
@".objc_selector_dealloc_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dealloc, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@3 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Owner__dealloc, ptr @".objc_selector_dealloc_v16\010:8", ptr @3 }] }, align 8
@._OBJC_CLASS_Owner = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Owner, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Owner = global ptr @._OBJC_CLASS_Owner, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Owner = global ptr @._OBJC_CLASS_Owner, section "__objc_classes"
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Owner, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_mrr(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_retain_\0116\010:8"), !GNUObjCMessageSend !5
  %5 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_release_v16\010:8"), !GNUObjCMessageSend !6
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_autorelease_\0116\010:8"), !GNUObjCMessageSend !7
  ret ptr %7
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define internal void @_i_Owner__dealloc(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca { ptr, ptr }, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Owner.ivar.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  %10 = load ptr, ptr %9, align 8
  call void @objc_msgSend(ptr noundef %10, ptr noundef @".objc_selector_release_v16\010:8"), !GNUObjCMessageSend !6
  %11 = load ptr, ptr %3, align 8
  %12 = load ptr, ptr @._OBJC_REF_CLASS_Object, align 8
  %13 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 0
  store ptr %11, ptr %13, align 8
  %14 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 1
  store ptr %12, ptr %14, align 8
  %15 = call ptr @objc_msg_lookup_super(ptr %5, ptr @.objc_selector_dealloc_) #1
  call void %15(ptr noundef %11, ptr noundef @.objc_selector_dealloc_), !GNUObjCMessageSend !8
  ret void
}

declare ptr @objc_msg_lookup_super(ptr, ptr)

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"retain", !"", i1 false}
!6 = !{!"release", !"", i1 false}
!7 = !{!"autorelease", !"", i1 false}
!8 = !{!"dealloc", !"Object", i1 false}
