target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.__block_literal_generic = type { ptr, i32, i32, ptr, ptr }

$__copy_helper_block_e8_32b = comdat any

$__destroy_helper_block_e8_32s = comdat any

$.objcv2_load_function = comdat any

$"__block_descriptor_36_e8_i12\01?0i8l" = comdat any

$"__block_descriptor_40_e8_32bs_e8_i12\01?0i8l" = comdat any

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
@.str = private unnamed_addr constant [9 x i8] c"i12@?0i8\00", align 1
@"__block_descriptor_36_e8_i12\01?0i8l" = linkonce_odr hidden unnamed_addr constant { i64, i64, ptr, ptr } { i64 0, i64 36, ptr @.str, ptr null }, comdat, align 8
@t_global_fn = dso_local global ptr null, align 8
@"__block_descriptor_40_e8_32bs_e8_i12\01?0i8l" = linkonce_odr hidden unnamed_addr constant { i64, i64, ptr, ptr, ptr, ptr } { i64 0, i64 40, ptr @__copy_helper_block_e8_32b, ptr @__destroy_helper_block_e8_32s, ptr @.str, ptr null }, comdat, align 8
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

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_make(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca <{ ptr, i32, i32, ptr, ptr, i32 }>, align 8
  store i32 %0, ptr %2, align 4
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %4, align 8
  %5 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 1
  store i32 -1073741824, ptr %5, align 8
  %6 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 2
  store i32 0, ptr %6, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 3
  store ptr @__t_make_block_invoke, ptr %7, align 8
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 4
  store ptr @"__block_descriptor_36_e8_i12\01?0i8l", ptr %8, align 8
  %9 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 5
  %10 = load i32, ptr %2, align 4
  store i32 %10, ptr %9, align 8
  %11 = call ptr @llvm.objc.retainBlock(ptr %3) #2, !clang.arc.copy_on_escape !5
  %12 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %11) #2
  ret ptr %12
}

; Function Attrs: noinline optnone uwtable
define internal i32 @__t_make_block_invoke(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load i32, ptr %4, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %0, i32 0, i32 5
  %8 = load i32, ptr %7, align 8
  %9 = add nsw i32 %6, %8
  ret i32 %9
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retainBlock(ptr) #2

; Function Attrs: nounwind
declare ptr @llvm.objc.autoreleaseReturnValue(ptr returned) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @t_store(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca <{ ptr, i32, i32, ptr, ptr, i32 }>, align 8
  store i32 %0, ptr %2, align 4
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %4, align 8
  %5 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 1
  store i32 -1073741824, ptr %5, align 8
  %6 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 2
  store i32 0, ptr %6, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 3
  store ptr @__t_store_block_invoke, ptr %7, align 8
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 4
  store ptr @"__block_descriptor_36_e8_i12\01?0i8l", ptr %8, align 8
  %9 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %3, i32 0, i32 5
  %10 = load i32, ptr %2, align 4
  store i32 %10, ptr %9, align 8
  %11 = call ptr @llvm.objc.retainBlock(ptr %3) #2, !clang.arc.copy_on_escape !5
  %12 = load ptr, ptr @t_global_fn, align 8
  store ptr %11, ptr @t_global_fn, align 8
  call void @llvm.objc.release(ptr %12) #2
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i32 @__t_store_block_invoke(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load i32, ptr %4, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %0, i32 0, i32 5
  %8 = load i32, ptr %7, align 8
  %9 = mul nsw i32 %6, %8
  ret i32 %9
}

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #2

; Function Attrs: noinline optnone uwtable
define dso_local void @t_pass(i32 noundef %0, ptr noundef %1) #1 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca <{ ptr, i32, i32, ptr, ptr, i32 }>, align 8
  store i32 %0, ptr %3, align 4
  store ptr null, ptr %4, align 8
  call void @llvm.objc.storeStrong(ptr %4, ptr %1) #2
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw %struct.__block_literal_generic, ptr %6, i32 0, i32 3
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %8, align 8
  %9 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 1
  store i32 -1073741824, ptr %9, align 8
  %10 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 2
  store i32 0, ptr %10, align 4
  %11 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 3
  store ptr @__t_pass_block_invoke, ptr %11, align 8
  %12 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 4
  store ptr @"__block_descriptor_36_e8_i12\01?0i8l", ptr %12, align 8
  %13 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %5, i32 0, i32 5
  %14 = load i32, ptr %3, align 4
  store i32 %14, ptr %13, align 8
  %15 = load ptr, ptr %7, align 8
  call void %15(ptr noundef %6, ptr noundef %5)
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #2
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #2

; Function Attrs: noinline optnone uwtable
define internal i32 @__t_pass_block_invoke(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = load i32, ptr %4, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, i32 }>, ptr %0, i32 0, i32 5
  %8 = load i32, ptr %7, align 8
  %9 = sub nsw i32 %6, %8
  ret i32 %9
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_nest(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca <{ ptr, i32, i32, ptr, ptr, ptr }>, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #2
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 0
  store ptr @_NSConcreteStackBlock, ptr %4, align 8
  %5 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 1
  store i32 -1040187392, ptr %5, align 8
  %6 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 2
  store i32 0, ptr %6, align 4
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 3
  store ptr @__t_nest_block_invoke, ptr %7, align 8
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 4
  store ptr @"__block_descriptor_40_e8_32bs_e8_i12\01?0i8l", ptr %8, align 8
  %9 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 5
  %10 = load ptr, ptr %2, align 8
  %11 = call ptr @llvm.objc.retain(ptr %10) #2
  store ptr %11, ptr %9, align 8
  %12 = call ptr @llvm.objc.retainBlock(ptr %3) #2, !clang.arc.copy_on_escape !5
  call void @llvm.objc.storeStrong(ptr %9, ptr null) #2
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #2
  %13 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %12) #2
  ret ptr %13
}

; Function Attrs: noinline optnone uwtable
define internal i32 @__t_nest_block_invoke(ptr noundef %0, i32 noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store ptr %0, ptr %5, align 8
  %6 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.__block_literal_generic, ptr %7, i32 0, i32 3
  %9 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %0, i32 0, i32 5
  %10 = load ptr, ptr %9, align 8
  %11 = getelementptr inbounds nuw %struct.__block_literal_generic, ptr %10, i32 0, i32 3
  %12 = load i32, ptr %4, align 4
  %13 = load ptr, ptr %11, align 8
  %14 = call i32 %13(ptr noundef %10, i32 noundef %12)
  %15 = load ptr, ptr %8, align 8
  %16 = call i32 %15(ptr noundef %7, i32 noundef %14)
  ret i32 %16
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__copy_helper_block_e8_32b(ptr noundef %0, ptr noundef %1) unnamed_addr #3 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %5, i32 0, i32 5
  %8 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %6, i32 0, i32 5
  %9 = load ptr, ptr %7, align 8
  call void @_Block_object_assign(ptr %8, ptr %9, i32 7) #2
  ret void
}

declare void @_Block_object_assign(ptr noundef, ptr noundef, i32 noundef) #4

; Function Attrs: noinline uwtable
define linkonce_odr hidden void @__destroy_helper_block_e8_32s(ptr noundef %0) unnamed_addr #3 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw <{ ptr, i32, i32, ptr, ptr, ptr }>, ptr %3, i32 0, i32 5
  call void @llvm.objc.storeStrong(ptr %4, ptr null) #2
  ret void
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #2

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind }
attributes #3 = { noinline uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{}
