target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_alloc = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_alloc_\0116\010:8" = comdat any

$.objc_sel_name_init = comdat any

$".objc_selector_init_\0116\010:8" = comdat any

$.objc_sel_name_new = comdat any

$".objc_selector_new_\0116\010:8" = comdat any

$.objc_sel_name_copy = comdat any

$".objc_selector_copy_\0116\010:8" = comdat any

$.objc_sel_name_mutableCopy = comdat any

$".objc_selector_mutableCopy_\0116\010:8" = comdat any

$".objc_sel_name_initWithValue:" = comdat any

$".objc_sel_types_\0120\010:8i16" = comdat any

$".objc_selector_initWithValue:_\0120\010:8i16" = comdat any

$.objc_sel_name_make = comdat any

$".objc_selector_make_\0116\010:8" = comdat any

$.objc_sel_name_peek = comdat any

$".objc_selector_peek_\0116\010:8" = comdat any

$".objc_sel_name_take:" = comdat any

$".objc_sel_types_v24\010:8\0116" = comdat any

$".objc_selector_take:_v24\010:8\0116" = comdat any

$.objc_sel_name_eat = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_eat_v16\010:8" = comdat any

$.objc_sel_name_allocLike = comdat any

$".objc_selector_allocLike_\0116\010:8" = comdat any

