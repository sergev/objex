target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Holder = type { ptr }
%struct.__block_literal_generic = type { ptr, i32, i32, ptr, ptr }
%struct.__block_byref_w = type { ptr, ptr, i32, i32, ptr, ptr, ptr }
%struct.__block_byref_w.0 = type { ptr, ptr, i32, i32, ptr, ptr, ptr }

$__copy_helper_block_e8_32w = comdat any

$__destroy_helper_block_e8_32w = comdat any

$__copy_helper_block_e8_32r = comdat any

$__destroy_helper_block_e8_32r = comdat any

$.objcv2_load_function = comdat any

$"__block_descriptor_40_e8_32w_e5_v8\01?0l" = comdat any

$"__block_descriptor_40_e8_32r_e5_v8\01?0l" = comdat any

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

@_NSConcreteStackBlock = external global ptr
@.str = private unnamed_addr constant [6 x i8] c"v8@?0\00", align 1
@"__block_descriptor_40_e8_32w_e5_v8\01?0l" = linkonce_odr hidden unnamed_addr constant { i64, i64, ptr, ptr, ptr, ptr } { i64 0, i64 40, ptr @__copy_helper_block_e8_32w, ptr @__destroy_helper_block_e8_32w, ptr @.str, ptr null }, comdat, align 8
@"__block_descriptor_40_e8_32r_e5_v8\01?0l" = linkonce_odr hidden unnamed_addr constant { i64, i64, ptr, ptr, ptr, ptr } { i64 0, i64 40, ptr @__copy_helper_block_e8_32r, ptr @__destroy_helper_block_e8_32r, ptr @.str, ptr null }, comdat, align 8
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
define dso_local ptr @t_load_weak(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @llvm.objc.initWeak(ptr %3, ptr %6) #1
  %8 = invoke ptr @t_get()
          to label %9 unwind label %12

9:                                                ; preds = %1
  %10 = call ptr @llvm.objc.storeWeak(ptr %3, ptr %8) #1
  %11 = call ptr @llvm.objc.loadWeak(ptr %3) #1
  call void @llvm.objc.destroyWeak(ptr %3) #1
  ret ptr %11

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  store ptr %14, ptr %4, align 8
  %15 = extractvalue { ptr, i32 } %13, 1
  store i32 %15, ptr %5, align 4
  call void @llvm.objc.destroyWeak(ptr %3) #1
  br label %16

16:                                               ; preds = %12
  %17 = load ptr, ptr %4, align 8
  %18 = load i32, ptr %5, align 4
  %19 = insertvalue { ptr, i32 } poison, ptr %17, 0
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1
  resume { ptr, i32 } %20
}

; Function Attrs: nounwind
declare ptr @llvm.objc.initWeak(ptr, ptr) #1

declare ptr @t_get() #2

declare i32 @__gnustep_objc_personality_v0(...)

; Function Attrs: nounwind
declare ptr @llvm.objc.storeWeak(ptr, ptr) #1

; Function Attrs: nounwind
declare ptr @llvm.objc.loadWeak(ptr) #1

