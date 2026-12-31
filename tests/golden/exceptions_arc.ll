target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

$.objcv2_load_function = comdat any

$.objc_sel_name_raise = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_raise_v16\010:8" = comdat any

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

@0 = private unnamed_addr constant [6 x i8] c"Other\00", align 1
@1 = private unnamed_addr constant [6 x i8] c"Error\00", align 1
@2 = private unnamed_addr constant [4 x i8] c"@id\00", align 1
@.objc_sel_name_raise = linkonce_odr hidden constant [6 x i8] c"raise\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_raise_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_raise, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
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
define dso_local void @t_throw(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %5 = load ptr, ptr %2, align 8
  %6 = call ptr @llvm.objc.retainAutorelease(ptr %5) #1
  invoke void @objc_exception_throw(ptr %6) #4
          to label %7 unwind label %8

7:                                                ; preds = %1
  unreachable

8:                                                ; preds = %1
  %9 = landingpad { ptr, i32 }
          cleanup
  %10 = extractvalue { ptr, i32 } %9, 0
  store ptr %10, ptr %3, align 8
  %11 = extractvalue { ptr, i32 } %9, 1
  store i32 %11, ptr %4, align 4
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  br label %12

12:                                               ; preds = %8
  %13 = load ptr, ptr %3, align 8
  %14 = load i32, ptr %4, align 4
  %15 = insertvalue { ptr, i32 } poison, ptr %13, 0
  %16 = insertvalue { ptr, i32 } %15, i32 %14, 1
  resume { ptr, i32 } %16
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutorelease(ptr returned) #1

declare void @objc_exception_throw(ptr)

declare i32 @__gnustep_objc_personality_v0(...)

; Function Attrs: noinline optnone uwtable
define dso_local void @t_try() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i1, align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store i1 false, ptr %2, align 1
  %9 = invoke ptr @t_get()
          to label %10 unwind label %24

10:                                               ; preds = %0
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %11 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %9) #1
  invoke void @t_use(ptr noundef %11)
          to label %12 unwind label %28

12:                                               ; preds = %10
  call void @llvm.objc.release(ptr %11) #1, !clang.imprecise_release !5
  store i32 0, ptr %6, align 4
  br label %13

13:                                               ; preds = %12, %72, %67, %57, %47
  %14 = load i32, ptr %6, align 4
  invoke void @t_use(ptr noundef null)
          to label %15 unwind label %75

15:                                               ; preds = %13
  %16 = load i1, ptr %2, align 1
  br i1 %16, label %17, label %20

17:                                               ; preds = %15
  %18 = load ptr, ptr %1, align 8
  invoke void @objc_exception_rethrow(ptr %18)
          to label %19 unwind label %75

19:                                               ; preds = %17
  unreachable

20:                                               ; preds = %15
  store i32 %14, ptr %6, align 4
  %21 = load i32, ptr %6, align 4
  switch i32 %21, label %90 [
    i32 0, label %22
    i32 2, label %23
    i32 3, label %90
  ]

22:                                               ; preds = %20
  br label %23

23:                                               ; preds = %22, %20
  ret void

24:                                               ; preds = %0
  %25 = landingpad { ptr, i32 }
          catch ptr @0
          catch ptr @1
          catch ptr @2
          catch ptr null
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %3, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %4, align 4
  br label %32

28:                                               ; preds = %10
  %29 = landingpad { ptr, i32 }
          catch ptr @0
          catch ptr @1
          catch ptr @2
          catch ptr null
  %30 = extractvalue { ptr, i32 } %29, 0
  store ptr %30, ptr %3, align 8
  %31 = extractvalue { ptr, i32 } %29, 1
  store i32 %31, ptr %4, align 4
  call void @llvm.objc.release(ptr %11) #1, !clang.imprecise_release !5
  br label %32

32:                                               ; preds = %28, %24
  %33 = load i32, ptr %4, align 4
  %34 = call i32 @llvm.eh.typeid.for.p0(ptr @0) #1
  %35 = icmp eq i32 %33, %34
  br i1 %35, label %42, label %36

36:                                               ; preds = %32
  %37 = call i32 @llvm.eh.typeid.for.p0(ptr @1) #1
  %38 = icmp eq i32 %33, %37
  br i1 %38, label %52, label %39

39:                                               ; preds = %36
  %40 = call i32 @llvm.eh.typeid.for.p0(ptr @2) #1
  %41 = icmp eq i32 %33, %40
  br i1 %41, label %62, label %72

42:                                               ; preds = %32
  %43 = load ptr, ptr %3, align 8
  %44 = call ptr @objc_begin_catch(ptr %43) #1
  %45 = call ptr @llvm.objc.retain(ptr %44) #1
  store ptr %45, ptr %5, align 8
  %46 = load ptr, ptr %5, align 8
  invoke void @t_use(ptr noundef %46)
          to label %47 unwind label %48