$.objc_selector_init_ = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@._OBJC_REF_CLASS_Thing = global ptr @._OBJC_CLASS_Thing, section "__objc_class_refs"
@.objc_sel_name_alloc = linkonce_odr hidden constant [6 x i8] c"alloc\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_alloc_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_alloc, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_init = linkonce_odr hidden constant [5 x i8] c"init\00", comdat
@".objc_selector_init_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_init, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_new = linkonce_odr hidden constant [4 x i8] c"new\00", comdat
@".objc_selector_new_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_new, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_copy = linkonce_odr hidden constant [5 x i8] c"copy\00", comdat
@".objc_selector_copy_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_copy, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_mutableCopy = linkonce_odr hidden constant [12 x i8] c"mutableCopy\00", comdat
@".objc_selector_mutableCopy_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_mutableCopy, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_initWithValue:" = linkonce_odr hidden constant [15 x i8] c"initWithValue:\00", comdat
@".objc_sel_types_\0120\010:8i16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8i16\00", comdat
@".objc_selector_initWithValue:_\0120\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_initWithValue:", ptr @".objc_sel_types_\0120\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_make = linkonce_odr hidden constant [5 x i8] c"make\00", comdat
@".objc_selector_make_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_make, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_peek = linkonce_odr hidden constant [5 x i8] c"peek\00", comdat
@".objc_selector_peek_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_peek, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_take:" = linkonce_odr hidden constant [6 x i8] c"take:\00", comdat
@".objc_sel_types_v24\010:8\0116" = linkonce_odr hidden constant [11 x i8] c"v24@0:8@16\00", comdat
@".objc_selector_take:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_take:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_eat = linkonce_odr hidden constant [4 x i8] c"eat\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_eat_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_eat, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_allocLike = linkonce_odr hidden constant [10 x i8] c"allocLike\00", comdat
@".objc_selector_allocLike_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_allocLike, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_selector_init_ = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_init, ptr null }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Object = external global ptr
@0 = private unnamed_addr constant [6 x i8] c"Thing\00", align 1
@._OBJC_METACLASS_Thing = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [11 x i8] c"@20@0:8i16\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Thing__initWithValue_, ptr @".objc_selector_initWithValue:_\0120\010:8i16", ptr @1 }] }, align 8
@._OBJC_CLASS_Thing = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Thing, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_INIT_CLASS_Thing = global ptr @._OBJC_CLASS_Thing, section "__objc_classes"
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Thing, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_alloc_init() #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !5
  %3 = call ptr @objc_msgSend(ptr noundef %2, ptr noundef @".objc_selector_init_\0116\010:8"), !GNUObjCMessageSend !6
  %4 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %3) #1
  ret ptr %4
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: nounwind
declare ptr @llvm.objc.autoreleaseReturnValue(ptr returned) #1

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_new() #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_new_\0116\010:8"), !GNUObjCMessageSend !7
  %3 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %2) #1
  ret ptr %3
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_copy(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_copy_\0116\010:8"), !GNUObjCMessageSend !8
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  %5 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %4) #1
  ret ptr %5
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_mutable(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_mutableCopy_\0116\010:8"), !GNUObjCMessageSend !9
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  %5 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %4) #1
  ret ptr %5
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_init_value() #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !5
  %3 = call ptr @objc_msgSend(ptr noundef %2, ptr noundef @".objc_selector_initWithValue:_\0120\010:8i16", i32 noundef 1), !GNUObjCMessageSend !10
  %4 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %3) #1
  ret ptr %4
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_make(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_make_\0116\010:8"), !GNUObjCMessageSend !11
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  %5 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %4) #1
  ret ptr %5
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_peek(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_peek_\0116\010:8"), !GNUObjCMessageSend !12
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %5 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %4) #1
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  %6 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %5) #1
  ret ptr %6
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutoreleasedReturnValue(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_take(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr null, ptr %3, align 8
  call void @llvm.objc.storeStrong(ptr %3, ptr %0) #1
  store ptr null, ptr %4, align 8
  call void @llvm.objc.storeStrong(ptr %4, ptr %1) #1
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = call ptr @llvm.objc.retain(ptr %6) #1
  %8 = icmp eq ptr %5, null
  br i1 %8, label %10, label %9

9:                                                ; preds = %2
  call void @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_take:_v24\010:8\0116", ptr noundef %7), !GNUObjCMessageSend !13
  br label %11

10:                                               ; preds = %2
  call void @llvm.objc.release(ptr %7) #1, !clang.imprecise_release !14
  br label %11

11:                                               ; preds = %10, %9
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #1
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  ret void
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_eat(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @llvm.objc.retain(ptr %3) #1
  call void @objc_msgSend(ptr noundef %4, ptr noundef @".objc_selector_eat_v16\010:8"), !GNUObjCMessageSend !15
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_alloc_like() #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_allocLike_\0116\010:8"), !GNUObjCMessageSend !16
  %3 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %2) #1
  ret ptr %3
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Thing__initWithValue_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca { ptr, ptr }, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  store ptr null, ptr %4, align 8
  %9 = load ptr, ptr @._OBJC_REF_CLASS_Object, align 8
  %10 = getelementptr inbounds nuw { ptr, ptr }, ptr %7, i32 0, i32 0
  store ptr %8, ptr %10, align 8
  %11 = getelementptr inbounds nuw { ptr, ptr }, ptr %7, i32 0, i32 1
  store ptr %9, ptr %11, align 8
  %12 = call ptr @objc_msg_lookup_super(ptr %7, ptr @.objc_selector_init_) #1
  %13 = call ptr %12(ptr noundef %8, ptr noundef @.objc_selector_init_), !GNUObjCMessageSend !17
  store ptr %13, ptr %4, align 8
  call void @llvm.objc.storeStrong(ptr %4, ptr %13) #1
  %14 = load ptr, ptr %4, align 8
  %15 = call ptr @llvm.objc.retain(ptr %14) #1
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #1
  ret ptr %15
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
!5 = !{!"alloc", !"Thing", i1 true}
!6 = !{!"init", !"", i1 false}
!7 = !{!"new", !"Thing", i1 true}
!8 = !{!"copy", !"", i1 false}
!9 = !{!"mutableCopy", !"", i1 false}
!10 = !{!"initWithValue:", !"", i1 false}
!11 = !{!"make", !"", i1 false}
!12 = !{!"peek", !"", i1 false}
!13 = !{!"take:", !"", i1 false}
!14 = !{}
!15 = !{!"eat", !"", i1 false}
!16 = !{!"allocLike", !"Thing", i1 true}
!17 = !{!"init", !"Object", i1 false}
