target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$".objc_sel_name_setValue:" = comdat any

$".objc_sel_types_v20\010:8i16" = comdat any

$".objc_selector_setValue:_v20\010:8i16" = comdat any

$.objc_sel_name_value = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_value_i16\010:8" = comdat any

$.objc_sel_name_next = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_next_\0116\010:8" = comdat any

$".objc_sel_name_setCount:" = comdat any

$".objc_selector_setCount:_v20\010:8i16" = comdat any

$.objc_sel_name_count = comdat any

$".objc_selector_count_i16\010:8" = comdat any

$".objc_sel_name_setImplicit:" = comdat any

$".objc_selector_setImplicit:_v20\010:8i16" = comdat any

$.objc_sel_name_implicit = comdat any

$".objc_selector_implicit_i16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_cls_init_ref = comdat any

$.objc_null_class_ref = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@".objc_sel_name_setValue:" = linkonce_odr hidden constant [10 x i8] c"setValue:\00", comdat
@".objc_sel_types_v20\010:8i16" = linkonce_odr hidden constant [11 x i8] c"v20@0:8i16\00", comdat
@".objc_selector_setValue:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setValue:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_value = linkonce_odr hidden constant [6 x i8] c"value\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_value_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_value, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_next = linkonce_odr hidden constant [5 x i8] c"next\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_next_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_next, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Node = external global ptr
@".objc_sel_name_setCount:" = linkonce_odr hidden constant [10 x i8] c"setCount:\00", comdat
@".objc_selector_setCount:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setCount:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_count = linkonce_odr hidden constant [6 x i8] c"count\00", comdat
@".objc_selector_count_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_count, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setImplicit:" = linkonce_odr hidden constant [13 x i8] c"setImplicit:\00", comdat
@".objc_selector_setImplicit:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setImplicit:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_implicit = linkonce_odr hidden constant [9 x i8] c"implicit\00", comdat
@".objc_selector_implicit_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_implicit, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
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
@.objc_null_cls_init_ref = linkonce_odr hidden global { ptr } zeroinitializer, section "__objc_classes", comdat, align 8
@.objc_null_class_ref = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_refs", comdat, align 8
@.objc_null_protocol = linkonce_odr hidden global { ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr } zeroinitializer, section "__objc_protocols", comdat, align 8
@.objc_null_protocol_ref = linkonce_odr hidden global { ptr } zeroinitializer, section "__objc_protocol_refs", comdat, align 8
@.objc_null_class_alias = linkonce_odr hidden global { ptr, ptr } zeroinitializer, section "__objc_class_aliases", comdat, align 8
@.objc_null_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } zeroinitializer, section "__objc_constant_string", comdat, align 8
@llvm.used = appending global [9 x ptr] [ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_cls_init_ref, ptr @.objc_null_class_ref, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define dso_local i32 @t_dot(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_setValue:_v20\010:8i16", i32 noundef 1), !GNUObjCMessageSend !5
  %4 = load ptr, ptr %2, align 8
  %5 = call i32 @objc_msgSend(ptr noundef %4, ptr noundef @".objc_selector_value_i16\010:8"), !GNUObjCMessageSend !6
  %6 = add nsw i32 %5, 2
  call void @objc_msgSend(ptr noundef %4, ptr noundef @".objc_selector_setValue:_v20\010:8i16", i32 noundef %6), !GNUObjCMessageSend !5
  %7 = load ptr, ptr %2, align 8
  %8 = call i32 @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_value_i16\010:8"), !GNUObjCMessageSend !6
  %9 = add nsw i32 %8, 1
  call void @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_setValue:_v20\010:8i16", i32 noundef %9), !GNUObjCMessageSend !5
  %10 = load ptr, ptr %2, align 8
  %11 = call i32 @objc_msgSend(ptr noundef %10, ptr noundef @".objc_selector_value_i16\010:8"), !GNUObjCMessageSend !6
  %12 = load ptr, ptr %2, align 8
  %13 = call ptr @objc_msgSend(ptr noundef %12, ptr noundef @".objc_selector_next_\0116\010:8"), !GNUObjCMessageSend !7
  %14 = call ptr @objc_msgSend(ptr noundef %13, ptr noundef @".objc_selector_next_\0116\010:8"), !GNUObjCMessageSend !7
  call void @objc_msgSend(ptr noundef %14, ptr noundef @".objc_selector_setValue:_v20\010:8i16", i32 noundef %11), !GNUObjCMessageSend !5
  %15 = load ptr, ptr @._OBJC_REF_CLASS_Node, align 8
  call void @objc_msgSend(ptr noundef %15, ptr noundef @".objc_selector_setCount:_v20\010:8i16", i32 noundef 3), !GNUObjCMessageSend !8
  %16 = load ptr, ptr @._OBJC_REF_CLASS_Node, align 8
  %17 = call i32 @objc_msgSend(ptr noundef %16, ptr noundef @".objc_selector_count_i16\010:8"), !GNUObjCMessageSend !9
  %18 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %18, ptr noundef @".objc_selector_setImplicit:_v20\010:8i16", i32 noundef %17), !GNUObjCMessageSend !10
  %19 = load ptr, ptr %2, align 8
  %20 = call i32 @objc_msgSend(ptr noundef %19, ptr noundef @".objc_selector_implicit_i16\010:8"), !GNUObjCMessageSend !11
  ret i32 %20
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
!5 = !{!"setValue:", !"", i1 false}
!6 = !{!"value", !"", i1 false}
!7 = !{!"next", !"", i1 false}
!8 = !{!"setCount:", !"Node", i1 true}
!9 = !{!"count", !"Node", i1 true}
!10 = !{!"setImplicit:", !"", i1 false}
!11 = !{!"implicit", !"", i1 false}
