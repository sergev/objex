target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_alloc = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_alloc_\0116\010:8" = comdat any

$.objc_sel_name_class = comdat any

$".objc_sel_types_#16\010:8" = comdat any

$".objc_selector_class_#16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [5 x i8] c"Here\00", align 1
@._OBJC_METACLASS_Here = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@._OBJC_CLASS_Here = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Here, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Here = global ptr @._OBJC_CLASS_Here, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Here = global ptr @._OBJC_CLASS_Here, section "__objc_classes"
@.objc_sel_name_alloc = linkonce_odr hidden constant [6 x i8] c"alloc\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_alloc_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_alloc, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Elsewhere = external global ptr
@.objc_sel_name_class = linkonce_odr hidden constant [6 x i8] c"class\00", comdat
@".objc_sel_types_#16\010:8" = linkonce_odr hidden constant [8 x i8] c"#16@0:8\00", comdat
@".objc_selector_class_#16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_class, ptr @".objc_sel_types_#16\010:8" }, section "__objc_selectors", comdat, align 8
@._OBJC_WEAK_REF_CLASS_Weak = global ptr @._OBJC_CLASS_Weak
@._OBJC_CLASS_Weak = extern_weak global i8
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Here, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define dso_local void @t_refs() #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Here, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !5
  call void @t_use(ptr noundef %2)
  %3 = load ptr, ptr @._OBJC_REF_CLASS_Elsewhere, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !6
  call void @t_use(ptr noundef %4)
  %5 = load ptr, ptr @._OBJC_REF_CLASS_Here, align 8
  %6 = call ptr @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_class_#16\010:8"), !GNUObjCMessageSend !7
  call void @t_use(ptr noundef %6)
  %7 = load ptr, ptr @._OBJC_REF_CLASS_Elsewhere, align 8
  %8 = call ptr @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_class_#16\010:8"), !GNUObjCMessageSend !8
  call void @t_use(ptr noundef %8)
  %9 = load ptr, ptr @._OBJC_WEAK_REF_CLASS_Weak, align 8
  %10 = call ptr @objc_msgSend(ptr noundef %9, ptr noundef @".objc_selector_alloc_\0116\010:8"), !GNUObjCMessageSend !9
  call void @t_use(ptr noundef %10)
  ret void
}

declare void @t_use(ptr noundef) #1

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_forward(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @t_use(ptr noundef %3)
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"alloc", !"Here", i1 true}
!6 = !{!"alloc", !"Elsewhere", i1 true}
!7 = !{!"class", !"Here", i1 true}
!8 = !{!"class", !"Elsewhere", i1 true}
!9 = !{!"alloc", !"Weak", i1 true}
