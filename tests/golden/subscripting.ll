target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$".objc_sel_name_objectAtIndexedSubscript:" = comdat any

$".objc_sel_types_\0124\010:8Q16" = comdat any

$".objc_selector_objectAtIndexedSubscript:_\0124\010:8Q16" = comdat any

$".objc_sel_name_setObject:atIndexedSubscript:" = comdat any

$".objc_sel_types_v32\010:8\0116Q24" = comdat any

$".objc_selector_setObject:atIndexedSubscript:_v32\010:8\0116Q24" = comdat any

$".objc_sel_name_objectForKeyedSubscript:" = comdat any

$".objc_sel_types_\0124\010:8\0116" = comdat any

$".objc_selector_objectForKeyedSubscript:_\0124\010:8\0116" = comdat any

$".objc_sel_name_setObject:forKeyedSubscript:" = comdat any

$".objc_sel_types_v32\010:8\0116\0124" = comdat any

$".objc_selector_setObject:forKeyedSubscript:_v32\010:8\0116\0124" = comdat any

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

@".objc_sel_name_objectAtIndexedSubscript:" = linkonce_odr hidden constant [26 x i8] c"objectAtIndexedSubscript:\00", comdat
@".objc_sel_types_\0124\010:8Q16" = linkonce_odr hidden constant [11 x i8] c"@24@0:8Q16\00", comdat
@".objc_selector_objectAtIndexedSubscript:_\0124\010:8Q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_objectAtIndexedSubscript:", ptr @".objc_sel_types_\0124\010:8Q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setObject:atIndexedSubscript:" = linkonce_odr hidden constant [30 x i8] c"setObject:atIndexedSubscript:\00", comdat
@".objc_sel_types_v32\010:8\0116Q24" = linkonce_odr hidden constant [14 x i8] c"v32@0:8@16Q24\00", comdat
@".objc_selector_setObject:atIndexedSubscript:_v32\010:8\0116Q24" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setObject:atIndexedSubscript:", ptr @".objc_sel_types_v32\010:8\0116Q24" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_objectForKeyedSubscript:" = linkonce_odr hidden constant [25 x i8] c"objectForKeyedSubscript:\00", comdat
@".objc_sel_types_\0124\010:8\0116" = linkonce_odr hidden constant [11 x i8] c"@24@0:8@16\00", comdat
@".objc_selector_objectForKeyedSubscript:_\0124\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_objectForKeyedSubscript:", ptr @".objc_sel_types_\0124\010:8\0116" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setObject:forKeyedSubscript:" = linkonce_odr hidden constant [29 x i8] c"setObject:forKeyedSubscript:\00", comdat
@".objc_sel_types_v32\010:8\0116\0124" = linkonce_odr hidden constant [14 x i8] c"v32@0:8@16@24\00", comdat
@".objc_selector_setObject:forKeyedSubscript:_v32\010:8\0116\0124" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setObject:forKeyedSubscript:", ptr @".objc_sel_types_v32\010:8\0116\0124" }, section "__objc_selectors", comdat, align 8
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
define dso_local ptr @t_get_index(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_objectAtIndexedSubscript:_\0124\010:8Q16", i64 noundef 2), !GNUObjCMessageSend !5
  ret ptr %4
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_set_index(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  call void @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_setObject:atIndexedSubscript:_v32\010:8\0116Q24", ptr noundef %5, i64 noundef 3), !GNUObjCMessageSend !6
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_get_key(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = call ptr @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_objectForKeyedSubscript:_\0124\010:8\0116", ptr noundef %6), !GNUObjCMessageSend !7
  ret ptr %7
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_set_key(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  call void @objc_msgSend(ptr noundef %8, ptr noundef @".objc_selector_setObject:forKeyedSubscript:_v32\010:8\0116\0124", ptr noundef %7, ptr noundef %9), !GNUObjCMessageSend !8
  ret void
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
!5 = !{!"objectAtIndexedSubscript:", !"", i1 false}
!6 = !{!"setObject:atIndexedSubscript:", !"", i1 false}
!7 = !{!"objectForKeyedSubscript:", !"", i1 false}
!8 = !{!"setObject:forKeyedSubscript:", !"", i1 false}
