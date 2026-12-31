target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-linux-gnu"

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

$".objc_sel_types_d36\010:8C16s20f24^v28" = comdat any

$".objc_selector_mix:short:float:ptr:_d36\010:8C16s20f24^v28" = comdat any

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
@t_ld = dso_local global fp128 0xL00000000000000000000000000000000, align 16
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
@".objc_sel_types_d36\010:8C16s20f24^v28" = linkonce_odr hidden constant [21 x i8] c"d36@0:8C16s20f24^v28\00", comdat
@".objc_selector_mix:short:float:ptr:_d36\010:8C16s20f24^v28" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_mix:short:float:ptr:", ptr @".objc_sel_types_d36\010:8C16s20f24^v28" }, section "__objc_selectors", comdat, align 8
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
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca %struct.Small, align 4
  %11 = alloca ptr, align 8
  %12 = alloca %struct.Big, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %19 = load ptr, ptr %2, align 8
  store ptr %19, ptr %3, align 8
  %20 = call ptr @objc_msg_lookup_sender(ptr %3, ptr @".objc_selector_v_v16\010:8", ptr null) #3, !GNUObjCMessageSend !9
  %21 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %20, i32 0, i32 4
  %22 = load ptr, ptr %21, align 8
  %23 = load volatile ptr, ptr %3, align 8
  call void %22(ptr noundef %23, ptr noundef @".objc_selector_v_v16\010:8"), !GNUObjCMessageSend !9
  %24 = load ptr, ptr %2, align 8
  store ptr %24, ptr %4, align 8
  %25 = call ptr @objc_msg_lookup_sender(ptr %4, ptr @".objc_selector_i_i16\010:8", ptr null) #3, !GNUObjCMessageSend !10
  %26 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %25, i32 0, i32 4
  %27 = load ptr, ptr %26, align 8
  %28 = load volatile ptr, ptr %4, align 8
  %29 = call signext i32 %27(ptr noundef %28, ptr noundef @".objc_selector_i_i16\010:8"), !GNUObjCMessageSend !10
  %30 = sext i32 %29 to i64
  call void @t_use_int(i64 noundef %30)
  %31 = load ptr, ptr %2, align 8
  store ptr %31, ptr %5, align 8
  %32 = call ptr @objc_msg_lookup_sender(ptr %5, ptr @".objc_selector_ll_q16\010:8", ptr null) #3, !GNUObjCMessageSend !11
  %33 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %32, i32 0, i32 4
  %34 = load ptr, ptr %33, align 8
  %35 = load volatile ptr, ptr %5, align 8
  %36 = call i64 %34(ptr noundef %35, ptr noundef @".objc_selector_ll_q16\010:8"), !GNUObjCMessageSend !11
  call void @t_use_int(i64 noundef %36)
  %37 = load ptr, ptr %2, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %45, label %39

39:                                               ; preds = %1
  store ptr %37, ptr %6, align 8
  %40 = call ptr @objc_msg_lookup_sender(ptr %6, ptr @".objc_selector_f_f16\010:8", ptr null) #3, !GNUObjCMessageSend !12
  %41 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %40, i32 0, i32 4
  %42 = load ptr, ptr %41, align 8
  %43 = load volatile ptr, ptr %6, align 8
  %44 = call float %42(ptr noundef %43, ptr noundef @".objc_selector_f_f16\010:8"), !GNUObjCMessageSend !12
  br label %45

45:                                               ; preds = %39, %1
  %46 = phi float [ %44, %39 ], [ 0.000000e+00, %1 ]
  %47 = fptosi float %46 to i64
  call void @t_use_int(i64 noundef %47)
  %48 = load ptr, ptr %2, align 8
  %49 = icmp eq ptr %48, null
  br i1 %49, label %56, label %50

