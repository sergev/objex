target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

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

@0 = private unnamed_addr constant [4 x i8] c"@id\00", align 1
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
define dso_local void @t_pool_unwind() #0 {
  %1 = call ptr @llvm.objc.autoreleasePoolPush() #1
  call void @t_may_throw()
  call void @llvm.objc.autoreleasePoolPop(ptr %1)
  ret void
}

; Function Attrs: nounwind
declare ptr @llvm.objc.autoreleasePoolPush() #1

declare void @t_may_throw() #2

; Function Attrs: nounwind
declare void @llvm.objc.autoreleasePoolPop(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_sync_unwind(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %5 = load ptr, ptr %2, align 8
  %6 = call ptr @llvm.objc.retain(ptr %5) #1
  %7 = call i32 @objc_sync_enter(ptr %6) #1
  invoke void @t_may_throw()
          to label %8 unwind label %10

8:                                                ; preds = %1
  %9 = call i32 @objc_sync_exit(ptr %6) #1
  call void @llvm.objc.release(ptr %6) #1, !clang.imprecise_release !5
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void

10:                                               ; preds = %1
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  store ptr %12, ptr %3, align 8
  %13 = extractvalue { ptr, i32 } %11, 1
  store i32 %13, ptr %4, align 4
  %14 = call i32 @objc_sync_exit(ptr %6) #1
  call void @llvm.objc.release(ptr %6) #1, !clang.imprecise_release !5
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  br label %15

15:                                               ; preds = %10
  %16 = load ptr, ptr %3, align 8
  %17 = load i32, ptr %4, align 4
  %18 = insertvalue { ptr, i32 } poison, ptr %16, 0
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1
  resume { ptr, i32 } %19
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

declare i32 @objc_sync_enter(ptr)

declare i32 @objc_sync_exit(ptr)

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

declare i32 @__gnustep_objc_personality_v0(...)

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_pool_caught() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = call ptr @llvm.objc.autoreleasePoolPush() #1
  invoke void @t_may_throw()
          to label %5 unwind label %8

5:                                                ; preds = %0
  invoke void @objc_autoreleasePoolPop(ptr %4)
          to label %6 unwind label %8

6:                                                ; preds = %5
  br label %7

7:                                                ; preds = %6, %21
  ret void

8:                                                ; preds = %5, %0
  %9 = landingpad { ptr, i32 }
          catch ptr @0
  %10 = extractvalue { ptr, i32 } %9, 0
  store ptr %10, ptr %1, align 8
  %11 = extractvalue { ptr, i32 } %9, 1
  store i32 %11, ptr %2, align 4
  br label %12

12:                                               ; preds = %8
  %13 = load i32, ptr %2, align 4
  %14 = call i32 @llvm.eh.typeid.for.p0(ptr @0) #1
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %26

16:                                               ; preds = %12
  %17 = load ptr, ptr %1, align 8
  %18 = call ptr @objc_begin_catch(ptr %17) #1
  %19 = call ptr @llvm.objc.retain(ptr %18) #1
  store ptr %19, ptr %3, align 8
  %20 = load ptr, ptr %3, align 8
  invoke void @t_use(ptr noundef %20)
          to label %21 unwind label %22

21:                                               ; preds = %16
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  call void @objc_end_catch() #1
  br label %7

22:                                               ; preds = %16
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %1, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %2, align 4
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  call void @objc_end_catch() #1
  br label %26

26:                                               ; preds = %22, %12
  %27 = load ptr, ptr %1, align 8
  %28 = load i32, ptr %2, align 4
  %29 = insertvalue { ptr, i32 } poison, ptr %27, 0
  %30 = insertvalue { ptr, i32 } %29, i32 %28, 1
  resume { ptr, i32 } %30
}

declare ptr @objc_begin_catch(ptr)

declare void @objc_end_catch()

declare void @objc_exception_rethrow(ptr)

declare void @objc_autoreleasePoolPop(ptr)

; Function Attrs: nounwind memory(none)
declare i32 @llvm.eh.typeid.for.p0(ptr) #3

declare void @t_use(ptr noundef) #2

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{}
