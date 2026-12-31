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
define dso_local void @t_throw(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @objc_exception_throw(ptr %3) #3
  unreachable
}

declare void @objc_exception_throw(ptr)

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
          to label %10 unwind label %23

10:                                               ; preds = %0
  invoke void @t_use(ptr noundef %9)
          to label %11 unwind label %23

11:                                               ; preds = %10
  store i32 0, ptr %6, align 4
  br label %12

12:                                               ; preds = %11, %64, %59, %50, %41
  %13 = load i32, ptr %6, align 4
  invoke void @t_use(ptr noundef null)
          to label %14 unwind label %67

14:                                               ; preds = %12
  %15 = load i1, ptr %2, align 1
  br i1 %15, label %16, label %19

16:                                               ; preds = %14
  %17 = load ptr, ptr %1, align 8
  invoke void @objc_exception_rethrow(ptr %17)
          to label %18 unwind label %67

18:                                               ; preds = %16
  unreachable

19:                                               ; preds = %14
  store i32 %13, ptr %6, align 4
  %20 = load i32, ptr %6, align 4
  switch i32 %20, label %82 [
    i32 0, label %21
    i32 2, label %22
    i32 3, label %82
  ]

21:                                               ; preds = %19
  br label %22

22:                                               ; preds = %21, %19
  ret void

23:                                               ; preds = %10, %0
  %24 = landingpad { ptr, i32 }
          catch ptr @0
          catch ptr @1
          catch ptr @2
          catch ptr null
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  br label %27

27:                                               ; preds = %23
  %28 = load i32, ptr %4, align 4
  %29 = call i32 @llvm.eh.typeid.for.p0(ptr @0) #4
  %30 = icmp eq i32 %28, %29
  br i1 %30, label %37, label %31

31:                                               ; preds = %27
  %32 = call i32 @llvm.eh.typeid.for.p0(ptr @1) #4
  %33 = icmp eq i32 %28, %32
  br i1 %33, label %46, label %34

34:                                               ; preds = %31
  %35 = call i32 @llvm.eh.typeid.for.p0(ptr @2) #4
  %36 = icmp eq i32 %28, %35
  br i1 %36, label %55, label %64

37:                                               ; preds = %27
  %38 = load ptr, ptr %3, align 8
  %39 = call ptr @objc_begin_catch(ptr %38) #4
  store ptr %39, ptr %5, align 8
  %40 = load ptr, ptr %5, align 8
  invoke void @t_use(ptr noundef %40)
          to label %41 unwind label %42

41:                                               ; preds = %37
  call void @objc_end_catch() #4
  store i32 2, ptr %6, align 4
  br label %12

42:                                               ; preds = %37
  %43 = landingpad { ptr, i32 }
          catch ptr null
  %44 = extractvalue { ptr, i32 } %43, 0
  store ptr %44, ptr %3, align 8
  %45 = extractvalue { ptr, i32 } %43, 1
  store i32 %45, ptr %4, align 4
  call void @objc_end_catch() #4
  br label %64

46:                                               ; preds = %31
  %47 = load ptr, ptr %3, align 8
  %48 = call ptr @objc_begin_catch(ptr %47) #4
  store ptr %48, ptr %7, align 8
  %49 = load ptr, ptr %7, align 8
  invoke void @t_use(ptr noundef %49)
          to label %50 unwind label %51

50:                                               ; preds = %46
  call void @objc_end_catch() #4
  store i32 2, ptr %6, align 4
  br label %12

51:                                               ; preds = %46
  %52 = landingpad { ptr, i32 }
          catch ptr null
  %53 = extractvalue { ptr, i32 } %52, 0
  store ptr %53, ptr %3, align 8
  %54 = extractvalue { ptr, i32 } %52, 1
  store i32 %54, ptr %4, align 4
  call void @objc_end_catch() #4
  br label %64

55:                                               ; preds = %34
  %56 = load ptr, ptr %3, align 8
  %57 = call ptr @objc_begin_catch(ptr %56) #4
  store ptr %57, ptr %8, align 8
  %58 = load ptr, ptr %8, align 8
  invoke void @t_use(ptr noundef %58)
          to label %59 unwind label %60

59:                                               ; preds = %55
  call void @objc_end_catch() #4
  store i32 2, ptr %6, align 4
  br label %12

60:                                               ; preds = %55
  %61 = landingpad { ptr, i32 }
          catch ptr null
  %62 = extractvalue { ptr, i32 } %61, 0
  store ptr %62, ptr %3, align 8
  %63 = extractvalue { ptr, i32 } %61, 1
  store i32 %63, ptr %4, align 4
  call void @objc_end_catch() #4
  br label %64

