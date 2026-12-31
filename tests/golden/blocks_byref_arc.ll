target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.__block_byref_n = type { ptr, ptr, i32, i32, i32 }
%struct.__block_byref_n.0 = type { ptr, ptr, i32, i32, i32 }
%struct.__block_byref_o = type { ptr, ptr, i32, i32, ptr, ptr, ptr }
%struct.__block_byref_o.1 = type { ptr, ptr, i32, i32, ptr, ptr, ptr }
%struct.__block_byref_b = type { ptr, ptr, i32, i32, ptr, ptr, ptr }
%struct.__block_byref_b.2 = type { ptr, ptr, i32, i32, ptr, ptr, ptr }

$__copy_helper_block_e8_32r = comdat any

$__destroy_helper_block_e8_32r = comdat any

$.objcv2_load_function = comdat any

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
define dso_local void @t_byref_scalar() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca %struct.__block_byref_n, align 8
  %2 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 0
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 1
  store ptr %1, ptr %6, align 8
  %7 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 2
  store i32 536870912, ptr %7, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 3
  store i32 32, ptr %8, align 4
  %9 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 4
  store i32 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %10, align 8
  %11 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 1
  store i32 -1040187392, ptr %11, align 8
  %12 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 2
  store i32 0, ptr %12, align 4
  %13 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 3
  store ptr @__t_byref_scalar_block_invoke, ptr %13, align 8
  %14 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32r_e5_v8\01?0l", ptr %14, align 8
  %15 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 5
  store ptr %1, ptr %15, align 8
  invoke void @t_take(ptr noundef %2)
          to label %16 unwind label %23

16:                                               ; preds = %0
  %17 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %1, i32 0, i32 1
  %18 = load ptr, ptr %17, align 8
  %19 = getelementptr inbounds nuw %struct.__block_byref_n, ptr %18, i32 0, i32 4
  %20 = load i32, ptr %19, align 8
  %21 = sext i32 %20 to i64
  invoke void @t_use_int(i64 noundef %21)
          to label %22 unwind label %23

22:                                               ; preds = %16
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  ret void

23:                                               ; preds = %16, %0
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  br label %27

27:                                               ; preds = %23
  %28 = load ptr, ptr %3, align 8
  %29 = load i32, ptr %4, align 4
  %30 = insertvalue { ptr, i32 } poison, ptr %28, 0
  %31 = insertvalue { ptr, i32 } %30, i32 %29, 1
  resume { ptr, i32 } %31
}

declare void @t_take(ptr noundef) #1

; Function Attrs: noinline optnone uwtable
define internal void @__t_byref_scalar_block_invoke(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr %0, ptr %3, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %5 = load ptr, ptr %4, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_n.0, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_n.0, ptr %7, i32 0, i32 4
  %9 = load i32, ptr %8, align 8
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr %8, align 8
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__copy_helper_block_e8_32r(ptr noundef %0, ptr noundef %1) unnamed_addr #2 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %6, i32 0, i32 5
  %9 = load ptr, ptr %7, align 8
  call void @_Block_object_assign(ptr %8, ptr %9, i32 8) #3
  ret void
}

declare void @_Block_object_assign(ptr noundef, ptr noundef, i32 noundef) #1

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__destroy_helper_block_e8_32r(ptr noundef %0) unnamed_addr #2 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 5
  %5 = load ptr, ptr %4, align 8
  call void @_Block_object_dispose(ptr %5, i32 8) #3
  ret void
}

declare void @_Block_object_dispose(ptr noundef, i32 noundef) #1

declare i32 @__gnustep_objc_personality_v0(...)

declare void @t_use_int(i64 noundef) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_byref_object() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca %struct.__block_byref_o, align 8
  %2 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 0
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 1
  store ptr %1, ptr %6, align 8
  %7 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 2
  store i32 838860800, ptr %7, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 3
  store i32 48, ptr %8, align 4
  %9 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 4
  store ptr @__Block_byref_object_copy_, ptr %9, align 8
  %10 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 5
  store ptr @__Block_byref_object_dispose_, ptr %10, align 8
  %11 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 6
  store ptr null, ptr %11, align 8
  %12 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 6
  %13 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %13, align 8
  %14 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 1
  store i32 -1040187392, ptr %14, align 8
  %15 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 2
  store i32 0, ptr %15, align 4
  %16 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 3
  store ptr @__t_byref_object_block_invoke, ptr %16, align 8
  %17 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32r_e5_v8\01?0l", ptr %17, align 8
  %18 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 5
  store ptr %1, ptr %18, align 8
  invoke void @t_take(ptr noundef %2)
          to label %19 unwind label %25

19:                                               ; preds = %0
  %20 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %1, i32 0, i32 1
  %21 = load ptr, ptr %20, align 8
  %22 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %21, i32 0, i32 6
  %23 = load ptr, ptr %22, align 8
  invoke void @t_use(ptr noundef %23)
          to label %24 unwind label %25

