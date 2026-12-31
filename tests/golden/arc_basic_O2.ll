target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_thing = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_thing_\0116\010:8" = comdat any

$.objc_sel_name_copy = comdat any

$".objc_selector_copy_\0116\010:8" = comdat any

$.objc_sel_name_peer = comdat any

$".objc_selector_peer_\0116\010:8" = comdat any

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

@._OBJC_REF_CLASS_Thing = external local_unnamed_addr global ptr
@.objc_sel_name_thing = linkonce_odr hidden constant [6 x i8] c"thing\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_thing_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_thing, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_copy = linkonce_odr hidden constant [5 x i8] c"copy\00", comdat
@".objc_selector_copy_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_copy, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@t_global = dso_local local_unnamed_addr global ptr null, align 8
@.objc_sel_name_peer = linkonce_odr hidden constant [5 x i8] c"peer\00", comdat
@".objc_selector_peer_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_peer, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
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
@llvm.used = appending global [9 x ptr] [ptr @.objc_ctor, ptr @.objc_null_category, ptr @.objc_null_class_alias, ptr @.objc_null_class_ref, ptr @.objc_null_cls_init_ref, ptr @.objc_null_constant_string, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_selector], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: uwtable
define dso_local ptr @t_make() local_unnamed_addr #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = tail call ptr @objc_msgSend(ptr noundef %1, ptr noundef nonnull @".objc_selector_thing_\0116\010:8"), !GNUObjCMessageSend !6, !clang.arc.no_objc_arc_exceptions !7
  ret ptr %2
}

declare ptr @objc_msgSend(ptr, ...) local_unnamed_addr

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutoreleasedReturnValue(ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.objc.clang.arc.noop.use(...) #2

; Function Attrs: nounwind
declare ptr @llvm.objc.autoreleaseReturnValue(ptr returned) #1

; Function Attrs: uwtable
define dso_local ptr @t_copy(ptr noundef %0) local_unnamed_addr #0 {
  %2 = tail call ptr @objc_msgSend(ptr noundef %0, ptr noundef nonnull @".objc_selector_copy_\0116\010:8"), !GNUObjCMessageSend !8, !clang.arc.no_objc_arc_exceptions !7
  %3 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %2) #1
  ret ptr %2
}

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #1

; Function Attrs: uwtable
define dso_local void @t_assign(ptr noundef readnone captures(none) %0, ptr noundef %1) local_unnamed_addr #0 {
  %3 = tail call ptr @llvm.objc.retain(ptr %1) #1
  %4 = load ptr, ptr @t_global, align 8, !tbaa !9
  store ptr %1, ptr @t_global, align 8, !tbaa !9
  %5 = tail call ptr @llvm.objc.retain(ptr %1) #1
  tail call void @llvm.objc.release(ptr %4) #1
  tail call void @t_use(ptr noundef %1), !clang.arc.no_objc_arc_exceptions !7
  tail call void @llvm.objc.release(ptr %1) #1, !clang.imprecise_release !7
  ret void
}

declare void @t_use(ptr noundef) local_unnamed_addr #3

; Function Attrs: uwtable
define dso_local void @t_call() local_unnamed_addr #0 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_Thing, align 8
  %2 = tail call ptr @objc_msgSend(ptr noundef %1, ptr noundef nonnull @".objc_selector_thing_\0116\010:8") [ "clang.arc.attachedcall"(ptr @llvm.objc.retainAutoreleasedReturnValue) ], !GNUObjCMessageSend !6, !clang.arc.no_objc_arc_exceptions !7
  tail call void (...) @llvm.objc.clang.arc.noop.use(ptr %2) #1
  %3 = tail call ptr @objc_msgSend(ptr noundef %2, ptr noundef nonnull @".objc_selector_peer_\0116\010:8") [ "clang.arc.attachedcall"(ptr @llvm.objc.retainAutoreleasedReturnValue) ], !GNUObjCMessageSend !12, !clang.arc.no_objc_arc_exceptions !7
  tail call void (...) @llvm.objc.clang.arc.noop.use(ptr %3) #1
  tail call void @t_use(ptr noundef %3), !clang.arc.no_objc_arc_exceptions !7
  tail call void @llvm.objc.release(ptr %3) #1, !clang.imprecise_release !7
  tail call void @llvm.objc.release(ptr %2) #1, !clang.imprecise_release !7
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @t_return_arg(ptr noundef returned %0) local_unnamed_addr #4 {
  %2 = tail call ptr @llvm.objc.retain(ptr %0) #1
  %3 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %0) #1
  ret ptr %0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @t_bridge(ptr noundef readnone returned captures(ret: address, provenance) %0) local_unnamed_addr #5 {
  ret ptr %0
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @t_retained(ptr noundef returned %0) local_unnamed_addr #4 {
  %2 = tail call ptr @llvm.objc.retain(ptr %0) #1
  ret ptr %0
}

; Function Attrs: nounwind uwtable
define dso_local noundef ptr @t_transfer(ptr noundef returned %0) local_unnamed_addr #4 {
  %2 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %0) #1
  ret ptr %0
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  tail call void @__objc_load(ptr nonnull @.objc_init)
  ret void
}

declare void @__objc_load(ptr) local_unnamed_addr

attributes #0 = { uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}

!0 = !{i32 1, !"clang.arc.retainAutoreleasedReturnValueMarker", !"mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue"}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 7, !"uwtable", i32 2}
!5 = !{i32 7, !"frame-pointer", i32 1}
!6 = !{!"thing", !"Thing", i1 true}
!7 = !{}
!8 = !{!"copy", !"", i1 false}
!9 = !{!10, !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = !{!"peer", !"", i1 false}