50:                                               ; preds = %45
  store ptr %48, ptr %7, align 8
  %51 = call ptr @objc_msg_lookup_sender(ptr %7, ptr @".objc_selector_d_d16\010:8", ptr null) #3, !GNUObjCMessageSend !13
  %52 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %51, i32 0, i32 4
  %53 = load ptr, ptr %52, align 8
  %54 = load volatile ptr, ptr %7, align 8
  %55 = call double %53(ptr noundef %54, ptr noundef @".objc_selector_d_d16\010:8"), !GNUObjCMessageSend !13
  br label %56

56:                                               ; preds = %50, %45
  %57 = phi double [ %55, %50 ], [ 0.000000e+00, %45 ]
  %58 = fptosi double %57 to i64
  call void @t_use_int(i64 noundef %58)
  %59 = load ptr, ptr %2, align 8
  %60 = icmp eq ptr %59, null
  br i1 %60, label %67, label %61

61:                                               ; preds = %56
  store ptr %59, ptr %8, align 8
  %62 = call ptr @objc_msg_lookup_sender(ptr %8, ptr @".objc_selector_ld_D16\010:8", ptr null) #3, !GNUObjCMessageSend !14
  %63 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %62, i32 0, i32 4
  %64 = load ptr, ptr %63, align 8
  %65 = load volatile ptr, ptr %8, align 8
  %66 = call fp128 %64(ptr noundef %65, ptr noundef @".objc_selector_ld_D16\010:8"), !GNUObjCMessageSend !14
  br label %67