47:                                               ; preds = %42
  call void @llvm.objc.storeStrong(ptr %5, ptr null) #1
  call void @objc_end_catch() #1
  store i32 2, ptr %6, align 4
  br label %13

48:                                               ; preds = %42
  %49 = landingpad { ptr, i32 }
          catch ptr null
  %50 = extractvalue { ptr, i32 } %49, 0
  store ptr %50, ptr %3, align 8
  %51 = extractvalue { ptr, i32 } %49, 1
  store i32 %51, ptr %4, align 4
  call void @llvm.objc.storeStrong(ptr %5, ptr null) #1
  call void @objc_end_catch() #1
  br label %72

52:                                               ; preds = %36
  %53 = load ptr, ptr %3, align 8
  %54 = call ptr @objc_begin_catch(ptr %53) #1
  %55 = call ptr @llvm.objc.retain(ptr %54) #1
  store ptr %55, ptr %7, align 8
  %56 = load ptr, ptr %7, align 8
  invoke void @t_use(ptr noundef %56)
          to label %57 unwind label %58

57:                                               ; preds = %52
  call void @llvm.objc.storeStrong(ptr %7, ptr null) #1
  call void @objc_end_catch() #1
  store i32 2, ptr %6, align 4
  br label %13

58:                                               ; preds = %52
  %59 = landingpad { ptr, i32 }
          catch ptr null
  %60 = extractvalue { ptr, i32 } %59, 0
  store ptr %60, ptr %3, align 8
  %61 = extractvalue { ptr, i32 } %59, 1
  store i32 %61, ptr %4, align 4
  call void @llvm.objc.storeStrong(ptr %7, ptr null) #1
  call void @objc_end_catch() #1
  br label %72

62:                                               ; preds = %39
  %63 = load ptr, ptr %3, align 8
  %64 = call ptr @objc_begin_catch(ptr %63) #1
  %65 = call ptr @llvm.objc.retain(ptr %64) #1
  store ptr %65, ptr %8, align 8
  %66 = load ptr, ptr %8, align 8
  invoke void @t_use(ptr noundef %66)
          to label %67 unwind label %68

67:                                               ; preds = %62
  call void @llvm.objc.storeStrong(ptr %8, ptr null) #1
  call void @objc_end_catch() #1
  store i32 2, ptr %6, align 4
  br label %13

68:                                               ; preds = %62
  %69 = landingpad { ptr, i32 }
          catch ptr null
  %70 = extractvalue { ptr, i32 } %69, 0
  store ptr %70, ptr %3, align 8
  %71 = extractvalue { ptr, i32 } %69, 1
  store i32 %71, ptr %4, align 4
  call void @llvm.objc.storeStrong(ptr %8, ptr null) #1
  call void @objc_end_catch() #1
  br label %72

72:                                               ; preds = %68, %58, %48, %39
  %73 = load ptr, ptr %3, align 8
  %74 = call ptr @objc_begin_catch(ptr %73) #1
  store ptr %73, ptr %1, align 8
  store i1 true, ptr %2, align 1
  store i32 3, ptr %6, align 4
  br label %13

75:                                               ; preds = %17, %13
  %76 = landingpad { ptr, i32 }
          cleanup
  %77 = extractvalue { ptr, i32 } %76, 0
  store ptr %77, ptr %3, align 8
  %78 = extractvalue { ptr, i32 } %76, 1
  store i32 %78, ptr %4, align 4
  %79 = load i1, ptr %2, align 1
  br i1 %79, label %80, label %82

80:                                               ; preds = %75
  invoke void @objc_end_catch()
          to label %81 unwind label %88

81:                                               ; preds = %80
  br label %82

82:                                               ; preds = %81, %75
  br label %83

83:                                               ; preds = %82
  %84 = load ptr, ptr %3, align 8
  %85 = load i32, ptr %4, align 4
  %86 = insertvalue { ptr, i32 } poison, ptr %84, 0
  %87 = insertvalue { ptr, i32 } %86, i32 %85, 1
  resume { ptr, i32 } %87

88:                                               ; preds = %80
  %89 = landingpad { ptr, i32 }
          catch ptr null
  call void @abort() #5
  unreachable

90:                                               ; preds = %20, %20
  unreachable
}

declare ptr @objc_begin_catch(ptr)

declare void @objc_end_catch()

declare void @objc_exception_rethrow(ptr)

declare void @t_use(ptr noundef) #2

declare ptr @t_get() #2

; Function Attrs: nounwind
declare ptr @llvm.objc.retainAutoreleasedReturnValue(ptr) #1

; Function Attrs: nounwind
declare void @llvm.objc.release(ptr) #1

; Function Attrs: nounwind memory(none)
declare i32 @llvm.eh.typeid.for.p0(ptr) #3

