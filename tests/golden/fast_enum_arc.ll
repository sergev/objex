target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.__objcFastEnumerationState = type { i64, ptr, ptr, [5 x i64] }

$.objcv2_load_function = comdat any

$".objc_sel_name_countByEnumeratingWithState:objects:count:" = comdat any

$".objc_selector_countByEnumeratingWithState:objects:count:_" = comdat any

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

@".objc_sel_name_countByEnumeratingWithState:objects:count:" = linkonce_odr hidden constant [43 x i8] c"countByEnumeratingWithState:objects:count:\00", comdat
@".objc_selector_countByEnumeratingWithState:objects:count:_" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_countByEnumeratingWithState:objects:count:", ptr null }, section "__objc_selectors", comdat, align 8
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
define dso_local void @t_each(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca %struct.__objcFastEnumerationState, align 8
  %5 = alloca [16 x ptr], align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 64, i1 false)
  %6 = load ptr, ptr %2, align 8
  %7 = call ptr @llvm.objc.retain(ptr %6) #1
  %8 = call i64 @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %33, label %10

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 2
  %12 = load ptr, ptr %11, align 8
  %13 = load i64, ptr %12, align 8
  br label %14

14:                                               ; preds = %30, %27, %10
  %15 = phi i64 [ 0, %10 ], [ %28, %27 ], [ 0, %30 ]
  %16 = phi i64 [ %8, %10 ], [ %16, %27 ], [ %31, %30 ]
  %17 = load ptr, ptr %11, align 8
  %18 = load i64, ptr %17, align 8
  %19 = icmp eq i64 %18, %13
  br i1 %19, label %21, label %20

20:                                               ; preds = %14
  call void @objc_enumerationMutation(ptr noundef %7)
  br label %21

21:                                               ; preds = %20, %14
  %22 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  %24 = getelementptr inbounds ptr, ptr %23, i64 %15
  %25 = load ptr, ptr %24, align 8
  store ptr %25, ptr %3, align 8
  %26 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %26)
  br label %27

27:                                               ; preds = %21
  %28 = add nuw i64 %15, 1
  %29 = icmp ult i64 %28, %16
  br i1 %29, label %14, label %30

30:                                               ; preds = %27
  %31 = call i64 @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %32 = icmp eq i64 %31, 0
  br i1 %32, label %33, label %14

33:                                               ; preds = %30, %1
  call void @llvm.objc.release(ptr %7) #1, !clang.imprecise_release !6
  br label %34

34:                                               ; preds = %33
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

declare void @objc_enumerationMutation(ptr)

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

declare ptr @objc_msgSend(ptr, ...)

declare void @t_use(ptr noundef) #3

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #1

; Function Attrs: noinline optnone uwtable
define dso_local void @t_each_existing(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca %struct.__objcFastEnumerationState, align 8
  %5 = alloca [16 x ptr], align 8
  %6 = alloca i32, align 4
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  store ptr null, ptr %3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 64, i1 false)
  %7 = load ptr, ptr %2, align 8
  %8 = call ptr @llvm.objc.retain(ptr %7) #1
  %9 = call i64 @objc_msgSend(ptr noundef %8, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %37, label %11

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 2
  %13 = load ptr, ptr %12, align 8
  %14 = load i64, ptr %13, align 8
  br label %15

15:                                               ; preds = %34, %31, %11
  %16 = phi i64 [ 0, %11 ], [ %32, %31 ], [ 0, %34 ]
  %17 = phi i64 [ %9, %11 ], [ %17, %31 ], [ %35, %34 ]
  %18 = load ptr, ptr %12, align 8
  %19 = load i64, ptr %18, align 8
  %20 = icmp eq i64 %19, %14
  br i1 %20, label %22, label %21

21:                                               ; preds = %15
  call void @objc_enumerationMutation(ptr noundef %8)
  br label %22

22:                                               ; preds = %21, %15
  %23 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 1
  %24 = load ptr, ptr %23, align 8
  %25 = getelementptr inbounds ptr, ptr %24, i64 %16
  %26 = load ptr, ptr %25, align 8
  call void @llvm.objc.storeStrong(ptr %3, ptr %26) #1
  %27 = load ptr, ptr %3, align 8
  %28 = icmp ne ptr %27, null
  br i1 %28, label %30, label %29

29:                                               ; preds = %22
  store i32 2, ptr %6, align 4
  br label %38

30:                                               ; preds = %22
  br label %31

31:                                               ; preds = %30
  %32 = add nuw i64 %16, 1
  %33 = icmp ult i64 %32, %17
  br i1 %33, label %15, label %34

34:                                               ; preds = %31
  %35 = call i64 @objc_msgSend(ptr noundef %8, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %37, label %15

37:                                               ; preds = %34, %1
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  store i32 0, ptr %6, align 4
  br label %38

38:                                               ; preds = %37, %29
  call void @llvm.objc.release(ptr %8) #1, !clang.imprecise_release !6
  %39 = load i32, ptr %6, align 4
  switch i32 %39, label %43 [
    i32 0, label %40
    i32 2, label %41
  ]

40:                                               ; preds = %38
  br label %41

41:                                               ; preds = %40, %38
  %42 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %42)
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void

43:                                               ; preds = %38
  unreachable
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"countByEnumeratingWithState:objects:count:", !"", i1 false}
!6 = !{}
