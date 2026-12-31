target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Counter = type { i32 }
%struct.Guard = type { i8 }

$_ZN7CounterD2Ev = comdat any

$_ZN7CounterC2Ev = comdat any

$_ZN5GuardD2Ev = comdat any

$__clang_call_terminate = comdat any

$.objcv2_load_function = comdat any

$.objc_sel_name_.cxx_destruct = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_.cxx_destruct_v16\010:8" = comdat any

$.objc_sel_name_.cxx_construct = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_.cxx_construct_\0116\010:8" = comdat any

$__objc_eh_typename_Holder = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@"__objc_ivar_offset_Holder.counter.{Counter=i}" = dso_local global i32 0
@0 = private unnamed_addr constant [7 x i8] c"Holder\00", align 1
@._OBJC_METACLASS_Holder = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [8 x i8] c"counter\00", align 1
@2 = private unnamed_addr constant [12 x i8] c"{Counter=i}\00", align 1
@3 = private unnamed_addr constant [6 x i8] c"plain\00", align 1
@4 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@__objc_ivar_offset_Holder.plain.i = dso_local global i32 4
@.objc_ivar_list = private global { i32, i64, [2 x { ptr, ptr, ptr, i32, i32 }] } { i32 2, i64 32, [2 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @1, ptr @2, ptr @"__objc_ivar_offset_Holder.counter.{Counter=i}", i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @3, ptr @4, ptr @__objc_ivar_offset_Holder.plain.i, i32 4, i32 20 }] }, align 8
@.objc_sel_name_.cxx_destruct = linkonce_odr hidden constant [14 x i8] c".cxx_destruct\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_.cxx_destruct_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_.cxx_destruct, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@5 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_sel_name_.cxx_construct = linkonce_odr hidden constant [15 x i8] c".cxx_construct\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_.cxx_construct_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_.cxx_construct, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@6 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [2 x { ptr, ptr, ptr }] } { ptr null, i32 2, i64 24, [2 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Holder__.cxx_destruct, ptr @".objc_selector_.cxx_destruct_v16\010:8", ptr @5 }, { ptr, ptr, ptr } { ptr @_i_Holder__.cxx_construct, ptr @".objc_selector_.cxx_construct_\0116\010:8", ptr @6 }] }, align 8
@._OBJC_CLASS_Holder = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Holder, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -8, ptr @.objc_ivar_list, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_REF_CLASS_Holder = global ptr @._OBJC_CLASS_Holder, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Holder = global ptr @._OBJC_CLASS_Holder, section "__objc_classes"
@_ZTVN7gnustep7libobjc22__objc_class_type_infoE = external constant ptr
@__objc_eh_typename_Holder = linkonce_odr constant [7 x i8] c"Holder\00", comdat
@__objc_eh_typeinfo_Holder = linkonce_odr global { ptr, ptr } { ptr getelementptr (ptr, ptr @_ZTVN7gnustep7libobjc22__objc_class_type_infoE, i32 2), ptr @__objc_eh_typename_Holder }, align 8
@__objc_id_type_info = external global ptr
@_ZTIi = external constant ptr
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Holder, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal void @_i_Holder__.cxx_destruct(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Holder.counter.{Counter=i}", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  call void @_ZN7CounterD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %8) #6
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN7CounterD2Ev(ptr noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr #1 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.Counter, ptr %3, i32 0, i32 0
  store i32 0, ptr %4, align 4
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal noundef ptr @_i_Holder__.cxx_construct(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Holder.counter.{Counter=i}", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  call void @_ZN7CounterC2Ev(ptr noundef nonnull align 4 dereferenceable(4) %8)
  %9 = load ptr, ptr %3, align 8
  ret ptr %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN7CounterC2Ev(ptr noundef nonnull align 4 dereferenceable(4) %0) unnamed_addr #1 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.Counter, ptr %3, i32 0, i32 0
  store i32 1, ptr %4, align 4
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local void @_Z7t_mixedP11objc_object(ptr noundef %0) #2 personality ptr @__gnustep_objcxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %struct.Guard, align 1
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %8 = call ptr @__cxa_allocate_exception(i64 4) #6
  store i32 1, ptr %8, align 16
  invoke void @__cxa_throw(ptr %8, ptr @_ZTIi, ptr null) #7
          to label %45 unwind label %9

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
          catch ptr @__objc_eh_typeinfo_Holder
          catch ptr @__objc_id_type_info
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  br label %13

13:                                               ; preds = %9
  %14 = load i32, ptr %5, align 4
  %15 = call i32 @llvm.eh.typeid.for.p0(ptr @__objc_eh_typeinfo_Holder) #6
  %16 = icmp eq i32 %14, %15
  br i1 %16, label %20, label %17

17:                                               ; preds = %13
  %18 = call i32 @llvm.eh.typeid.for.p0(ptr @__objc_id_type_info) #6
  %19 = icmp eq i32 %14, %18
  br i1 %19, label %29, label %39

20:                                               ; preds = %13
  %21 = load ptr, ptr %4, align 8
  %22 = call ptr @__cxa_begin_catch(ptr %21) #6
  store ptr %22, ptr %6, align 8
  %23 = load ptr, ptr %6, align 8
  invoke void @t_use(ptr noundef %23)
          to label %24 unwind label %25

24:                                               ; preds = %20
  call void @__cxa_end_catch() #6
  br label %38

25:                                               ; preds = %20
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  store ptr %27, ptr %4, align 8
  %28 = extractvalue { ptr, i32 } %26, 1
  store i32 %28, ptr %5, align 4
  call void @__cxa_end_catch() #6
  br label %39

29:                                               ; preds = %17
  %30 = load ptr, ptr %4, align 8
  %31 = call ptr @__cxa_begin_catch(ptr %30) #6
  store ptr %31, ptr %7, align 8
  %32 = load ptr, ptr %7, align 8
  invoke void @t_use(ptr noundef %32)
          to label %33 unwind label %34

33:                                               ; preds = %29
  call void @__cxa_end_catch() #6
  br label %38

34:                                               ; preds = %29
  %35 = landingpad { ptr, i32 }
          cleanup
  %36 = extractvalue { ptr, i32 } %35, 0
  store ptr %36, ptr %4, align 8
  %37 = extractvalue { ptr, i32 } %35, 1
  store i32 %37, ptr %5, align 4
  call void @__cxa_end_catch() #6
  br label %39

38:                                               ; preds = %33, %24
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #6
  ret void

39:                                               ; preds = %34, %25, %17
  call void @_ZN5GuardD2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #6
  br label %40

40:                                               ; preds = %39
  %41 = load ptr, ptr %4, align 8
  %42 = load i32, ptr %5, align 4
  %43 = insertvalue { ptr, i32 } poison, ptr %41, 0
  %44 = insertvalue { ptr, i32 } %43, i32 %42, 1
  resume { ptr, i32 } %44

45:                                               ; preds = %1
  unreachable
}

declare ptr @__cxa_begin_catch(ptr)

declare void @__cxa_end_catch()

declare void @_Unwind_Resume_or_Rethrow(ptr)

declare ptr @__cxa_allocate_exception(i64)

declare void @__cxa_throw(ptr, ptr, ptr)

declare i32 @__gnustep_objcxx_personality_v0(...)

; Function Attrs: nounwind memory(none)
declare i32 @llvm.eh.typeid.for.p0(ptr) #3

declare void @t_use(ptr noundef) #4

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN5GuardD2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #1 comdat personality ptr @__gnustep_objcxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  invoke void @t_use(ptr noundef null)
          to label %4 unwind label %5

4:                                                ; preds = %1
  ret void

5:                                                ; preds = %1
  %6 = landingpad { ptr, i32 }
          catch ptr null
  %7 = extractvalue { ptr, i32 } %6, 0
  call void @__clang_call_terminate(ptr %7) #8
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define dso_local void @_Z16t_cxx_catch_objcv() #2 personality ptr @__gnustep_objcxx_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = invoke ptr @t_get()
          to label %5 unwind label %7

5:                                                ; preds = %0
  invoke void @objc_exception_throw(ptr %4) #7
          to label %6 unwind label %7

6:                                                ; preds = %5
  unreachable

7:                                                ; preds = %5, %0
  %8 = landingpad { ptr, i32 }
          catch ptr @__objc_eh_typeinfo_Holder
          catch ptr null
  %9 = extractvalue { ptr, i32 } %8, 0
  store ptr %9, ptr %1, align 8
  %10 = extractvalue { ptr, i32 } %8, 1
  store i32 %10, ptr %2, align 4
  br label %11

11:                                               ; preds = %7
  %12 = load i32, ptr %2, align 4
  %13 = call i32 @llvm.eh.typeid.for.p0(ptr @__objc_eh_typeinfo_Holder) #6
  %14 = icmp eq i32 %12, %13
  br i1 %14, label %15, label %21

15:                                               ; preds = %11
  %16 = load ptr, ptr %1, align 8
  %17 = call ptr @__cxa_begin_catch(ptr %16) #6
  store ptr %17, ptr %3, align 8
  %18 = load ptr, ptr %3, align 8
  invoke void @t_use(ptr noundef %18)
          to label %19 unwind label %24

19:                                               ; preds = %15
  call void @__cxa_end_catch() #6
  br label %20

20:                                               ; preds = %19, %21
  ret void

21:                                               ; preds = %11
  %22 = load ptr, ptr %1, align 8
  %23 = call ptr @__cxa_begin_catch(ptr %22) #6
  call void @__cxa_end_catch()
  br label %20

24:                                               ; preds = %15
  %25 = landingpad { ptr, i32 }
          cleanup
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %1, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %2, align 4
  call void @__cxa_end_catch() #6
  br label %28

28:                                               ; preds = %24
  %29 = load ptr, ptr %1, align 8
  %30 = load i32, ptr %2, align 4
  %31 = insertvalue { ptr, i32 } poison, ptr %29, 0
  %32 = insertvalue { ptr, i32 } %31, i32 %30, 1
  resume { ptr, i32 } %32
}

declare ptr @t_get() #4

declare void @objc_exception_throw(ptr)

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) #5 comdat {
  %2 = call ptr @__cxa_begin_catch(ptr %0) #6
  call void @_ZSt9terminatev() #8
  unreachable
}

declare void @_ZSt9terminatev()

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { mustprogress noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind memory(none) }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { noinline noreturn nounwind uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind }
attributes #7 = { noreturn }
attributes #8 = { noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
