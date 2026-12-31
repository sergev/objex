target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_alloc = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_alloc_\0116\010:8" = comdat any

$.objc_sel_name_init = comdat any

$".objc_selector_init_\0116\010:8" = comdat any

$.objc_sel_name_make = comdat any

$".objc_selector_make_\0116\010:8" = comdat any

$".objc_sel_name_m:" = comdat any

$".objc_sel_types_i20\010:8i16" = comdat any

$".objc_selector_m:_i20\010:8i16" = comdat any

$".objc_selector_m:_" = comdat any

$.objc_selector_make_ = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@.objc_sel_name_alloc = linkonce_odr hidden constant [6 x i8] c"alloc\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_alloc_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_alloc, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_init = linkonce_odr hidden constant [5 x i8] c"init\00", comdat
@".objc_selector_init_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_init, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@0 = private unnamed_addr constant [5 x i8] c"Base\00", align 1
@.objc_sel_name_make = linkonce_odr hidden constant [5 x i8] c"make\00", comdat
@".objc_selector_make_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_make, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Base__make, ptr @".objc_selector_make_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Base = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@".objc_sel_name_m:" = linkonce_odr hidden constant [3 x i8] c"m:\00", comdat
@".objc_sel_types_i20\010:8i16" = linkonce_odr hidden constant [11 x i8] c"i20@0:8i16\00", comdat
@".objc_selector_m:_i20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_m:", ptr @".objc_sel_types_i20\010:8i16" }, section "__objc_selectors", comdat, align 8
@2 = private unnamed_addr constant [11 x i8] c"i20@0:8i16\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Base__m_, ptr @".objc_selector_m:_i20\010:8i16", ptr @2 }] }, align 8
@._OBJC_CLASS_Base = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Base, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Base = global ptr @._OBJC_CLASS_Base, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Base = global ptr @._OBJC_CLASS_Base, section "__objc_classes"
@".objc_selector_m:_" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_m:", ptr null }, section "__objc_selectors", comdat, align 8
@.objc_selector_make_ = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_make, ptr null }, section "__objc_selectors", comdat, align 8
@3 = private unnamed_addr constant [8 x i8] c"Derived\00", align 1
@.objc_method_list.2 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Derived__make, ptr @".objc_selector_make_\0116\010:8", ptr @1 }] }, align 8
@._OBJC_METACLASS_Derived = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @3, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list.2, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@.objc_method_list.3 = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Derived__m_, ptr @".objc_selector_m:_i20\010:8i16", ptr @2 }] }, align 8
@._OBJC_CLASS_Derived = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Derived, ptr @._OBJC_CLASS_Base, ptr @3, i64 0, i64 0, i64 0, ptr null, ptr @.objc_method_list.3, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Derived = global ptr @._OBJC_CLASS_Derived, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Derived = global ptr @._OBJC_CLASS_Derived, section "__objc_classes"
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
@llvm.used = appending global [9 x ptr] [ptr @._OBJC_INIT_CLASS_Base, ptr @._OBJC_INIT_CLASS_Derived, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Base__m_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %6, align 4
  ret i32 %7
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Base__make(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call ptr @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !5
  %7 = call ptr @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_init_\0116\010:8"), !GNUObjCMessageSend !6
  ret ptr %7
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Derived__m_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca { ptr, ptr }, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr %6, align 4
  %10 = load ptr, ptr @._OBJC_REF_CLASS_Base, align 8
  %11 = getelementptr inbounds nuw { ptr, ptr }, ptr %7, i32 0, i32 0
  store ptr %8, ptr %11, align 8
  %12 = getelementptr inbounds nuw { ptr, ptr }, ptr %7, i32 0, i32 1
  store ptr %10, ptr %12, align 8
  %13 = call ptr @objc_msg_lookup_super(ptr %7, ptr @".objc_selector_m:_") #1
  %14 = call i32 %13(ptr noundef %8, ptr noundef @".objc_selector_m:_", i32 noundef %9), !GNUObjCMessageSend !7
  %15 = add nsw i32 %14, 1
  ret i32 %15
}

declare ptr @objc_msg_lookup_super(ptr, ptr)

; Function Attrs: noinline optnone uwtable
define internal ptr @_c_Derived__make(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca { ptr, ptr }, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr @._OBJC_REF_CLASS_Base, align 8
  %8 = load ptr, ptr %7, align 8
  %9 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 0
  store ptr %6, ptr %9, align 8
  %10 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 1
  store ptr %8, ptr %10, align 8
  %11 = call ptr @objc_msg_lookup_super(ptr %5, ptr @.objc_selector_make_) #1
  %12 = call ptr %11(ptr noundef %6, ptr noundef @.objc_selector_make_), !GNUObjCMessageSend !8
  ret ptr %12
}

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
!5 = !{!"alloc", !"", i1 false}
!6 = !{!"init", !"", i1 false}
!7 = !{!"m:", !"Base", i1 false}
!8 = !{!"make", !"Base", i1 true}