; Function Attrs: nounwind
declare ptr @llvm.objc.retain(ptr) #1

declare void @abort()

; Function Attrs: noinline optnone uwtable
define dso_local void @t_rethrow() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = invoke ptr @t_get()
          to label %5 unwind label %9

5:                                                ; preds = %0
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %6 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %4) #1
  invoke void @t_use(ptr noundef %6)
          to label %7 unwind label %13

7:                                                ; preds = %5
  call void @llvm.objc.release(ptr %6) #1, !clang.imprecise_release !5
  br label %8

8:                                                ; preds = %7
  ret void

9:                                                ; preds = %0
  %10 = landingpad { ptr, i32 }
          catch ptr @1
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %1, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %2, align 4
  br label %17

13:                                               ; preds = %5
  %14 = landingpad { ptr, i32 }
          cleanup
          catch ptr @1
  %15 = extractvalue { ptr, i32 } %14, 0
  store ptr %15, ptr %1, align 8
  %16 = extractvalue { ptr, i32 } %14, 1
  store i32 %16, ptr %2, align 4
  call void @llvm.objc.release(ptr %6) #1, !clang.imprecise_release !5
  br label %17

17:                                               ; preds = %13, %9
  %18 = load i32, ptr %2, align 4
  %19 = call i32 @llvm.eh.typeid.for.p0(ptr @1) #1
  %20 = icmp eq i32 %18, %19
  br i1 %20, label %21, label %30

21:                                               ; preds = %17
  %22 = load ptr, ptr %1, align 8
  %23 = call ptr @objc_begin_catch(ptr %22) #1
  %24 = call ptr @llvm.objc.retain(ptr %23) #1
  store ptr %24, ptr %3, align 8
  invoke void @objc_exception_throw(ptr %23) #4
          to label %25 unwind label %26

25:                                               ; preds = %21
  unreachable

26:                                               ; preds = %21
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %1, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %2, align 4
  call void @llvm.objc.storeStrong(ptr %3, ptr null) #1
  call void @objc_end_catch() #1
  br label %30

30:                                               ; preds = %26, %17
  %31 = load ptr, ptr %1, align 8
  %32 = load i32, ptr %2, align 4
  %33 = insertvalue { ptr, i32 } poison, ptr %31, 0
  %34 = insertvalue { ptr, i32 } %33, i32 %32, 1
  resume { ptr, i32 } %34
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_catch_all() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = invoke ptr @t_get()
          to label %4 unwind label %8

4:                                                ; preds = %0
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %5 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %3) #1
  invoke void @t_use(ptr noundef %5)
          to label %6 unwind label %12

6:                                                ; preds = %4
  call void @llvm.objc.release(ptr %5) #1, !clang.imprecise_release !5
  br label %7

7:                                                ; preds = %6, %19
  ret void

8:                                                ; preds = %0
  %9 = landingpad { ptr, i32 }
          catch ptr null
  %10 = extractvalue { ptr, i32 } %9, 0
  store ptr %10, ptr %1, align 8
  %11 = extractvalue { ptr, i32 } %9, 1
  store i32 %11, ptr %2, align 4
  br label %16

12:                                               ; preds = %4
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  store ptr %14, ptr %1, align 8
  %15 = extractvalue { ptr, i32 } %13, 1
  store i32 %15, ptr %2, align 4
  call void @llvm.objc.release(ptr %5) #1, !clang.imprecise_release !5
  br label %16

16:                                               ; preds = %12, %8
  %17 = load ptr, ptr %1, align 8
  %18 = call ptr @objc_begin_catch(ptr %17) #1
  invoke void @t_use(ptr noundef null)
          to label %19 unwind label %20

19:                                               ; preds = %16
  call void @objc_end_catch()
  br label %7

20:                                               ; preds = %16
  %21 = landingpad { ptr, i32 }
          cleanup
  %22 = extractvalue { ptr, i32 } %21, 0
  store ptr %22, ptr %1, align 8
  %23 = extractvalue { ptr, i32 } %21, 1
  store i32 %23, ptr %2, align 4
  invoke void @objc_end_catch()
          to label %24 unwind label %30

24:                                               ; preds = %20
  br label %25

25:                                               ; preds = %24
  %26 = load ptr, ptr %1, align 8
  %27 = load i32, ptr %2, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29

30:                                               ; preds = %20
  %31 = landingpad { ptr, i32 }
          catch ptr null
  call void @abort() #5
  unreachable
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_finally_only() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i1, align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i1 false, ptr %2, align 1
  %6 = invoke ptr @t_get()
          to label %7 unwind label %20

7:                                                ; preds = %0
  call void asm sideeffect "mov\09fp, fp\09\09// marker for objc_retainAutoreleaseReturnValue", ""()
  %8 = call ptr @llvm.objc.retainAutoreleasedReturnValue(ptr %6) #1
  invoke void @t_use(ptr noundef %8)
          to label %9 unwind label %24