; Function Attrs: nounwind
declare void @llvm.objc.destroyWeak(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_copy_weak(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = call ptr @llvm.objc.initWeak(ptr %3, ptr %7) #1
  call void @llvm.objc.copyWeak(ptr %4, ptr %3) #1
  %9 = call ptr @llvm.objc.loadWeak(ptr %4) #1
  invoke void @t_use(ptr noundef %9)
          to label %10 unwind label %11

10:                                               ; preds = %1
  call void @llvm.objc.destroyWeak(ptr %4) #1
  call void @llvm.objc.destroyWeak(ptr %3) #1
  ret void

11:                                               ; preds = %1
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  store ptr %13, ptr %5, align 8
  %14 = extractvalue { ptr, i32 } %12, 1
  store i32 %14, ptr %6, align 4
  call void @llvm.objc.destroyWeak(ptr %4) #1
  call void @llvm.objc.destroyWeak(ptr %3) #1
  br label %15

15:                                               ; preds = %11
  %16 = load ptr, ptr %5, align 8
  %17 = load i32, ptr %6, align 4
  %18 = insertvalue { ptr, i32 } poison, ptr %16, 0
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1
  resume { ptr, i32 } %19
}

; Function Attrs: nounwind
declare void @llvm.objc.copyWeak(ptr, ptr) #1

declare void @t_use(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @t_struct(ptr noundef %0, ptr noundef %1) #3 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw %struct.Holder, ptr %6, i32 0, i32 0
  %8 = call ptr @llvm.objc.storeWeak(ptr %7, ptr %5) #1
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_use_weak(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @llvm.objc.loadWeak(ptr %3) #1
  call void @t_use(ptr noundef %4)
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_block(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %8 = load ptr, ptr %2, align 8
  %9 = call ptr @llvm.objc.initWeak(ptr %3, ptr %8) #1
  %10 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %10, align 8
  %11 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 1
  store i32 -1040187392, ptr %11, align 8
  %12 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 2
  store i32 0, ptr %12, align 4
  %13 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 3
  store ptr @__t_block_block_invoke, ptr %13, align 8
  %14 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32w_e5_v8\01?0l", ptr %14, align 8
  %15 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  call void @llvm.objc.copyWeak(ptr %15, ptr %3) #1
  store ptr %5, ptr %4, align 8
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.__block_literal_generic, ptr %16, i32 0, i32 3
  %18 = load ptr, ptr %17, align 8
  invoke void %18(ptr noundef %16)
          to label %19 unwind label %20

19:                                               ; preds = %1
  call void @llvm.objc.destroyWeak(ptr %15) #1
  call void @llvm.objc.destroyWeak(ptr %3) #1
  ret void

20:                                               ; preds = %1
  %21 = landingpad { ptr, i32 }
          cleanup
  %22 = extractvalue { ptr, i32 } %21, 0
  store ptr %22, ptr %6, align 8
  %23 = extractvalue { ptr, i32 } %21, 1
  store i32 %23, ptr %7, align 4
  call void @llvm.objc.destroyWeak(ptr %15) #1
  call void @llvm.objc.destroyWeak(ptr %3) #1
  br label %24

24:                                               ; preds = %20
  %25 = load ptr, ptr %6, align 8
  %26 = load i32, ptr %7, align 4
  %27 = insertvalue { ptr, i32 } poison, ptr %25, 0
  %28 = insertvalue { ptr, i32 } %27, i32 %26, 1
  resume { ptr, i32 } %28
}

; Function Attrs: noinline optnone uwtable
define internal void @__t_block_block_invoke(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr %0, ptr %3, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %5 = call ptr @llvm.objc.loadWeak(ptr %4) #1
  call void @t_use(ptr noundef %5)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__copy_helper_block_e8_32w(ptr noundef %0, ptr noundef %1) unnamed_addr #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %6, i32 0, i32 5
  call void @llvm.objc.copyWeak(ptr %8, ptr %7) #1
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__destroy_helper_block_e8_32w(ptr noundef %0) unnamed_addr #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 5
  call void @llvm.objc.destroyWeak(ptr %4) #1
  ret void
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_block_byref(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %struct.__block_byref_w, align 8
  %4 = alloca ptr, align 8
  %5 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 0
  store ptr null, ptr %8, align 8
  %9 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 1
  store ptr %3, ptr %9, align 8
  %10 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 2
  store i32 1107296256, ptr %10, align 8
  %11 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 3
  store i32 48, ptr %11, align 4
  %12 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 4
  store ptr @__Block_byref_object_copy_, ptr %12, align 8
  %13 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 5
  store ptr @__Block_byref_object_dispose_, ptr %13, align 8
  %14 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 6
  %15 = load ptr, ptr %2, align 8
  %16 = call ptr @llvm.objc.initWeak(ptr %14, ptr %15) #1
  %17 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 6
  %18 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %18, align 8
  %19 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 1
  store i32 -1040187392, ptr %19, align 8
  %20 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 2
  store i32 0, ptr %20, align 4
  %21 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 3
  store ptr @__t_block_byref_block_invoke, ptr %21, align 8
  %22 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32r_e5_v8\01?0l", ptr %22, align 8
  %23 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  store ptr %3, ptr %23, align 8
  store ptr %5, ptr %4, align 8
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds nuw %struct.__block_literal_generic, ptr %24, i32 0, i32 3
  %26 = load ptr, ptr %25, align 8
  invoke void %26(ptr noundef %24)
          to label %27 unwind label %28

27:                                               ; preds = %1
  call void @_Block_object_dispose(ptr %3, i32 8) #1
  call void @llvm.objc.destroyWeak(ptr %17) #1
  ret void

28:                                               ; preds = %1
  %29 = landingpad { ptr, i32 }
          cleanup
  %30 = extractvalue { ptr, i32 } %29, 0
  store ptr %30, ptr %6, align 8
  %31 = extractvalue { ptr, i32 } %29, 1
  store i32 %31, ptr %7, align 4
  call void @_Block_object_dispose(ptr %3, i32 8) #1
  call void @llvm.objc.destroyWeak(ptr %17) #1
  br label %32

32:                                               ; preds = %28
  %33 = load ptr, ptr %6, align 8
  %34 = load i32, ptr %7, align 4
  %35 = insertvalue { ptr, i32 } poison, ptr %33, 0
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1
  resume { ptr, i32 } %36
}

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_copy_(ptr noundef %0, ptr noundef %1) #4 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %5, i32 0, i32 6
  %7 = load ptr, ptr %4, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %7, i32 0, i32 6
  call void @llvm.objc.moveWeak(ptr %6, ptr %8) #1
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.moveWeak(ptr, ptr) #1

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_dispose_(ptr noundef %0) #4 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.__block_byref_w, ptr %3, i32 0, i32 6
  call void @llvm.objc.destroyWeak(ptr %4) #1
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @__t_block_byref_block_invoke(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr %0, ptr %3, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %5 = load ptr, ptr %4, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_w.0, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_w.0, ptr %7, i32 0, i32 6
  %9 = call ptr @llvm.objc.storeWeak(ptr %8, ptr null) #1
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__copy_helper_block_e8_32r(ptr noundef %0, ptr noundef %1) unnamed_addr #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %6, i32 0, i32 5
  %9 = load ptr, ptr %7, align 8
  call void @_Block_object_assign(ptr %8, ptr %9, i32 8) #1
  ret void
}

declare void @_Block_object_assign(ptr noundef, ptr noundef, i32 noundef) #2

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__destroy_helper_block_e8_32r(ptr noundef %0) unnamed_addr #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 5
  %5 = load ptr, ptr %4, align 8
  call void @_Block_object_dispose(ptr %5, i32 8) #1
  ret void
}

declare void @_Block_object_dispose(ptr noundef, i32 noundef) #2

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { noinline uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
