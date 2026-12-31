target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$".objc_sel_name_add:" = comdat any

$".objc_sel_types_v24\010:8q16" = comdat any

$".objc_selector_add:_v24\010:8q16" = comdat any

$".objc_sel_name_setCount:" = comdat any

$".objc_selector_setCount:_v24\010:8q16" = comdat any

$".objc_sel_name_post:" = comdat any

$".objc_sel_types_Vv24\010:8q16" = comdat any

$".objc_selector_post:_Vv24\010:8q16" = comdat any

$.objc_sel_name_total = comdat any

$".objc_sel_types_q16\010:8" = comdat any

$".objc_selector_total_q16\010:8" = comdat any

$".objc_sel_name_priceOf:times:" = comdat any

$".objc_sel_types_q32\010:8q16d24" = comdat any

$".objc_selector_priceOf:times:_q32\010:8q16d24" = comdat any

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

@".objc_sel_name_add:" = linkonce_odr hidden constant [5 x i8] c"add:\00", comdat
@".objc_sel_types_v24\010:8q16" = linkonce_odr hidden constant [11 x i8] c"v24@0:8q16\00", comdat
@".objc_selector_add:_v24\010:8q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_add:", ptr @".objc_sel_types_v24\010:8q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setCount:" = linkonce_odr hidden constant [10 x i8] c"setCount:\00", comdat
@".objc_selector_setCount:_v24\010:8q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setCount:", ptr @".objc_sel_types_v24\010:8q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_post:" = linkonce_odr hidden constant [6 x i8] c"post:\00", comdat
@".objc_sel_types_Vv24\010:8q16" = linkonce_odr hidden constant [12 x i8] c"Vv24@0:8q16\00", comdat
@".objc_selector_post:_Vv24\010:8q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_post:", ptr @".objc_sel_types_Vv24\010:8q16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_total = linkonce_odr hidden constant [6 x i8] c"total\00", comdat
@".objc_sel_types_q16\010:8" = linkonce_odr hidden constant [8 x i8] c"q16@0:8\00", comdat
@".objc_selector_total_q16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_total, ptr @".objc_sel_types_q16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_priceOf:times:" = linkonce_odr hidden constant [15 x i8] c"priceOf:times:\00", comdat
@".objc_sel_types_q32\010:8q16d24" = linkonce_odr hidden constant [14 x i8] c"q32@0:8q16d24\00", comdat
@".objc_selector_priceOf:times:_q32\010:8q16d24" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_priceOf:times:", ptr @".objc_sel_types_q32\010:8q16d24" }, section "__objc_selectors", comdat, align 8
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
define dso_local void @t_change(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_add:_v24\010:8q16", i64 noundef 1), !GNUObjCMessageSend !5
  ret void
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_setter(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_setCount:_v24\010:8q16", i64 noundef 2), !GNUObjCMessageSend !6
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_oneway(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_post:_Vv24\010:8q16", i64 noundef 3), !GNUObjCMessageSend !7
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local i64 @t_getter(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i64 @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_total_q16\010:8"), !GNUObjCMessageSend !8
  ret i64 %4
}

; Function Attrs: noinline optnone uwtable
define dso_local i64 @t_question(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i64 @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_priceOf:times:_q32\010:8q16d24", i64 noundef 4, double noundef 1.500000e+00), !GNUObjCMessageSend !9
  ret i64 %4
}

; Function Attrs: noinline optnone uwtable
define dso_local i64 @t_untyped(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call i64 @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_total_q16\010:8"), !GNUObjCMessageSend !8
  ret i64 %4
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
!5 = !{!"add:", !"", i1 false}
!6 = !{!"setCount:", !"", i1 false}
!7 = !{!"post:", !"", i1 false}
!8 = !{!"total", !"", i1 false}
!9 = !{!"priceOf:times:", !"", i1 false}
