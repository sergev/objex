target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Small = type { i32, i32 }
%struct.Big = type { i64, i64, i64, i64, i64 }

$.objcv2_load_function = comdat any

$.objc_sel_name_v = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_v_v16\010:8" = comdat any

$.objc_sel_name_i = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_i_i16\010:8" = comdat any

$.objc_sel_name_ll = comdat any

$".objc_sel_types_q16\010:8" = comdat any

$".objc_selector_ll_q16\010:8" = comdat any

$.objc_sel_name_f = comdat any

$".objc_sel_types_f16\010:8" = comdat any

$".objc_selector_f_f16\010:8" = comdat any

$.objc_sel_name_d = comdat any

$".objc_sel_types_d16\010:8" = comdat any

$".objc_selector_d_d16\010:8" = comdat any

$.objc_sel_name_ld = comdat any

$".objc_sel_types_D16\010:8" = comdat any

$".objc_selector_ld_D16\010:8" = comdat any

$.objc_sel_name_o = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_o_\0116\010:8" = comdat any

$.objc_sel_name_small = comdat any

$".objc_sel_types_{?=ii}16\010:8" = comdat any

$".objc_selector_small_{?=ii}16\010:8" = comdat any

$.objc_sel_name_big = comdat any

$".objc_sel_types_{?=qqqqq}16\010:8" = comdat any

$".objc_selector_big_{?=qqqqq}16\010:8" = comdat any

$".objc_sel_name_add:to:" = comdat any

$".objc_sel_types_i24\010:8i16i20" = comdat any

$".objc_selector_add:to:_i24\010:8i16i20" = comdat any

$".objc_sel_name_mix:short:float:ptr:" = comdat any

$".objc_sel_types_d36\010:8c16s20f24^v28" = comdat any

$".objc_selector_mix:short:float:ptr:_d36\010:8c16s20f24^v28" = comdat any

$".objc_sel_name_log:" = comdat any

$".objc_sel_types_v24\010:8\0116" = comdat any

$".objc_selector_log:_v24\010:8\0116" = comdat any

$.objc_sel_name_make = comdat any

$".objc_selector_make_\0116\010:8" = comdat any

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