64:                                               ; preds = %60, %51, %42, %34
  %65 = load ptr, ptr %3, align 8
  %66 = call ptr @objc_begin_catch(ptr %65) #4
  store ptr %65, ptr %1, align 8
  store i1 true, ptr %2, align 1
  store i32 3, ptr %6, align 4
  br label %12

67:                                               ; preds = %16, %12
  %68 = landingpad { ptr, i32 }
          cleanup
  %69 = extractvalue { ptr, i32 } %68, 0
  store ptr %69, ptr %3, align 8
  %70 = extractvalue { ptr, i32 } %68, 1
  store i32 %70, ptr %4, align 4
  %71 = load i1, ptr %2, align 1
  br i1 %71, label %72, label %74

72:                                               ; preds = %67
  invoke void @objc_end_catch()
          to label %73 unwind label %80

73:                                               ; preds = %72
  br label %74

74:                                               ; preds = %73, %67
  br label %75

75:                                               ; preds = %74
  %76 = load ptr, ptr %3, align 8
  %77 = load i32, ptr %4, align 4
  %78 = insertvalue { ptr, i32 } poison, ptr %76, 0
  %79 = insertvalue { ptr, i32 } %78, i32 %77, 1
  resume { ptr, i32 } %79

80:                                               ; preds = %72
  %81 = landingpad { ptr, i32 }
          catch ptr null
  call void @abort() #5
  unreachable

82:                                               ; preds = %19, %19
  unreachable
}

declare ptr @objc_begin_catch(ptr)

declare void @objc_end_catch()

declare void @objc_exception_rethrow(ptr)

declare void @t_use(ptr noundef) #1

declare ptr @t_get() #1

declare i32 @__gnustep_objc_personality_v0(...)

; Function Attrs: nounwind memory(none)
declare i32 @llvm.eh.typeid.for.p0(ptr) #2

declare void @abort()

; Function Attrs: noinline optnone uwtable
define dso_local void @t_rethrow() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = invoke ptr @t_get()
          to label %5 unwind label %8

5:                                                ; preds = %0
  invoke void @t_use(ptr noundef %4)
          to label %6 unwind label %8

6:                                                ; preds = %5
  br label %7

7:                                                ; preds = %6
  ret void

8:                                                ; preds = %5, %0
  %9 = landingpad { ptr, i32 }
          catch ptr @1
  %10 = extractvalue { ptr, i32 } %9, 0
  store ptr %10, ptr %1, align 8
  %11 = extractvalue { ptr, i32 } %9, 1
  store i32 %11, ptr %2, align 4
  br label %12

12:                                               ; preds = %8
  %13 = load i32, ptr %2, align 4
  %14 = call i32 @llvm.eh.typeid.for.p0(ptr @1) #4
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %24

16:                                               ; preds = %12
  %17 = load ptr, ptr %1, align 8
  %18 = call ptr @objc_begin_catch(ptr %17) #4
  store ptr %18, ptr %3, align 8
  invoke void @objc_exception_throw(ptr %18) #3
          to label %19 unwind label %20

19:                                               ; preds = %16
  unreachable

20:                                               ; preds = %16
  %21 = landingpad { ptr, i32 }
          cleanup
  %22 = extractvalue { ptr, i32 } %21, 0
  store ptr %22, ptr %1, align 8
  %23 = extractvalue { ptr, i32 } %21, 1
  store i32 %23, ptr %2, align 4
  call void @objc_end_catch() #4
  br label %24

24:                                               ; preds = %20, %12
  %25 = load ptr, ptr %1, align 8
  %26 = load i32, ptr %2, align 4
  %27 = insertvalue { ptr, i32 } poison, ptr %25, 0
  %28 = insertvalue { ptr, i32 } %27, i32 %26, 1
  resume { ptr, i32 } %28
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_catch_all() #0 personality ptr @__gnustep_objc_personality_v0 {
  %1 = alloca ptr, align 8
  %2 = alloca i32, align 4
  %3 = invoke ptr @t_get()
          to label %4 unwind label %7

4:                                                ; preds = %0
  invoke void @t_use(ptr noundef %3)
          to label %5 unwind label %7

5:                                                ; preds = %4
  br label %6

6:                                                ; preds = %5, %14
  ret void

7:                                                ; preds = %4, %0
  %8 = landingpad { ptr, i32 }
          catch ptr null
  %9 = extractvalue { ptr, i32 } %8, 0
  store ptr %9, ptr %1, align 8
  %10 = extractvalue { ptr, i32 } %8, 1
  store i32 %10, ptr %2, align 4
  br label %11