24:                                               ; preds = %19
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  call void @llvm.objc.storeStrong(ptr %12, ptr null) #3
  ret void

25:                                               ; preds = %19, %0
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  store ptr %27, ptr %3, align 8
  %28 = extractvalue { ptr, i32 } %26, 1
  store i32 %28, ptr %4, align 4
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  br label %29

29:                                               ; preds = %25
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = insertvalue { ptr, i32 } poison, ptr %30, 0
  %33 = insertvalue { ptr, i32 } %32, i32 %31, 1
  resume { ptr, i32 } %33
}

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_copy_(ptr noundef %0, ptr noundef %1) #2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %5, i32 0, i32 6
  %7 = load ptr, ptr %4, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %7, i32 0, i32 6
  %9 = load ptr, ptr %8, align 8
  store ptr null, ptr %6, align 8
  call void @llvm.objc.storeStrong(ptr %6, ptr %9) #3
  call void @llvm.objc.storeStrong(ptr %8, ptr null) #3
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #3

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_dispose_(ptr noundef %0) #2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.__block_byref_o, ptr %3, i32 0, i32 6
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #3
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @__t_byref_object_block_invoke(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr %0, ptr %3, align 8
  %4 = call ptr @t_get()
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %5 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %4) #3
  %6 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_o.1, ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %struct.__block_byref_o.1, ptr %9, i32 0, i32 6
  %11 = load ptr, ptr %10, align 8
  store ptr %5, ptr %10, align 8
  call void @llvm.objc.release(ptr %11) #3
  ret void
}

declare ptr @t_get() #1

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutoreleasedReturnValue(ptr) #3

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #3

declare void @t_use(ptr noundef) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_byref_block() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca %struct.__block_byref_b, align 8
  %2 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 0
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 1
  store ptr %1, ptr %6, align 8
  %7 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 2
  store i32 838860800, ptr %7, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 3
  store i32 48, ptr %8, align 4
  %9 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 4
  store ptr @__Block_byref_object_copy_.1, ptr %9, align 8
  %10 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 5
  store ptr @__Block_byref_object_dispose_.2, ptr %10, align 8
  %11 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 6
  store ptr null, ptr %11, align 8
  %12 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %1, i32 0, i32 6
  %13 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %13, align 8
  %14 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 1
  store i32 -1040187392, ptr %14, align 8
  %15 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 2
  store i32 0, ptr %15, align 4
  %16 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 3
  store ptr @__t_byref_block_block_invoke, ptr %16, align 8
  %17 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32r_e5_v8\01?0l", ptr %17, align 8
  %18 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %2, i32 0, i32 5
  store ptr %1, ptr %18, align 8
  invoke void @t_take(ptr noundef %2)
          to label %19 unwind label %20

19:                                               ; preds = %0
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  call void @llvm.objc.storeStrong(ptr %12, ptr null) #3
  ret void

20:                                               ; preds = %0
  %21 = landingpad { ptr, i32 }
          cleanup
  %22 = extractvalue { ptr, i32 } %21, 0
  store ptr %22, ptr %3, align 8
  %23 = extractvalue { ptr, i32 } %21, 1
  store i32 %23, ptr %4, align 4
  call void @_Block_object_dispose(ptr %1, i32 8) #3
  br label %24

24:                                               ; preds = %20
  %25 = load ptr, ptr %3, align 8
  %26 = load i32, ptr %4, align 4
  %27 = insertvalue { ptr, i32 } poison, ptr %25, 0
  %28 = insertvalue { ptr, i32 } %27, i32 %26, 1
  resume { ptr, i32 } %28
}

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_copy_.1(ptr noundef %0, ptr noundef %1) #2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %5, i32 0, i32 6
  %7 = load ptr, ptr %4, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %7, i32 0, i32 6
  %9 = load ptr, ptr %8, align 8
  %10 = call ptr @llvm.objc.retainBlock(ptr %9) #3
  store ptr %10, ptr %6, align 8
  ret void
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retainBlock(ptr) #3

; Function Attrs: noinline uwtable
define internal void @__Block_byref_object_dispose_.2(ptr noundef %0) #2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.__block_byref_b, ptr %3, i32 0, i32 6
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #3
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @__t_byref_block_block_invoke(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  store ptr %0, ptr %3, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %5 = load ptr, ptr %4, align 8
  %6 = getelementptr inbounds nuw %struct.__block_byref_b.2, ptr %5, i32 0, i32 1
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.__block_byref_b.2, ptr %7, i32 0, i32 6
  %9 = load ptr, ptr %8, align 8
  store ptr null, ptr %8, align 8
  call void @llvm.objc.release(ptr %9) #3
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { noinline uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