@.objc_sel_name_v = linkonce_odr hidden constant [2 x i8] c"v\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_v_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_v, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_i = linkonce_odr hidden constant [2 x i8] c"i\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_i_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_i, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_ll = linkonce_odr hidden constant [3 x i8] c"ll\00", comdat
@".objc_sel_types_q16\010:8" = linkonce_odr hidden constant [8 x i8] c"q16@0:8\00", comdat
@".objc_selector_ll_q16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_ll, ptr @".objc_sel_types_q16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_f = linkonce_odr hidden constant [2 x i8] c"f\00", comdat
@".objc_sel_types_f16\010:8" = linkonce_odr hidden constant [8 x i8] c"f16@0:8\00", comdat
@".objc_selector_f_f16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_f, ptr @".objc_sel_types_f16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_d = linkonce_odr hidden constant [2 x i8] c"d\00", comdat
@".objc_sel_types_d16\010:8" = linkonce_odr hidden constant [8 x i8] c"d16@0:8\00", comdat
@".objc_selector_d_d16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_d, ptr @".objc_sel_types_d16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_ld = linkonce_odr hidden constant [3 x i8] c"ld\00", comdat
@".objc_sel_types_D16\010:8" = linkonce_odr hidden constant [8 x i8] c"D16@0:8\00", comdat
@".objc_selector_ld_D16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_ld, ptr @".objc_sel_types_D16\010:8" }, section "__objc_selectors", comdat, align 8
@t_ld = dso_local global x86_fp80 0xK00000000000000000000, align 16
@.objc_sel_name_o = linkonce_odr hidden constant [2 x i8] c"o\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_o_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_o, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_small = linkonce_odr hidden constant [6 x i8] c"small\00", comdat
@".objc_sel_types_{?=ii}16\010:8" = linkonce_odr hidden constant [13 x i8] c"{?=ii}16@0:8\00", comdat
@".objc_selector_small_{?=ii}16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_small, ptr @".objc_sel_types_{?=ii}16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_big = linkonce_odr hidden constant [4 x i8] c"big\00", comdat
@".objc_sel_types_{?=qqqqq}16\010:8" = linkonce_odr hidden constant [16 x i8] c"{?=qqqqq}16@0:8\00", comdat
@".objc_selector_big_{?=qqqqq}16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_big, ptr @".objc_sel_types_{?=qqqqq}16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_add:to:" = linkonce_odr hidden constant [8 x i8] c"add:to:\00", comdat
@".objc_sel_types_i24\010:8i16i20" = linkonce_odr hidden constant [14 x i8] c"i24@0:8i16i20\00", comdat
@".objc_selector_add:to:_i24\010:8i16i20" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_add:to:", ptr @".objc_sel_types_i24\010:8i16i20" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_mix:short:float:ptr:" = linkonce_odr hidden constant [21 x i8] c"mix:short:float:ptr:\00", comdat
@".objc_sel_types_d36\010:8c16s20f24^v28" = linkonce_odr hidden constant [21 x i8] c"d36@0:8c16s20f24^v28\00", comdat
@".objc_selector_mix:short:float:ptr:_d36\010:8c16s20f24^v28" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_mix:short:float:ptr:", ptr @".objc_sel_types_d36\010:8c16s20f24^v28" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_log:" = linkonce_odr hidden constant [5 x i8] c"log:\00", comdat
@".objc_sel_types_v24\010:8\0116" = linkonce_odr hidden constant [11 x i8] c"v24@0:8@16\00", comdat
@".objc_selector_log:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_log:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Foo = external global ptr
@.objc_sel_name_make = linkonce_odr hidden constant [5 x i8] c"make\00", comdat
@".objc_selector_make_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_make, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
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
define dso_local void @t_send(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca %struct.Small, align 4
  %4 = alloca %struct.Big, align 8
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  call void @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_v_v16\010:8"), !GNUObjCMessageSend !5
  %6 = load ptr, ptr %2, align 8
  %7 = call i32 @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_i_i16\010:8"), !GNUObjCMessageSend !6
  %8 = sext i32 %7 to i64
  call void @t_use_int(i64 noundef %8)
  %9 = load ptr, ptr %2, align 8
  %10 = call i64 @objc_msgSend(ptr noundef %9, ptr noundef @".objc_selector_ll_q16\010:8"), !GNUObjCMessageSend !7
  call void @t_use_int(i64 noundef %10)
  %11 = load ptr, ptr %2, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %1
  %14 = call float @objc_msgSend(ptr noundef %11, ptr noundef @".objc_selector_f_f16\010:8"), !GNUObjCMessageSend !8
  br label %15

15:                                               ; preds = %13, %1
  %16 = phi float [ %14, %13 ], [ 0.000000e+00, %1 ]
  %17 = fptosi float %16 to i64
  call void @t_use_int(i64 noundef %17)
  %18 = load ptr, ptr %2, align 8
  %19 = icmp eq ptr %18, null
  br i1 %19, label %22, label %20

20:                                               ; preds = %15
  %21 = call double @objc_msgSend(ptr noundef %18, ptr noundef @".objc_selector_d_d16\010:8"), !GNUObjCMessageSend !9
  br label %22

22:                                               ; preds = %20, %15
  %23 = phi double [ %21, %20 ], [ 0.000000e+00, %15 ]
  %24 = fptosi double %23 to i64
  call void @t_use_int(i64 noundef %24)
  %25 = load ptr, ptr %2, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %29, label %27

27:                                               ; preds = %22
  %28 = call x86_fp80 @objc_msgSend_fpret(ptr noundef %25, ptr noundef @".objc_selector_ld_D16\010:8"), !GNUObjCMessageSend !10
  br label %29

29:                                               ; preds = %27, %22
  %30 = phi x86_fp80 [ %28, %27 ], [ 0xK00000000000000000000, %22 ]
  store x86_fp80 %30, ptr @t_ld, align 16
  %31 = load ptr, ptr %2, align 8
  %32 = call ptr @objc_msgSend(ptr noundef %31, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !11
  call void @t_use(ptr noundef %32)
  %33 = load ptr, ptr %2, align 8
  %34 = icmp eq ptr %33, null
  br i1 %34, label %37, label %35

35:                                               ; preds = %29
  %36 = call i64 @objc_msgSend(ptr noundef %33, ptr noundef @".objc_selector_small_{?=ii}16\010:8"), !GNUObjCMessageSend !12
  store i64 %36, ptr %3, align 4
  br label %38

37:                                               ; preds = %29
  call void @llvm.memset.p0.i64(ptr align 4 %3, i8 0, i64 8, i1 false)
  br label %38

38:                                               ; preds = %37, %35
  %39 = getelementptr inbounds nuw %struct.Small, ptr %3, i32 0, i32 0
  %40 = load i32, ptr %39, align 4
  %41 = sext i32 %40 to i64
  call void @t_use_int(i64 noundef %41)
  %42 = load ptr, ptr %2, align 8
  %43 = icmp eq ptr %42, null
  br i1 %43, label %45, label %44

44:                                               ; preds = %38
  call void @objc_msgSend_stret(ptr dead_on_unwind writable sret(%struct.Big) align 8 %4, ptr noundef %42, ptr noundef @".objc_selector_big_{?=qqqqq}16\010:8"), !GNUObjCMessageSend !13
  br label %46

45:                                               ; preds = %38
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 40, i1 false)
  br label %46

46:                                               ; preds = %45, %44
  %47 = getelementptr inbounds nuw %struct.Big, ptr %4, i32 0, i32 4
  %48 = load i64, ptr %47, align 8
  call void @t_use_int(i64 noundef %48)
  %49 = load ptr, ptr %2, align 8
  %50 = call i32 @objc_msgSend(ptr noundef %49, ptr noundef @".objc_selector_add:to:_i24\010:8i16i20", i32 noundef 1, i32 noundef 2), !GNUObjCMessageSend !14
  %51 = sext i32 %50 to i64
  call void @t_use_int(i64 noundef %51)
  %52 = load ptr, ptr %2, align 8
  %53 = icmp eq ptr %52, null
  br i1 %53, label %56, label %54

54:                                               ; preds = %46
  %55 = call double @objc_msgSend(ptr noundef %52, ptr noundef @".objc_selector_mix:short:float:ptr:_d36\010:8c16s20f24^v28", i8 noundef signext 99, i16 noundef signext 2, float noundef 3.000000e+00, ptr noundef null), !GNUObjCMessageSend !15
  br label %56

56:                                               ; preds = %54, %46
  %57 = phi double [ %55, %54 ], [ 0.000000e+00, %46 ]
  %58 = fptosi double %57 to i64
  call void @t_use_int(i64 noundef %58)
  %59 = load ptr, ptr %2, align 8
  %60 = load ptr, ptr %2, align 8
  %61 = load ptr, ptr %2, align 8
  call void (ptr, ptr, ptr, ...) @objc_msgSend(ptr noundef %59, ptr noundef @".objc_selector_log:_v24\010:8\0116", ptr noundef %60, i32 noundef 1, double noundef 2.000000e+00, ptr noundef %61), !GNUObjCMessageSend !16
  %62 = load ptr, ptr @._OBJC_REF_CLASS_Foo, align 8
  %63 = call ptr @objc_msgSend(ptr noundef %62, ptr noundef @".objc_selector_make_\0116\010:8"), !GNUObjCMessageSend !17
  call void @t_use(ptr noundef %63)
  %64 = call ptr @objc_msgSend(ptr noundef null, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !11
  call void @t_use(ptr noundef %64)
  ret void
}

declare ptr @objc_msgSend(ptr, ...)

declare void @t_use_int(i64 noundef) #1

declare ptr @objc_msgSend_fpret(ptr, ...)

declare void @t_use(ptr noundef) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

declare ptr @objc_msgSend_stret(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_send_id(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !11
  call void @t_use(ptr noundef %4)
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"v", !"", i1 false}
!6 = !{!"i", !"", i1 false}
!7 = !{!"ll", !"", i1 false}
!8 = !{!"f", !"", i1 false}
!9 = !{!"d", !"", i1 false}
!10 = !{!"ld", !"", i1 false}
!11 = !{!"o", !"", i1 false}
!12 = !{!"small", !"", i1 false}
!13 = !{!"big", !"", i1 false}
!14 = !{!"add:to:", !"", i1 false}
!15 = !{!"mix:short:float:ptr:", !"", i1 false}
!16 = !{!"log:", !"", i1 false}
!17 = !{!"make", !"Foo", i1 true}
