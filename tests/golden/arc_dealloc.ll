target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_dealloc = comdat any

$.objc_selector_dealloc_ = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_dealloc_v16\010:8" = comdat any

$.objc_sel_name_prop = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_prop_\0116\010:8" = comdat any

$".objc_sel_name_setProp:" = comdat any

$".objc_sel_types_v24\010:8\0116" = comdat any

$".objc_selector_setProp:_v24\010:8\0116" = comdat any

$.objc_sel_name_.cxx_destruct = comdat any

$".objc_selector_.cxx_destruct_v16\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@"__objc_ivar_offset_Owner.strongIvar.\01" = dso_local global i32 0
@.objc_sel_name_dealloc = linkonce_odr hidden constant [8 x i8] c"dealloc\00", comdat
@.objc_selector_dealloc_ = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dealloc, ptr null }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_Object = external global ptr
@"__objc_ivar_offset_Owner._prop.\01" = hidden global i32 32
@"__objc_ivar_offset_Owner.weakIvar.\01" = dso_local global i32 8
@0 = private unnamed_addr constant [6 x i8] c"Owner\00", align 1
@._OBJC_METACLASS_Owner = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [11 x i8] c"strongIvar\00", align 1
@2 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@3 = private unnamed_addr constant [9 x i8] c"weakIvar\00", align 1
@4 = private unnamed_addr constant [11 x i8] c"unsafeIvar\00", align 1
@"__objc_ivar_offset_Owner.unsafeIvar.\01" = dso_local global i32 16
@5 = private unnamed_addr constant [6 x i8] c"plain\00", align 1
@6 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@__objc_ivar_offset_Owner.plain.i = dso_local global i32 24
@7 = private unnamed_addr constant [6 x i8] c"_prop\00", align 1
@.objc_ivar_list = private global { i32, i64, [5 x { ptr, ptr, ptr, i32, i32 }] } { i32 5, i64 32, [5 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @1, ptr @2, ptr @"__objc_ivar_offset_Owner.strongIvar.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @3, ptr @2, ptr @"__objc_ivar_offset_Owner.weakIvar.\01", i32 8, i32 30 }, { ptr, ptr, ptr, i32, i32 } { ptr @4, ptr @2, ptr @"__objc_ivar_offset_Owner.unsafeIvar.\01", i32 8, i32 31 }, { ptr, ptr, ptr, i32, i32 } { ptr @5, ptr @6, ptr @__objc_ivar_offset_Owner.plain.i, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @7, ptr @2, ptr @"__objc_ivar_offset_Owner._prop.\01", i32 8, i32 29 }] }, align 8
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_dealloc_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dealloc, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@8 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_sel_name_prop = linkonce_odr hidden constant [5 x i8] c"prop\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_prop_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_prop, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@9 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@".objc_sel_name_setProp:" = linkonce_odr hidden constant [9 x i8] c"setProp:\00", comdat
@".objc_sel_types_v24\010:8\0116" = linkonce_odr hidden constant [11 x i8] c"v24@0:8@16\00", comdat
@".objc_selector_setProp:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setProp:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@10 = private unnamed_addr constant [11 x i8] c"v24@0:8@16\00", align 1
@.objc_sel_name_.cxx_destruct = linkonce_odr hidden constant [14 x i8] c".cxx_destruct\00", comdat
@".objc_selector_.cxx_destruct_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_.cxx_destruct, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_method_list = internal global { ptr, i32, i64, [4 x { ptr, ptr, ptr }] } { ptr null, i32 4, i64 24, [4 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Owner__dealloc, ptr @".objc_selector_dealloc_v16\010:8", ptr @8 }, { ptr, ptr, ptr } { ptr @_i_Owner__prop, ptr @".objc_selector_prop_\0116\010:8", ptr @9 }, { ptr, ptr, ptr } { ptr @_i_Owner__setProp_, ptr @".objc_selector_setProp:_v24\010:8\0116", ptr @10 }, { ptr, ptr, ptr } { ptr @_i_Owner__.cxx_destruct, ptr @".objc_selector_.cxx_destruct_v16\010:8", ptr @8 }] }, align 8
@11 = private unnamed_addr constant [5 x i8] c"prop\00", align 1
@12 = private unnamed_addr constant [12 x i8] c"T@,&,V_prop\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @11, ptr @12, ptr @2, ptr @".objc_selector_prop_\0116\010:8", ptr @".objc_selector_setProp:_v24\010:8\0116" }] }, align 8
@._OBJC_CLASS_Owner = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Owner, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -40, ptr @.objc_ivar_list, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr @.objc_property_list }, align 8
@._OBJC_REF_CLASS_Owner = global ptr @._OBJC_CLASS_Owner, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Owner = global ptr @._OBJC_CLASS_Owner, section "__objc_classes"
@13 = private unnamed_addr constant [6 x i8] c"Plain\00", align 1
@._OBJC_METACLASS_Plain = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @13, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@14 = private unnamed_addr constant [2 x i8] c"x\00", align 1
@__objc_ivar_offset_Plain.x.i = dso_local global i32 0
@.objc_ivar_list.1 = private global { i32, i64, [1 x { ptr, ptr, ptr, i32, i32 }] } { i32 1, i64 32, [1 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @14, ptr @6, ptr @__objc_ivar_offset_Plain.x.i, i32 4, i32 20 }] }, align 8
@._OBJC_CLASS_Plain = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Plain, ptr @._OBJC_CLASS_Object, ptr @13, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Plain = global ptr @._OBJC_CLASS_Plain, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Plain = global ptr @._OBJC_CLASS_Plain, section "__objc_classes"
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
@llvm.used = appending global [9 x ptr] [ptr @._OBJC_INIT_CLASS_Owner, ptr @._OBJC_INIT_CLASS_Plain, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal void @_i_Owner__dealloc(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca { ptr, ptr }, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Owner.strongIvar.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  %10 = load ptr, ptr %9, align 8
  call void @t_use(ptr noundef %10)
  %11 = load ptr, ptr %3, align 8
  %12 = load ptr, ptr @._OBJC_REF_CLASS_Object, align 8
  %13 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 0
  store ptr %11, ptr %13, align 8
  %14 = getelementptr inbounds nuw { ptr, ptr }, ptr %5, i32 0, i32 1
  store ptr %12, ptr %14, align 8
  %15 = call ptr @objc_msg_lookup_super(ptr %5, ptr @.objc_selector_dealloc_) #2
  call void %15(ptr noundef %11, ptr noundef @.objc_selector_dealloc_), !GNUObjCMessageSend !5
  ret void
}

declare void @t_use(ptr noundef) #1

declare ptr @objc_msg_lookup_super(ptr, ptr)

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Owner__prop(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Owner._prop.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = tail call ptr @objc_getProperty(ptr noundef %6, ptr noundef %5, i64 noundef %8, i1 noundef true)
  ret ptr %9
}

declare ptr @objc_getProperty(ptr, ptr, i64, i1)

; Function Attrs: noinline optnone uwtable
define internal void @_i_Owner__setProp_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Owner._prop.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = load ptr, ptr %6, align 8
  call void @objc_setProperty_atomic(ptr noundef %8, ptr noundef %7, ptr noundef %11, i64 noundef %10)
  ret void
}

declare void @objc_setProperty_atomic(ptr, ptr, ptr, i64)

; Function Attrs: noinline optnone uwtable
define internal void @_i_Owner__.cxx_destruct(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Owner._prop.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  call void @llvm.objc.storeStrong(ptr %8, ptr null) #2
  %9 = load i32, ptr @"__objc_ivar_offset_Owner.weakIvar.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %5, i64 %10
  call void @llvm.objc.destroyWeak(ptr %11) #2
  %12 = load i32, ptr @"__objc_ivar_offset_Owner.strongIvar.\01", align 4
  %13 = zext i32 %12 to i64
  %14 = getelementptr inbounds i8, ptr %5, i64 %13
  call void @llvm.objc.storeStrong(ptr %14, ptr null) #2
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #2

; Function Attrs: nounwind
declare void @llvm.objc.destroyWeak(ptr) #2

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"dealloc", !"Object", i1 false}
