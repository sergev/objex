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
  store ptr %0, ptr %2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 64, i1 false)
  %6 = load ptr, ptr %2, align 8
  %7 = call i64 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %32, label %9

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  %12 = load i64, ptr %11, align 8
  br label %13

13:                                               ; preds = %29, %26, %9
  %14 = phi i64 [ 0, %9 ], [ %27, %26 ], [ 0, %29 ]
  %15 = phi i64 [ %7, %9 ], [ %15, %26 ], [ %30, %29 ]
  %16 = load ptr, ptr %10, align 8
  %17 = load i64, ptr %16, align 8
  %18 = icmp eq i64 %17, %12
  br i1 %18, label %20, label %19

19:                                               ; preds = %13
  call void @objc_enumerationMutation(ptr noundef %6)
  br label %20

20:                                               ; preds = %19, %13
  %21 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  %23 = getelementptr inbounds ptr, ptr %22, i64 %14
  %24 = load ptr, ptr %23, align 8
  store ptr %24, ptr %3, align 8
  %25 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %25)
  br label %26

26:                                               ; preds = %20
  %27 = add nuw i64 %14, 1
  %28 = icmp ult i64 %27, %15
  br i1 %28, label %13, label %29

29:                                               ; preds = %26
  %30 = call i64 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %31 = icmp eq i64 %30, 0
  br i1 %31, label %32, label %13

32:                                               ; preds = %29, %1
  br label %33

33:                                               ; preds = %32
  ret void
}

declare void @objc_enumerationMutation(ptr)

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

declare ptr @objc_msgSend(ptr, ...)

declare void @t_use(ptr noundef) #2

; Function Attrs: noinline optnone uwtable
define dso_local void @t_each_existing(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca %struct.__objcFastEnumerationState, align 8
  %5 = alloca [16 x ptr], align 8
  store ptr %0, ptr %2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 64, i1 false)
  %6 = load ptr, ptr %2, align 8
  %7 = call i64 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %35, label %9

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 2
  %11 = load ptr, ptr %10, align 8
  %12 = load i64, ptr %11, align 8
  br label %13

13:                                               ; preds = %32, %29, %9
  %14 = phi i64 [ 0, %9 ], [ %30, %29 ], [ 0, %32 ]
  %15 = phi i64 [ %7, %9 ], [ %15, %29 ], [ %33, %32 ]
  %16 = load ptr, ptr %10, align 8
  %17 = load i64, ptr %16, align 8
  %18 = icmp eq i64 %17, %12
  br i1 %18, label %20, label %19

19:                                               ; preds = %13
  call void @objc_enumerationMutation(ptr noundef %6)
  br label %20

20:                                               ; preds = %19, %13
  %21 = getelementptr inbounds nuw %struct.__objcFastEnumerationState, ptr %4, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  %23 = getelementptr inbounds ptr, ptr %22, i64 %14
  %24 = load ptr, ptr %23, align 8
  store ptr %24, ptr %3, align 8
  %25 = load ptr, ptr %3, align 8
  %26 = icmp ne ptr %25, null
  br i1 %26, label %28, label %27

27:                                               ; preds = %20
  br label %36

28:                                               ; preds = %20
  br label %29

29:                                               ; preds = %28
  %30 = add nuw i64 %14, 1
  %31 = icmp ult i64 %30, %15
  br i1 %31, label %13, label %32

32:                                               ; preds = %29
  %33 = call i64 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_countByEnumeratingWithState:objects:count:_", ptr noundef %4, ptr noundef %5, i64 noundef 16), !GNUObjCMessageSend !5
  %34 = icmp eq i64 %33, 0
  br i1 %34, label %35, label %13

35:                                               ; preds = %32, %1
  store ptr null, ptr %3, align 8
  br label %36

36:                                               ; preds = %35, %27
  %37 = load ptr, ptr %3, align 8
  call void @t_use(ptr noundef %37)
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"countByEnumeratingWithState:objects:count:", !"", i1 false}
