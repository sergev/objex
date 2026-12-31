target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Pair = type { ptr, ptr }

$.objcv2_load_function = comdat any

$".objc_sel_name_tryWith:" = comdat any

$".objc_sel_types_i24\010:8^\0116" = comdat any

$".objc_selector_tryWith:_i24\010:8^\0116" = comdat any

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

@".objc_sel_name_tryWith:" = linkonce_odr hidden constant [9 x i8] c"tryWith:\00", comdat
@".objc_sel_types_i24\010:8^\0116" = linkonce_odr hidden constant [12 x i8] c"i24@0:8^@16\00", comdat
@".objc_selector_tryWith:_i24\010:8^\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_tryWith:", ptr @".objc_sel_types_i24\010:8^\0116" }, section "__objc_selectors", comdat, align 8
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
define dso_local void @t_unsafe(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %4 = load ptr, ptr %2, align 8
  store ptr %4, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %5)
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

declare void @t_use(ptr noundef) #2

; Function Attrs: noinline optnone uwtable
define dso_local void @t_autoreleasing(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = call ptr @t_get()
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %4 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %3) #1
  %5 = call ptr @llvm.objc.autorelease(ptr %4) #1
  %6 = load ptr, ptr %2, align 8
  store ptr %5, ptr %6, align 8
  ret void
}

declare ptr @t_get() #2

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutoreleasedReturnValue(ptr) #1

; Function Attrs: nounwind
declare ptr @llvm.objc.autorelease(ptr returned) #1

; Function Attrs: noinline optnone uwtable
define dso_local i32 @t_out_param(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  store ptr null, ptr %3, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = load ptr, ptr %3, align 8
  store ptr %7, ptr %5, align 8
  %8 = call i32 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_tryWith:_i24\010:8^\0116", ptr noundef %5), !GNUObjCMessageSend !5
  %9 = load ptr, ptr %5, align 8
  call void @llvm.objc.storeStrong(ptr %3, ptr %9) #1
  store i32 %8, ptr %4, align 4
  %10 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %10)
  %11 = load i32, ptr %4, align 4
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret i32 %11
}

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_pair(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %struct.Pair, align 8
  %4 = alloca %struct.Pair, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %7 = getelementptr inbounds nuw %struct.Pair, ptr %3, i32 0, i32 0
  %8 = load ptr, ptr %2, align 8
  %9 = call ptr @llvm.objc.retain(ptr %8) #1
  store ptr %9, ptr %7, align 8
  %10 = getelementptr inbounds nuw %struct.Pair, ptr %3, i32 0, i32 1
  %11 = load ptr, ptr %2, align 8
  %12 = call ptr @llvm.objc.retain(ptr %11) #1
  store ptr %12, ptr %10, align 8
  call void @__copy_constructor_8_8_s0_s8(ptr %4, ptr %3) #1
  %13 = getelementptr inbounds nuw %struct.Pair, ptr %4, i32 0, i32 0
  %14 = load ptr, ptr %13, align 8
  invoke void @t_use(ptr noundef %14)
          to label %15 unwind label %16

15:                                               ; preds = %1
  call void @__destructor_8_s0_s8(ptr %4) #1
  call void @__destructor_8_s0_s8(ptr %3) #1
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void

16:                                               ; preds = %1
  %17 = landingpad { ptr, i32 }
          cleanup
  %18 = extractvalue { ptr, i32 } %17, 0
  store ptr %18, ptr %5, align 8
  %19 = extractvalue { ptr, i32 } %17, 1
  store i32 %19, ptr %6, align 4
  call void @__destructor_8_s0_s8(ptr %4) #1
  call void @__destructor_8_s0_s8(ptr %3) #1
  br label %20

20:                                               ; preds = %16
  %21 = load ptr, ptr %5, align 8
  %22 = load i32, ptr %6, align 4
  %23 = insertvalue { ptr, i32 } poison, ptr %21, 0
  %24 = insertvalue { ptr, i32 } %23, i32 %22, 1
  resume { ptr, i32 } %24
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__copy_constructor_8_8_s0_s8(ptr noundef %0, ptr noundef %1) #3 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = call ptr @llvm.objc.retain(ptr %7) #1
  store ptr %8, ptr %5, align 8
  %9 = getelementptr inbounds i8, ptr %5, i64 8
  %10 = getelementptr inbounds i8, ptr %6, i64 8
  %11 = load ptr, ptr %10, align 8
  %12 = call ptr @llvm.objc.retain(ptr %11) #1
  store ptr %12, ptr %9, align 8
  ret void
}

declare i32 @__gnustep_objc_personality_v0(...)

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__destructor_8_s0_s8(ptr noundef %0) #3 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  %4 = getelementptr inbounds i8, ptr %3, i64 8
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #1
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noinline uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"tryWith:", !"", i1 false}