11:                                               ; preds = %7
  %12 = load ptr, ptr %1, align 8
  %13 = call ptr @objc_begin_catch(ptr %12) #4
  invoke void @t_use(ptr noundef null)
          to label %14 unwind label %15

14:                                               ; preds = %11
  call void @objc_end_catch()
  br label %6

15:                                               ; preds = %11
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %1, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %2, align 4
  invoke void @objc_end_catch()
          to label %19 unwind label %25

19:                                               ; preds = %15
  br label %20

20:                                               ; preds = %19
  %21 = load ptr, ptr %1, align 8
  %22 = load i32, ptr %2, align 4
  %23 = insertvalue { ptr, i32 } poison, ptr %21, 0
  %24 = insertvalue { ptr, i32 } %23, i32 %22, 1
  resume { ptr, i32 } %24

25:                                               ; preds = %15
  %26 = landingpad { ptr, i32 }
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
          to label %7 unwind label %19

7:                                                ; preds = %0
  invoke void @t_use(ptr noundef %6)
          to label %8 unwind label %19

8:                                                ; preds = %7
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %8, %23
  %10 = load i32, ptr %5, align 4
  invoke void @t_use(ptr noundef null)
          to label %11 unwind label %26

11:                                               ; preds = %9
  %12 = load i1, ptr %2, align 1
  br i1 %12, label %13, label %16

13:                                               ; preds = %11
  %14 = load ptr, ptr %1, align 8
  invoke void @objc_exception_rethrow(ptr %14)
          to label %15 unwind label %26

15:                                               ; preds = %13
  unreachable

16:                                               ; preds = %11
  store i32 %10, ptr %5, align 4
  %17 = load i32, ptr %5, align 4
  switch i32 %17, label %41 [
    i32 0, label %18
    i32 2, label %41
  ]

18:                                               ; preds = %16
  ret void

19:                                               ; preds = %7, %0
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %3, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %4, align 4
  br label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %3, align 8
  %25 = call ptr @objc_begin_catch(ptr %24) #4
  store ptr %24, ptr %1, align 8
  store i1 true, ptr %2, align 1
  store i32 2, ptr %5, align 4
  br label %9

26:                                               ; preds = %13, %9
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %3, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %4, align 4
  %30 = load i1, ptr %2, align 1
  br i1 %30, label %31, label %33

31:                                               ; preds = %26
  invoke void @objc_end_catch()
          to label %32 unwind label %39

32:                                               ; preds = %31
  br label %33

33:                                               ; preds = %32, %26
  br label %34

34:                                               ; preds = %33
  %35 = load ptr, ptr %3, align 8
  %36 = load i32, ptr %4, align 4
  %37 = insertvalue { ptr, i32 } poison, ptr %35, 0
  %38 = insertvalue { ptr, i32 } %37, i32 %36, 1
  resume { ptr, i32 } %38

39:                                               ; preds = %31
  %40 = landingpad { ptr, i32 }
          catch ptr null
  call void @abort() #5
  unreachable

41:                                               ; preds = %16, %16
  unreachable
}

; Function Attrs: noinline optnone uwtable
define dso_local void @t_send(ptr noundef %0) #0 personality ptr @__gnustep_objc_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  invoke void @objc_msgSend(ptr noundef %6, ptr noundef @".objc_selector_raise_v16\010:8")
          to label %7 unwind label %9, !GNUObjCMessageSend !5

7:                                                ; preds = %1
  br label %8

8:                                                ; preds = %7, %17
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          catch ptr @2
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %3, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %4, align 4
  br label %13

13:                                               ; preds = %9
  %14 = load i32, ptr %4, align 4
  %15 = call i32 @llvm.eh.typeid.for.p0(ptr @2) #4
  %16 = icmp eq i32 %14, %15
  br i1 %16, label %17, label %20

17:                                               ; preds = %13
  %18 = load ptr, ptr %3, align 8
  %19 = call ptr @objc_begin_catch(ptr %18) #4
  store ptr %19, ptr %5, align 8
  call void @objc_end_catch() #4
  br label %8

20:                                               ; preds = %13
  %21 = load ptr, ptr %3, align 8
  %22 = load i32, ptr %4, align 4
  %23 = insertvalue { ptr, i32 } poison, ptr %21, 0
  %24 = insertvalue { ptr, i32 } %23, i32 %22, 1
  resume { ptr, i32 } %24
}

declare ptr @objc_msgSend(ptr, ...)

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind memory(none) }
attributes #3 = { noreturn }
attributes #4 = { nounwind }
attributes #5 = { noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"raise", !"", i1 false}
