target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_touch = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_touch_v16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@__objc_ivar_offset_Shape.pub.i = dso_local global i32 0
@__objc_ivar_offset_Shape.c.C = dso_local global i32 16
@"__objc_ivar_offset_Shape.origin.{?=dd}" = dso_local global i32 24
@__objc_ivar_offset_Shape.flag.I = hidden global i32 40
@__objc_ivar_offset_Shape.kind.I = hidden global i32 40
@__objc_ivar_offset_Shape.weight.d = hidden global i32 48
@__objc_ivar_offset_Shape.hidden.q = hidden global i32 56
@__objc_ivar_offset_Shape.impl.s = hidden global i32 64
@0 = private unnamed_addr constant [6 x i8] c"Shape\00", align 1
@._OBJC_METACLASS_Shape = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [4 x i8] c"pub\00", align 1
@2 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@3 = private unnamed_addr constant [4 x i8] c"obj\00", align 1
@4 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@"__objc_ivar_offset_Shape.obj.\01" = dso_local global i32 8
@5 = private unnamed_addr constant [2 x i8] c"c\00", align 1
@6 = private unnamed_addr constant [2 x i8] c"C\00", align 1
@7 = private unnamed_addr constant [7 x i8] c"origin\00", align 1
@8 = private unnamed_addr constant [7 x i8] c"{?=dd}\00", align 1
@9 = private unnamed_addr constant [5 x i8] c"flag\00", align 1
@10 = private unnamed_addr constant [2 x i8] c"I\00", align 1
@11 = private unnamed_addr constant [5 x i8] c"kind\00", align 1
@12 = private unnamed_addr constant [7 x i8] c"weight\00", align 1
@13 = private unnamed_addr constant [2 x i8] c"d\00", align 1
@14 = private unnamed_addr constant [7 x i8] c"hidden\00", align 1
@15 = private unnamed_addr constant [2 x i8] c"q\00", align 1
@16 = private unnamed_addr constant [5 x i8] c"impl\00", align 1
@17 = private unnamed_addr constant [2 x i8] c"s\00", align 1
@.objc_ivar_list = private global { i32, i64, [9 x { ptr, ptr, ptr, i32, i32 }] } { i32 9, i64 32, [9 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @1, ptr @2, ptr @__objc_ivar_offset_Shape.pub.i, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @3, ptr @4, ptr @"__objc_ivar_offset_Shape.obj.\01", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @5, ptr @6, ptr @__objc_ivar_offset_Shape.c.C, i32 1, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @7, ptr @8, ptr @"__objc_ivar_offset_Shape.origin.{?=dd}", i32 16, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @9, ptr @10, ptr @__objc_ivar_offset_Shape.flag.I, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @11, ptr @10, ptr @__objc_ivar_offset_Shape.kind.I, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @12, ptr @13, ptr @__objc_ivar_offset_Shape.weight.d, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @14, ptr @15, ptr @__objc_ivar_offset_Shape.hidden.q, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @16, ptr @17, ptr @__objc_ivar_offset_Shape.impl.s, i32 2, i32 12 }] }, align 8
@.objc_sel_name_touch = linkonce_odr hidden constant [6 x i8] c"touch\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_touch_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_touch, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@18 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [1 x { ptr, ptr, ptr }] } { ptr null, i32 1, i64 24, [1 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Shape__touch, ptr @".objc_selector_touch_v16\010:8", ptr @18 }] }, align 8
@._OBJC_CLASS_Shape = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Shape, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -72, ptr @.objc_ivar_list, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Shape = local_unnamed_addr global ptr @._OBJC_CLASS_Shape, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Shape = global ptr @._OBJC_CLASS_Shape, section "__objc_classes"
@19 = private unnamed_addr constant [7 x i8] c"Square\00", align 1
@._OBJC_METACLASS_Square = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @19, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@20 = private unnamed_addr constant [5 x i8] c"side\00", align 1
@__objc_ivar_offset_Square.side.i = dso_local global i32 -4
@.objc_ivar_list.1 = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @20, ptr @2, ptr @__objc_ivar_offset_Square.side.i, i32 4, i32 20 }] }, align 8
@._OBJC_CLASS_Square = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Square, ptr @._OBJC_CLASS_Shape, ptr @19, i64 0, i64 0, i64 0, ptr @.objc_ivar_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Square = local_unnamed_addr global ptr @._OBJC_CLASS_Square, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Square = global ptr @._OBJC_CLASS_Square, section "__objc_classes"
@__objc_ivar_offset_Remote.remote.i = external local_unnamed_addr global i32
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
@llvm.used = appending global [9 x ptr] [ptr @._OBJC_INIT_CLASS_Shape, ptr @._OBJC_INIT_CLASS_Square, ptr @.objc_ctor, ptr @.objc_null_category, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_selector], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none) uwtable
define internal void @_i_Shape__touch(ptr noundef captures(none) %0, ptr readnone captures(none) %1) #0 {
  %3 = load i32, ptr @__objc_ivar_offset_Shape.pub.i, align 4
  %4 = zext i32 %3 to i64
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 %4
  store i32 1, ptr %5, align 4, !tbaa !5
  %6 = load i32, ptr @__objc_ivar_offset_Shape.c.C, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  store i8 99, ptr %8, align 1, !tbaa !9
  %9 = load i32, ptr @"__objc_ivar_offset_Shape.origin.{?=dd}", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 %10
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store double 2.000000e+00, ptr %12, align 8, !tbaa !10
  %13 = load i32, ptr @__objc_ivar_offset_Shape.flag.I, align 4
  %14 = zext i32 %13 to i64
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 %14
  %16 = load i8, ptr %15, align 1
  %17 = or i8 %16, 1
  store i8 %17, ptr %15, align 1
  %18 = load i32, ptr @__objc_ivar_offset_Shape.kind.I, align 4
  %19 = zext i32 %18 to i64
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 %19
  %21 = load i8, ptr %20, align 1
  %22 = and i8 %21, -15
  %23 = or disjoint i8 %22, 10
  store i8 %23, ptr %20, align 1
  %24 = load i32, ptr @__objc_ivar_offset_Shape.weight.d, align 4
  %25 = zext i32 %24 to i64
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 %25
  store double 3.000000e+00, ptr %26, align 8, !tbaa !13
  %27 = load i32, ptr @__objc_ivar_offset_Shape.hidden.q, align 4
  %28 = zext i32 %27 to i64
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 %28
  store i64 4, ptr %29, align 8, !tbaa !14
  %30 = load i32, ptr @__objc_ivar_offset_Shape.impl.s, align 4
  %31 = zext i32 %30 to i64
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 %31
  store i16 5, ptr %32, align 2, !tbaa !16
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @t_read(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = load i32, ptr @__objc_ivar_offset_Shape.pub.i, align 4
  %3 = zext i32 %2 to i64
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %5 = load i32, ptr %4, align 4, !tbaa !5
  ret i32 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @t_side(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = load i32, ptr @__objc_ivar_offset_Square.side.i, align 4
  %3 = zext i32 %2 to i64
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %5 = load i32, ptr %4, align 4, !tbaa !5
  %6 = load i32, ptr @__objc_ivar_offset_Shape.pub.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 %7
  %9 = load i32, ptr %8, align 4, !tbaa !5
  %10 = add nsw i32 %9, %5
  ret i32 %10
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local i32 @t_remote(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = load i32, ptr @__objc_ivar_offset_Remote.remote.i, align 4
  %3 = zext i32 %2 to i64
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 %3
  %5 = load i32, ptr %4, align 4, !tbaa !5
  ret i32 %5
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  tail call void @__objc_load(ptr nonnull @.objc_init)
  ret void
}

declare void @__objc_load(ptr) local_unnamed_addr

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none) uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{!7, !7, i64 0}
!10 = !{!11, !12, i64 8}
!11 = !{!"", !12, i64 0, !12, i64 8}
!12 = !{!"double", !7, i64 0}
!13 = !{!12, !12, i64 0}
!14 = !{!15, !15, i64 0}
!15 = !{!"long", !7, i64 0}
!16 = !{!17, !17, i64 0}
!17 = !{!"short", !7, i64 0}