67:                                               ; preds = %61, %56
  %68 = phi fp128 [ %66, %61 ], [ 0xL00000000000000000000000000000000, %56 ]
  store fp128 %68, ptr @t_ld, align 16
  %69 = load ptr, ptr %2, align 8
  store ptr %69, ptr %9, align 8
  %70 = call ptr @objc_msg_lookup_sender(ptr %9, ptr @".objc_selector_o_\0116\010:8", ptr null) #3, !GNUObjCMessageSend !15
  %71 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %70, i32 0, i32 4
  %72 = load ptr, ptr %71, align 8
  %73 = load volatile ptr, ptr %9, align 8
  %74 = call ptr %72(ptr noundef %73, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !15
  call void @t_use(ptr noundef %74)
  %75 = load ptr, ptr %2, align 8
  %76 = icmp eq ptr %75, null
  br i1 %76, label %83, label %77

77:                                               ; preds = %67
  store ptr %75, ptr %11, align 8
  %78 = call ptr @objc_msg_lookup_sender(ptr %11, ptr @".objc_selector_small_{?=ii}16\010:8", ptr null) #3, !GNUObjCMessageSend !16
  %79 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %78, i32 0, i32 4
  %80 = load ptr, ptr %79, align 8
  %81 = load volatile ptr, ptr %11, align 8
  %82 = call i64 %80(ptr noundef %81, ptr noundef @".objc_selector_small_{?=ii}16\010:8"), !GNUObjCMessageSend !16
  store i64 %82, ptr %10, align 4
  br label %84

83:                                               ; preds = %67
  call void @llvm.memset.p0.i64(ptr align 4 %10, i8 0, i64 8, i1 false)
  br label %84

84:                                               ; preds = %83, %77
  %85 = getelementptr inbounds nuw %struct.Small, ptr %10, i32 0, i32 0
  %86 = load i32, ptr %85, align 4
  %87 = sext i32 %86 to i64
  call void @t_use_int(i64 noundef %87)
  %88 = load ptr, ptr %2, align 8
  %89 = icmp eq ptr %88, null
  br i1 %89, label %95, label %90

90:                                               ; preds = %84
  store ptr %88, ptr %13, align 8
  %91 = call ptr @objc_msg_lookup_sender(ptr %13, ptr @".objc_selector_big_{?=qqqqq}16\010:8", ptr null) #3, !GNUObjCMessageSend !17
  %92 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %91, i32 0, i32 4
  %93 = load ptr, ptr %92, align 8
  %94 = load volatile ptr, ptr %13, align 8
  call void %93(ptr dead_on_unwind writable sret(%struct.Big) align 8 %12, ptr noundef %94, ptr noundef @".objc_selector_big_{?=qqqqq}16\010:8"), !GNUObjCMessageSend !17
  br label %96

95:                                               ; preds = %84
  call void @llvm.memset.p0.i64(ptr align 8 %12, i8 0, i64 40, i1 false)
  br label %96

96:                                               ; preds = %95, %90
  %97 = getelementptr inbounds nuw %struct.Big, ptr %12, i32 0, i32 4
  %98 = load i64, ptr %97, align 8
  call void @t_use_int(i64 noundef %98)
  %99 = load ptr, ptr %2, align 8
  store ptr %99, ptr %14, align 8
  %100 = call ptr @objc_msg_lookup_sender(ptr %14, ptr @".objc_selector_add:to:_i24\010:8i16i20", ptr null) #3, !GNUObjCMessageSend !18
  %101 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %100, i32 0, i32 4
  %102 = load ptr, ptr %101, align 8
  %103 = load volatile ptr, ptr %14, align 8
  %104 = call signext i32 %102(ptr noundef %103, ptr noundef @".objc_selector_add:to:_i24\010:8i16i20", i32 noundef signext 1, i32 noundef signext 2), !GNUObjCMessageSend !18
  %105 = sext i32 %104 to i64
  call void @t_use_int(i64 noundef %105)
  %106 = load ptr, ptr %2, align 8
  %107 = icmp eq ptr %106, null
  br i1 %107, label %114, label %108

108:                                              ; preds = %96
  store ptr %106, ptr %15, align 8
  %109 = call ptr @objc_msg_lookup_sender(ptr %15, ptr @".objc_selector_mix:short:float:ptr:_d36\010:8C16s20f24^v28", ptr null) #3, !GNUObjCMessageSend !19
  %110 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %109, i32 0, i32 4
  %111 = load ptr, ptr %110, align 8
  %112 = load volatile ptr, ptr %15, align 8
  %113 = call double %111(ptr noundef %112, ptr noundef @".objc_selector_mix:short:float:ptr:_d36\010:8C16s20f24^v28", i8 noundef zeroext 99, i16 noundef signext 2, float noundef 3.000000e+00, ptr noundef null), !GNUObjCMessageSend !19
  br label %114

114:                                              ; preds = %108, %96
  %115 = phi double [ %113, %108 ], [ 0.000000e+00, %96 ]
  %116 = fptosi double %115 to i64
  call void @t_use_int(i64 noundef %116)
  %117 = load ptr, ptr %2, align 8
  %118 = load ptr, ptr %2, align 8
  %119 = load ptr, ptr %2, align 8
  store ptr %117, ptr %16, align 8
  %120 = call ptr @objc_msg_lookup_sender(ptr %16, ptr @".objc_selector_log:_v24\010:8\0116", ptr null) #3, !GNUObjCMessageSend !20
  %121 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %120, i32 0, i32 4
  %122 = load ptr, ptr %121, align 8
  %123 = load volatile ptr, ptr %16, align 8
  call void (ptr, ptr, ptr, ...) %122(ptr noundef %123, ptr noundef @".objc_selector_log:_v24\010:8\0116", ptr noundef %118, i32 noundef signext 1, double noundef 2.000000e+00, ptr noundef %119), !GNUObjCMessageSend !20
  %124 = load ptr, ptr @._OBJC_REF_CLASS_Foo, align 8
  store ptr %124, ptr %17, align 8
  %125 = call ptr @objc_msg_lookup_sender(ptr %17, ptr @".objc_selector_make_\0116\010:8", ptr null) #3, !GNUObjCMessageSend !21
  %126 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %125, i32 0, i32 4
  %127 = load ptr, ptr %126, align 8
  %128 = load volatile ptr, ptr %17, align 8
  %129 = call ptr %127(ptr noundef %128, ptr noundef @".objc_selector_make_\0116\010:8"), !GNUObjCMessageSend !21
  call void @t_use(ptr noundef %129)
  store ptr null, ptr %18, align 8
  %130 = call ptr @objc_msg_lookup_sender(ptr %18, ptr @".objc_selector_o_\0116\010:8", ptr null) #3, !GNUObjCMessageSend !15
  %131 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %130, i32 0, i32 4
  %132 = load ptr, ptr %131, align 8
  %133 = load volatile ptr, ptr %18, align 8
  %134 = call ptr %132(ptr noundef %133, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !15
  call void @t_use(ptr noundef %134)
  ret void
}

declare ptr @objc_msg_lookup_sender(ptr captures(none), ptr, ptr)

declare void @t_use_int(i64 noundef) #1

declare void @t_use(ptr noundef) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #2

; Function Attrs: noinline optnone uwtable
define dso_local void @t_send_id(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  store ptr %4, ptr %3, align 8
  %5 = call ptr @objc_msg_lookup_sender(ptr %3, ptr @".objc_selector_o_\0116\010:8", ptr null) #3, !GNUObjCMessageSend !15
  %6 = getelementptr inbounds nuw { ptr, ptr, ptr, i32, ptr }, ptr %5, i32 0, i32 4
  %7 = load ptr, ptr %6, align 8
  %8 = load volatile ptr, ptr %3, align 8
  %9 = call ptr %7(ptr noundef %8, ptr noundef @".objc_selector_o_\0116\010:8"), !GNUObjCMessageSend !15
  call void @t_use(ptr noundef %9)
  ret void
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zaamo,+zalrsc,+zca,+zcd,+zicsr,+zmmul,-b,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-xsfmclic,-experimental-xsfsclic,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-h,-q,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shlcofideleg,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcntrpmf,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xandesbfhcvt,-xandesperf,-xandesvbfhcvt,-xandesvdot,-xandesvpackfph,-xandesvsintload,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscbop,-xmipscmov,-xmipslsp,-xsfcease,-xsfmm128t,-xsfmm16t,-xsfmm32a16f,-xsfmm32a32f,-xsfmm32a8f,-xsfmm32a8i,-xsfmm32t,-xsfmm64a64f,-xsfmm64t,-xsfmmbase,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccamoc,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv64" "target-features"="+64bit,+a,+c,+d,+f,+m,+relax,+zaamo,+zalrsc,+zca,+zcd,+zicsr,+zmmul,-b,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-xsfmclic,-experimental-xsfsclic,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-h,-q,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shlcofideleg,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcntrpmf,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xandesbfhcvt,-xandesperf,-xandesvbfhcvt,-xandesvdot,-xandesvpackfph,-xandesvsintload,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscbop,-xmipscmov,-xmipslsp,-xsfcease,-xsfmm128t,-xsfmm16t,-xsfmm32a16f,-xsfmm32a32f,-xsfmm32a8f,-xsfmm32a8i,-xsfmm32t,-xsfmm64a64f,-xsfmm64t,-xsfmmbase,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccamoc,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { memory(read) }

!llvm.module.flags = !{!0, !1, !2, !4, !5, !6, !7, !8}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"target-abi", !"lp64d"}
!2 = !{i32 6, !"riscv-isa", !3}
!3 = !{!"rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 7, !"frame-pointer", i32 2}
!8 = !{i32 8, !"SmallDataLimit", i32 0}
!9 = !{!"v", !"", i1 false}
!10 = !{!"i", !"", i1 false}
!11 = !{!"ll", !"", i1 false}
!12 = !{!"f", !"", i1 false}
!13 = !{!"d", !"", i1 false}
!14 = !{!"ld", !"", i1 false}
!15 = !{!"o", !"", i1 false}
!16 = !{!"small", !"", i1 false}
!17 = !{!"big", !"", i1 false}
!18 = !{!"add:to:", !"", i1 false}
!19 = !{!"mix:short:float:ptr:", !"", i1 false}
!20 = !{!"log:", !"", i1 false}
!21 = !{!"make", !"Foo", i1 true}