9:                                                ; preds = %7
  call void @llvm.objc.release(ptr %8) #1, !clang.imprecise_release !5
  store i32 0, ptr %5, align 4
  br label %10

10:                                               ; preds = %9, %28
  %11 = load i32, ptr %5, align 4
  invoke void @t_use(ptr noundef null)
          to label %12 unwind label %31

12:                                               ; preds = %10
  %13 = load i1, ptr %2, align 1
  br i1 %13, label %14, label %17

14:                                               ; preds = %12
  %15 = load ptr, ptr %1, align 8
  invoke void @objc_exception_rethrow(ptr %15)
          to label %16 unwind label %31

16:                                               ; preds = %14
  unreachable

17:                                               ; preds = %12
  store i32 %11, ptr %5, align 4
  %18 = load i32, ptr %5, align 4
  switch i32 %18, label %46 [
    i32 0, label %19
    i32 2, label %46
  ]

19:                                               ; preds = %17
  ret void

20:                                               ; preds = %0
  %21 = landingpad { ptr, i32 }
          catch ptr null
  %22 = extractvalue { ptr, i32 } %21, 0
  store ptr %22, ptr %3, align 8
  %23 = extractvalue { ptr, i32 } %21, 1
  store i32 %23, ptr %4, align 4
  br label %28

24:                                               ; preds = %7
  %25 = landingpad { ptr, i32 }
          catch ptr null
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %3, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %4, align 4
  call void @llvm.objc.release(ptr %8) #1, !clang.imprecise_release !5
  br label %28

28:                                               ; preds = %24, %20
  %29 = load ptr, ptr %3, align 8
  %30 = call ptr @objc_begin_catch(ptr %29) #1
  store ptr %29, ptr %1, align 8
  store i1 true, ptr %2, align 1
  store i32 2, ptr %5, align 4
  br label %10

31:                                               ; preds = %14, %10
  %32 = landingpad { ptr, i32 }
          cleanup
  %33 = extractvalue { ptr, i32 } %32, 0
  store ptr %33, ptr %3, align 8
  %34 = extractvalue { ptr, i32 } %32, 1
  store i32 %34, ptr %4, align 4
  %35 = load i1, ptr %2, align 1
  br i1 %35, label %36, label %38

36:                                               ; preds = %31
  invoke void @objc_end_catch()
          to label %37 unwind label %44

37:                                               ; preds = %36
  br label %38

38:                                               ; preds = %37, %31
  br label %39

39:                                               ; preds = %38
  %40 = load ptr, ptr %3, align 8
  %41 = load i32, ptr %4, align 4
  %42 = insertvalue { ptr, i32 } poison, ptr %40, 0
  %43 = insertvalue { ptr, i32 } %42, i32 %41, 1
  resume { ptr, i32 } %43

44:                                               ; preds = %36
  %45 = landingpad { ptr, i32 }
          catch ptr null
  call void @abort() #5
  unreachable

46:                                               ; preds = %17, %17
  unreachable
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_send(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr null, ptr %2, align 8
  call void @llvm.objc.storeStrong(ptr %2, ptr %0) #1
  %6 = load ptr, ptr %2, align 8
  invoke void @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_raise_v16\010:8")
          to label %7 unwind label %9, !GNUObjCMessageSend !6

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %7, %17
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
          catch ptr @2
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %3, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %4, align 4
  br label %13

13:                                               ; preds = %9
  %14 = load i32, ptr %4, align 4
  %15 = call i32 @llvm.eh.typeid.for.p0(ptr @2) #1
  %16 = icmp eq i32 %14, %15
  br i1 %16, label %17, label %21

17:                                               ; preds = %13
  %18 = load ptr, ptr %3, align 8
  %19 = call ptr @objc_begin_catch(ptr %18) #1
  %20 = call ptr @llvm.objc.retain(ptr %19) #1
  store ptr %20, ptr %5, align 8
  call void @llvm.objc.storeStrong(ptr %5, ptr null) #1
  call void @objc_end_catch() #1
  br label %8

21:                                               ; preds = %13
  call void @llvm.objc.storeStrong(ptr %2, ptr null) #1
  br label %22

22:                                               ; preds = %21
  %23 = load ptr, ptr %3, align 8
  %24 = load i32, ptr %4, align 4
  %25 = insertvalue { ptr, i32 } poison, ptr %23, 0
  %26 = insertvalue { ptr, i32 } %25, i32 %24, 1
  resume { ptr, i32 } %26
}

declare ptr @objc_msgSend(ptr, ...)

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind memory(none) }
attributes #4 = { noreturn }
attributes #5 = { noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{}
!6 = !{!"raise", !"", i1 false}
