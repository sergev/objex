target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Point = type { double, double }
%struct.Tiny = type { [3 x i8] }

$.objcv2_load_function = comdat any

$.objc_sel_name_classProp = comdat any

$".objc_sel_types_i16\010:8" = comdat any

$".objc_selector_classProp_i16\010:8" = comdat any

$".objc_sel_name_setClassProp:" = comdat any

$".objc_sel_types_v20\010:8i16" = comdat any

$".objc_selector_setClassProp:_v20\010:8i16" = comdat any

$.objc_sel_name_atomicInt = comdat any

$".objc_selector_atomicInt_i16\010:8" = comdat any

$".objc_sel_name_setAtomicInt:" = comdat any

$".objc_selector_setAtomicInt:_v20\010:8i16" = comdat any

$.objc_sel_name_nonatomicInt = comdat any

$".objc_selector_nonatomicInt_i16\010:8" = comdat any

$".objc_sel_name_setNonatomicInt:" = comdat any

$".objc_selector_setNonatomicInt:_v20\010:8i16" = comdat any

$.objc_sel_name_atomicStrong = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_atomicStrong_\0116\010:8" = comdat any

$".objc_sel_name_setAtomicStrong:" = comdat any

$".objc_sel_types_v24\010:8\0116" = comdat any

$".objc_selector_setAtomicStrong:_v24\010:8\0116" = comdat any

$.objc_sel_name_nonatomicStrong = comdat any

$".objc_selector_nonatomicStrong_\0116\010:8" = comdat any

$".objc_sel_name_setNonatomicStrong:" = comdat any

$".objc_selector_setNonatomicStrong:_v24\010:8\0116" = comdat any

$.objc_sel_name_atomicCopy = comdat any

$".objc_selector_atomicCopy_\0116\010:8" = comdat any

$".objc_sel_name_setAtomicCopy:" = comdat any

$".objc_selector_setAtomicCopy:_v24\010:8\0116" = comdat any

$.objc_sel_name_nonatomicCopy = comdat any

$".objc_selector_nonatomicCopy_\0116\010:8" = comdat any

$".objc_sel_name_setNonatomicCopy:" = comdat any

$".objc_selector_setNonatomicCopy:_v24\010:8\0116" = comdat any

$.objc_sel_name_atomicWeak = comdat any

$".objc_selector_atomicWeak_\0116\010:8" = comdat any

$".objc_sel_name_setAtomicWeak:" = comdat any

$".objc_selector_setAtomicWeak:_v24\010:8\0116" = comdat any

$.objc_sel_name_nonatomicWeak = comdat any

$".objc_selector_nonatomicWeak_\0116\010:8" = comdat any

$".objc_sel_name_setNonatomicWeak:" = comdat any

$".objc_selector_setNonatomicWeak:_v24\010:8\0116" = comdat any

$.objc_sel_name_atomicRetain = comdat any

$".objc_selector_atomicRetain_\0116\010:8" = comdat any

$".objc_sel_name_setAtomicRetain:" = comdat any

$".objc_selector_setAtomicRetain:_v24\010:8\0116" = comdat any

$.objc_sel_name_assignObj = comdat any

$".objc_selector_assignObj_\0116\010:8" = comdat any

$".objc_sel_name_setAssignObj:" = comdat any

$".objc_selector_setAssignObj:_v24\010:8\0116" = comdat any

$.objc_sel_name_unsafeObj = comdat any

$".objc_selector_unsafeObj_\0116\010:8" = comdat any

$".objc_sel_name_setUnsafeObj:" = comdat any

$".objc_selector_setUnsafeObj:_v24\010:8\0116" = comdat any

$.objc_sel_name_readOnly = comdat any

$".objc_selector_readOnly_\0116\010:8" = comdat any

$.objc_sel_name_atomicPoint = comdat any

$".objc_sel_types_{?=dd}16\010:8" = comdat any

$".objc_selector_atomicPoint_{?=dd}16\010:8" = comdat any

$".objc_sel_name_setAtomicPoint:" = comdat any

$".objc_sel_types_v32\010:8{?=dd}16" = comdat any

$".objc_selector_setAtomicPoint:_v32\010:8{?=dd}16" = comdat any

$.objc_sel_name_nonatomicPoint = comdat any

$".objc_selector_nonatomicPoint_{?=dd}16\010:8" = comdat any

$".objc_sel_name_setNonatomicPoint:" = comdat any

$".objc_selector_setNonatomicPoint:_v32\010:8{?=dd}16" = comdat any

$.objc_sel_name_atomicTiny = comdat any

$".objc_sel_types_{?=[3C]}16\010:8" = comdat any

$".objc_selector_atomicTiny_{?=[3C]}16\010:8" = comdat any

$".objc_sel_name_setAtomicTiny:" = comdat any

$".objc_sel_types_v19\010:8{?=[3C]}16" = comdat any

$".objc_selector_setAtomicTiny:_v19\010:8{?=[3C]}16" = comdat any

$.objc_sel_name_atomicDouble = comdat any

$".objc_sel_types_d16\010:8" = comdat any

$".objc_selector_atomicDouble_d16\010:8" = comdat any

$".objc_sel_name_setAtomicDouble:" = comdat any

$".objc_sel_types_v24\010:8d16" = comdat any

$".objc_selector_setAtomicDouble:_v24\010:8d16" = comdat any

$.objc_sel_name_isOn = comdat any

$".objc_sel_types_B16\010:8" = comdat any

$".objc_selector_isOn_B16\010:8" = comdat any

$".objc_sel_name_turn:" = comdat any

$".objc_sel_types_v20\010:8B16" = comdat any

$".objc_selector_turn:_v20\010:8B16" = comdat any

$.objc_sel_name_.cxx_destruct = comdat any

$".objc_sel_types_v16\010:8" = comdat any

$".objc_selector_.cxx_destruct_v16\010:8" = comdat any

$.objc_sel_name_dynamicProp = comdat any

$".objc_selector_dynamicProp_\0116\010:8" = comdat any

$".objc_sel_name_setDynamicProp:" = comdat any

$".objc_selector_setDynamicProp:_v24\010:8\0116" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@__objc_ivar_offset_Props._renamed.i = hidden global i32 4
@__objc_ivar_offset_Props._nonatomicInt.i = hidden global i32 8
@"__objc_ivar_offset_Props._atomicStrong.\01" = hidden global i32 16
@"__objc_ivar_offset_Props._nonatomicStrong.\01" = hidden global i32 24
@"__objc_ivar_offset_Props._atomicCopy.\01" = hidden global i32 32
@"__objc_ivar_offset_Props._nonatomicCopy.\01" = hidden global i32 40
@"__objc_ivar_offset_Props._atomicWeak.\01" = hidden global i32 48
@"__objc_ivar_offset_Props._nonatomicWeak.\01" = hidden global i32 56
@"__objc_ivar_offset_Props._atomicRetain.\01" = hidden global i32 64
@"__objc_ivar_offset_Props._assignObj.\01" = hidden global i32 72
@"__objc_ivar_offset_Props._unsafeObj.\01" = hidden global i32 80
@"__objc_ivar_offset_Props._readOnly.\01" = hidden global i32 88
@"__objc_ivar_offset_Props._atomicPoint.{?=dd}" = hidden global i32 104
@"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}" = hidden global i32 120
@"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}" = hidden global i32 1
@__objc_ivar_offset_Props._atomicDouble.d = hidden global i32 96
@__objc_ivar_offset_Props._on.B = hidden global i32 0
@0 = private unnamed_addr constant [6 x i8] c"Props\00", align 1
@.objc_sel_name_classProp = linkonce_odr hidden constant [10 x i8] c"classProp\00", comdat
@".objc_sel_types_i16\010:8" = linkonce_odr hidden constant [8 x i8] c"i16@0:8\00", comdat
@".objc_selector_classProp_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_classProp, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@1 = private unnamed_addr constant [8 x i8] c"i16@0:8\00", align 1
@".objc_sel_name_setClassProp:" = linkonce_odr hidden constant [14 x i8] c"setClassProp:\00", comdat
@".objc_sel_types_v20\010:8i16" = linkonce_odr hidden constant [11 x i8] c"v20@0:8i16\00", comdat
@".objc_selector_setClassProp:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setClassProp:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@2 = private unnamed_addr constant [11 x i8] c"v20@0:8i16\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [2 x { ptr, ptr, ptr }] } { ptr null, i32 2, i64 24, [2 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_c_Props__classProp, ptr @".objc_selector_classProp_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_c_Props__setClassProp_, ptr @".objc_selector_setClassProp:_v20\010:8i16", ptr @2 }] }, align 8
@3 = private unnamed_addr constant [10 x i8] c"classProp\00", align 1
@4 = private unnamed_addr constant [3 x i8] c"Ti\00", align 1
@5 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @3, ptr @4, ptr @5, ptr @".objc_selector_classProp_i16\010:8", ptr @".objc_selector_setClassProp:_v20\010:8i16" }] }, align 8
@._OBJC_METACLASS_Props = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr @.objc_property_list }, align 8
@._OBJC_CLASS_Object = external global ptr
@6 = private unnamed_addr constant [4 x i8] c"_on\00", align 1
@7 = private unnamed_addr constant [2 x i8] c"B\00", align 1
@8 = private unnamed_addr constant [12 x i8] c"_atomicTiny\00", align 1
@9 = private unnamed_addr constant [9 x i8] c"{?=[3C]}\00", align 1
@10 = private unnamed_addr constant [9 x i8] c"_renamed\00", align 1
@11 = private unnamed_addr constant [14 x i8] c"_nonatomicInt\00", align 1
@12 = private unnamed_addr constant [14 x i8] c"_atomicStrong\00", align 1
@13 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@14 = private unnamed_addr constant [17 x i8] c"_nonatomicStrong\00", align 1
@15 = private unnamed_addr constant [12 x i8] c"_atomicCopy\00", align 1
@16 = private unnamed_addr constant [15 x i8] c"_nonatomicCopy\00", align 1
@17 = private unnamed_addr constant [12 x i8] c"_atomicWeak\00", align 1
@18 = private unnamed_addr constant [15 x i8] c"_nonatomicWeak\00", align 1
@19 = private unnamed_addr constant [14 x i8] c"_atomicRetain\00", align 1
@20 = private unnamed_addr constant [11 x i8] c"_assignObj\00", align 1
@21 = private unnamed_addr constant [11 x i8] c"_unsafeObj\00", align 1
@22 = private unnamed_addr constant [10 x i8] c"_readOnly\00", align 1
@23 = private unnamed_addr constant [14 x i8] c"_atomicDouble\00", align 1
@24 = private unnamed_addr constant [2 x i8] c"d\00", align 1
@25 = private unnamed_addr constant [13 x i8] c"_atomicPoint\00", align 1
@26 = private unnamed_addr constant [7 x i8] c"{?=dd}\00", align 1
@27 = private unnamed_addr constant [16 x i8] c"_nonatomicPoint\00", align 1
@.objc_ivar_list = private global { i32, i64, [17 x { ptr, ptr, ptr, i32, i32 }] } { i32 17, i64 32, [17 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @6, ptr @7, ptr @__objc_ivar_offset_Props._on.B, i32 1, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @8, ptr @9, ptr @"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}", i32 3, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @10, ptr @5, ptr @__objc_ivar_offset_Props._renamed.i, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @11, ptr @5, ptr @__objc_ivar_offset_Props._nonatomicInt.i, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @12, ptr @13, ptr @"__objc_ivar_offset_Props._atomicStrong.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @14, ptr @13, ptr @"__objc_ivar_offset_Props._nonatomicStrong.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @15, ptr @13, ptr @"__objc_ivar_offset_Props._atomicCopy.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @16, ptr @13, ptr @"__objc_ivar_offset_Props._nonatomicCopy.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @17, ptr @13, ptr @"__objc_ivar_offset_Props._atomicWeak.\01", i32 8, i32 30 }, { ptr, ptr, ptr, i32, i32 } { ptr @18, ptr @13, ptr @"__objc_ivar_offset_Props._nonatomicWeak.\01", i32 8, i32 30 }, { ptr, ptr, ptr, i32, i32 } { ptr @19, ptr @13, ptr @"__objc_ivar_offset_Props._atomicRetain.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @20, ptr @13, ptr @"__objc_ivar_offset_Props._assignObj.\01", i32 8, i32 31 }, { ptr, ptr, ptr, i32, i32 } { ptr @21, ptr @13, ptr @"__objc_ivar_offset_Props._unsafeObj.\01", i32 8, i32 31 }, { ptr, ptr, ptr, i32, i32 } { ptr @22, ptr @13, ptr @"__objc_ivar_offset_Props._readOnly.\01", i32 8, i32 29 }, { ptr, ptr, ptr, i32, i32 } { ptr @23, ptr @24, ptr @__objc_ivar_offset_Props._atomicDouble.d, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @25, ptr @26, ptr @"__objc_ivar_offset_Props._atomicPoint.{?=dd}", i32 16, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @27, ptr @26, ptr @"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}", i32 16, i32 28 }] }, align 8
@.objc_sel_name_atomicInt = linkonce_odr hidden constant [10 x i8] c"atomicInt\00", comdat
@".objc_selector_atomicInt_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicInt, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setAtomicInt:" = linkonce_odr hidden constant [14 x i8] c"setAtomicInt:\00", comdat
@".objc_selector_setAtomicInt:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicInt:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_nonatomicInt = linkonce_odr hidden constant [13 x i8] c"nonatomicInt\00", comdat
@".objc_selector_nonatomicInt_i16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_nonatomicInt, ptr @".objc_sel_types_i16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setNonatomicInt:" = linkonce_odr hidden constant [17 x i8] c"setNonatomicInt:\00", comdat
@".objc_selector_setNonatomicInt:_v20\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setNonatomicInt:", ptr @".objc_sel_types_v20\010:8i16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicStrong = linkonce_odr hidden constant [13 x i8] c"atomicStrong\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_atomicStrong_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicStrong, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@28 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@".objc_sel_name_setAtomicStrong:" = linkonce_odr hidden constant [17 x i8] c"setAtomicStrong:\00", comdat
@".objc_sel_types_v24\010:8\0116" = linkonce_odr hidden constant [11 x i8] c"v24@0:8@16\00", comdat
@".objc_selector_setAtomicStrong:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicStrong:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@29 = private unnamed_addr constant [11 x i8] c"v24@0:8@16\00", align 1
@.objc_sel_name_nonatomicStrong = linkonce_odr hidden constant [16 x i8] c"nonatomicStrong\00", comdat
@".objc_selector_nonatomicStrong_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_nonatomicStrong, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setNonatomicStrong:" = linkonce_odr hidden constant [20 x i8] c"setNonatomicStrong:\00", comdat
@".objc_selector_setNonatomicStrong:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setNonatomicStrong:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicCopy = linkonce_odr hidden constant [11 x i8] c"atomicCopy\00", comdat
@".objc_selector_atomicCopy_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicCopy, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setAtomicCopy:" = linkonce_odr hidden constant [15 x i8] c"setAtomicCopy:\00", comdat
@".objc_selector_setAtomicCopy:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicCopy:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_nonatomicCopy = linkonce_odr hidden constant [14 x i8] c"nonatomicCopy\00", comdat
@".objc_selector_nonatomicCopy_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_nonatomicCopy, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setNonatomicCopy:" = linkonce_odr hidden constant [18 x i8] c"setNonatomicCopy:\00", comdat
@".objc_selector_setNonatomicCopy:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setNonatomicCopy:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicWeak = linkonce_odr hidden constant [11 x i8] c"atomicWeak\00", comdat
@".objc_selector_atomicWeak_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicWeak, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setAtomicWeak:" = linkonce_odr hidden constant [15 x i8] c"setAtomicWeak:\00", comdat
@".objc_selector_setAtomicWeak:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicWeak:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_nonatomicWeak = linkonce_odr hidden constant [14 x i8] c"nonatomicWeak\00", comdat
@".objc_selector_nonatomicWeak_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_nonatomicWeak, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setNonatomicWeak:" = linkonce_odr hidden constant [18 x i8] c"setNonatomicWeak:\00", comdat
@".objc_selector_setNonatomicWeak:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setNonatomicWeak:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicRetain = linkonce_odr hidden constant [13 x i8] c"atomicRetain\00", comdat
@".objc_selector_atomicRetain_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicRetain, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setAtomicRetain:" = linkonce_odr hidden constant [17 x i8] c"setAtomicRetain:\00", comdat
@".objc_selector_setAtomicRetain:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicRetain:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_assignObj = linkonce_odr hidden constant [10 x i8] c"assignObj\00", comdat
@".objc_selector_assignObj_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_assignObj, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setAssignObj:" = linkonce_odr hidden constant [14 x i8] c"setAssignObj:\00", comdat
@".objc_selector_setAssignObj:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAssignObj:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_unsafeObj = linkonce_odr hidden constant [10 x i8] c"unsafeObj\00", comdat
@".objc_selector_unsafeObj_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_unsafeObj, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setUnsafeObj:" = linkonce_odr hidden constant [14 x i8] c"setUnsafeObj:\00", comdat
@".objc_selector_setUnsafeObj:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setUnsafeObj:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_readOnly = linkonce_odr hidden constant [9 x i8] c"readOnly\00", comdat
@".objc_selector_readOnly_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_readOnly, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicPoint = linkonce_odr hidden constant [12 x i8] c"atomicPoint\00", comdat
@".objc_sel_types_{?=dd}16\010:8" = linkonce_odr hidden constant [13 x i8] c"{?=dd}16@0:8\00", comdat
@".objc_selector_atomicPoint_{?=dd}16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicPoint, ptr @".objc_sel_types_{?=dd}16\010:8" }, section "__objc_selectors", comdat, align 8
@30 = private unnamed_addr constant [13 x i8] c"{?=dd}16@0:8\00", align 1
@".objc_sel_name_setAtomicPoint:" = linkonce_odr hidden constant [16 x i8] c"setAtomicPoint:\00", comdat
@".objc_sel_types_v32\010:8{?=dd}16" = linkonce_odr hidden constant [16 x i8] c"v32@0:8{?=dd}16\00", comdat
@".objc_selector_setAtomicPoint:_v32\010:8{?=dd}16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicPoint:", ptr @".objc_sel_types_v32\010:8{?=dd}16" }, section "__objc_selectors", comdat, align 8
@31 = private unnamed_addr constant [16 x i8] c"v32@0:8{?=dd}16\00", align 1
@.objc_sel_name_nonatomicPoint = linkonce_odr hidden constant [15 x i8] c"nonatomicPoint\00", comdat
@".objc_selector_nonatomicPoint_{?=dd}16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_nonatomicPoint, ptr @".objc_sel_types_{?=dd}16\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setNonatomicPoint:" = linkonce_odr hidden constant [19 x i8] c"setNonatomicPoint:\00", comdat
@".objc_selector_setNonatomicPoint:_v32\010:8{?=dd}16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setNonatomicPoint:", ptr @".objc_sel_types_v32\010:8{?=dd}16" }, section "__objc_selectors", comdat, align 8
@.objc_sel_name_atomicTiny = linkonce_odr hidden constant [11 x i8] c"atomicTiny\00", comdat
@".objc_sel_types_{?=[3C]}16\010:8" = linkonce_odr hidden constant [15 x i8] c"{?=[3C]}16@0:8\00", comdat
@".objc_selector_atomicTiny_{?=[3C]}16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicTiny, ptr @".objc_sel_types_{?=[3C]}16\010:8" }, section "__objc_selectors", comdat, align 8
@32 = private unnamed_addr constant [15 x i8] c"{?=[3C]}16@0:8\00", align 1
@".objc_sel_name_setAtomicTiny:" = linkonce_odr hidden constant [15 x i8] c"setAtomicTiny:\00", comdat
@".objc_sel_types_v19\010:8{?=[3C]}16" = linkonce_odr hidden constant [18 x i8] c"v19@0:8{?=[3C]}16\00", comdat
@".objc_selector_setAtomicTiny:_v19\010:8{?=[3C]}16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicTiny:", ptr @".objc_sel_types_v19\010:8{?=[3C]}16" }, section "__objc_selectors", comdat, align 8
@33 = private unnamed_addr constant [18 x i8] c"v19@0:8{?=[3C]}16\00", align 1
@.objc_sel_name_atomicDouble = linkonce_odr hidden constant [13 x i8] c"atomicDouble\00", comdat
@".objc_sel_types_d16\010:8" = linkonce_odr hidden constant [8 x i8] c"d16@0:8\00", comdat
@".objc_selector_atomicDouble_d16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_atomicDouble, ptr @".objc_sel_types_d16\010:8" }, section "__objc_selectors", comdat, align 8
@34 = private unnamed_addr constant [8 x i8] c"d16@0:8\00", align 1
@".objc_sel_name_setAtomicDouble:" = linkonce_odr hidden constant [17 x i8] c"setAtomicDouble:\00", comdat
@".objc_sel_types_v24\010:8d16" = linkonce_odr hidden constant [11 x i8] c"v24@0:8d16\00", comdat
@".objc_selector_setAtomicDouble:_v24\010:8d16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setAtomicDouble:", ptr @".objc_sel_types_v24\010:8d16" }, section "__objc_selectors", comdat, align 8
@35 = private unnamed_addr constant [11 x i8] c"v24@0:8d16\00", align 1
@.objc_sel_name_isOn = linkonce_odr hidden constant [5 x i8] c"isOn\00", comdat
@".objc_sel_types_B16\010:8" = linkonce_odr hidden constant [8 x i8] c"B16@0:8\00", comdat
@".objc_selector_isOn_B16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_isOn, ptr @".objc_sel_types_B16\010:8" }, section "__objc_selectors", comdat, align 8
@36 = private unnamed_addr constant [8 x i8] c"B16@0:8\00", align 1
@".objc_sel_name_turn:" = linkonce_odr hidden constant [6 x i8] c"turn:\00", comdat
@".objc_sel_types_v20\010:8B16" = linkonce_odr hidden constant [11 x i8] c"v20@0:8B16\00", comdat
@".objc_selector_turn:_v20\010:8B16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_turn:", ptr @".objc_sel_types_v20\010:8B16" }, section "__objc_selectors", comdat, align 8
@37 = private unnamed_addr constant [11 x i8] c"v20@0:8B16\00", align 1
@.objc_sel_name_.cxx_destruct = linkonce_odr hidden constant [14 x i8] c".cxx_destruct\00", comdat
@".objc_sel_types_v16\010:8" = linkonce_odr hidden constant [8 x i8] c"v16@0:8\00", comdat
@".objc_selector_.cxx_destruct_v16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_.cxx_destruct, ptr @".objc_sel_types_v16\010:8" }, section "__objc_selectors", comdat, align 8
@38 = private unnamed_addr constant [8 x i8] c"v16@0:8\00", align 1
@.objc_method_list.1 = internal global { ptr, i32, i64, [34 x { ptr, ptr, ptr }] } { ptr null, i32 34, i64 24, [34 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Props__atomicInt, ptr @".objc_selector_atomicInt_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicInt_, ptr @".objc_selector_setAtomicInt:_v20\010:8i16", ptr @2 }, { ptr, ptr, ptr } { ptr @_i_Props__nonatomicInt, ptr @".objc_selector_nonatomicInt_i16\010:8", ptr @1 }, { ptr, ptr, ptr } { ptr @_i_Props__setNonatomicInt_, ptr @".objc_selector_setNonatomicInt:_v20\010:8i16", ptr @2 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicStrong, ptr @".objc_selector_atomicStrong_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicStrong_, ptr @".objc_selector_setAtomicStrong:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__nonatomicStrong, ptr @".objc_selector_nonatomicStrong_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setNonatomicStrong_, ptr @".objc_selector_setNonatomicStrong:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicCopy, ptr @".objc_selector_atomicCopy_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicCopy_, ptr @".objc_selector_setAtomicCopy:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__nonatomicCopy, ptr @".objc_selector_nonatomicCopy_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setNonatomicCopy_, ptr @".objc_selector_setNonatomicCopy:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicWeak, ptr @".objc_selector_atomicWeak_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicWeak_, ptr @".objc_selector_setAtomicWeak:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__nonatomicWeak, ptr @".objc_selector_nonatomicWeak_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setNonatomicWeak_, ptr @".objc_selector_setNonatomicWeak:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicRetain, ptr @".objc_selector_atomicRetain_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicRetain_, ptr @".objc_selector_setAtomicRetain:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__assignObj, ptr @".objc_selector_assignObj_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setAssignObj_, ptr @".objc_selector_setAssignObj:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__unsafeObj, ptr @".objc_selector_unsafeObj_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__setUnsafeObj_, ptr @".objc_selector_setUnsafeObj:_v24\010:8\0116", ptr @29 }, { ptr, ptr, ptr } { ptr @_i_Props__readOnly, ptr @".objc_selector_readOnly_\0116\010:8", ptr @28 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicPoint, ptr @".objc_selector_atomicPoint_{?=dd}16\010:8", ptr @30 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicPoint_, ptr @".objc_selector_setAtomicPoint:_v32\010:8{?=dd}16", ptr @31 }, { ptr, ptr, ptr } { ptr @_i_Props__nonatomicPoint, ptr @".objc_selector_nonatomicPoint_{?=dd}16\010:8", ptr @30 }, { ptr, ptr, ptr } { ptr @_i_Props__setNonatomicPoint_, ptr @".objc_selector_setNonatomicPoint:_v32\010:8{?=dd}16", ptr @31 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicTiny, ptr @".objc_selector_atomicTiny_{?=[3C]}16\010:8", ptr @32 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicTiny_, ptr @".objc_selector_setAtomicTiny:_v19\010:8{?=[3C]}16", ptr @33 }, { ptr, ptr, ptr } { ptr @_i_Props__atomicDouble, ptr @".objc_selector_atomicDouble_d16\010:8", ptr @34 }, { ptr, ptr, ptr } { ptr @_i_Props__setAtomicDouble_, ptr @".objc_selector_setAtomicDouble:_v24\010:8d16", ptr @35 }, { ptr, ptr, ptr } { ptr @_i_Props__isOn, ptr @".objc_selector_isOn_B16\010:8", ptr @36 }, { ptr, ptr, ptr } { ptr @_i_Props__turn_, ptr @".objc_selector_turn:_v20\010:8B16", ptr @37 }, { ptr, ptr, ptr } { ptr @_i_Props__.cxx_destruct, ptr @".objc_selector_.cxx_destruct_v16\010:8", ptr @38 }] }, align 8
@39 = private unnamed_addr constant [10 x i8] c"atomicInt\00", align 1
@40 = private unnamed_addr constant [13 x i8] c"Ti,V_renamed\00", align 1
@41 = private unnamed_addr constant [13 x i8] c"nonatomicInt\00", align 1
@42 = private unnamed_addr constant [20 x i8] c"Ti,N,V_nonatomicInt\00", align 1
@43 = private unnamed_addr constant [13 x i8] c"atomicStrong\00", align 1
@44 = private unnamed_addr constant [20 x i8] c"T@,&,V_atomicStrong\00", align 1
@45 = private unnamed_addr constant [16 x i8] c"nonatomicStrong\00", align 1
@46 = private unnamed_addr constant [25 x i8] c"T@,&,N,V_nonatomicStrong\00", align 1
@47 = private unnamed_addr constant [11 x i8] c"atomicCopy\00", align 1
@48 = private unnamed_addr constant [18 x i8] c"T@,C,V_atomicCopy\00", align 1
@49 = private unnamed_addr constant [14 x i8] c"nonatomicCopy\00", align 1
@50 = private unnamed_addr constant [23 x i8] c"T@,C,N,V_nonatomicCopy\00", align 1
@51 = private unnamed_addr constant [11 x i8] c"atomicWeak\00", align 1
@52 = private unnamed_addr constant [18 x i8] c"T@,W,V_atomicWeak\00", align 1
@53 = private unnamed_addr constant [14 x i8] c"nonatomicWeak\00", align 1
@54 = private unnamed_addr constant [23 x i8] c"T@,W,N,V_nonatomicWeak\00", align 1
@55 = private unnamed_addr constant [13 x i8] c"atomicRetain\00", align 1
@56 = private unnamed_addr constant [20 x i8] c"T@,&,V_atomicRetain\00", align 1
@57 = private unnamed_addr constant [10 x i8] c"assignObj\00", align 1
@58 = private unnamed_addr constant [15 x i8] c"T@,V_assignObj\00", align 1
@59 = private unnamed_addr constant [10 x i8] c"unsafeObj\00", align 1
@60 = private unnamed_addr constant [15 x i8] c"T@,V_unsafeObj\00", align 1
@61 = private unnamed_addr constant [9 x i8] c"readOnly\00", align 1
@62 = private unnamed_addr constant [16 x i8] c"T@,R,V_readOnly\00", align 1
@63 = private unnamed_addr constant [12 x i8] c"atomicPoint\00", align 1
@64 = private unnamed_addr constant [22 x i8] c"T{?=dd},V_atomicPoint\00", align 1
@65 = private unnamed_addr constant [15 x i8] c"nonatomicPoint\00", align 1
@66 = private unnamed_addr constant [27 x i8] c"T{?=dd},N,V_nonatomicPoint\00", align 1
@67 = private unnamed_addr constant [11 x i8] c"atomicTiny\00", align 1
@68 = private unnamed_addr constant [23 x i8] c"T{?=[3C]},V_atomicTiny\00", align 1
@69 = private unnamed_addr constant [13 x i8] c"atomicDouble\00", align 1
@70 = private unnamed_addr constant [18 x i8] c"Td,V_atomicDouble\00", align 1
@71 = private unnamed_addr constant [3 x i8] c"on\00", align 1
@72 = private unnamed_addr constant [21 x i8] c"TB,GisOn,Sturn:,V_on\00", align 1
@73 = private unnamed_addr constant [12 x i8] c"dynamicProp\00", align 1
@74 = private unnamed_addr constant [7 x i8] c"T@,&,D\00", align 1
@.objc_sel_name_dynamicProp = linkonce_odr hidden constant [12 x i8] c"dynamicProp\00", comdat
@".objc_selector_dynamicProp_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_dynamicProp, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_setDynamicProp:" = linkonce_odr hidden constant [16 x i8] c"setDynamicProp:\00", comdat
@".objc_selector_setDynamicProp:_v24\010:8\0116" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_setDynamicProp:", ptr @".objc_sel_types_v24\010:8\0116" }, section "__objc_selectors", comdat, align 8
@.objc_property_list.2 = internal global { i32, i32, ptr, [18 x { ptr, ptr, ptr, ptr, ptr }] } { i32 18, i32 40, ptr null, [18 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @39, ptr @40, ptr @5, ptr @".objc_selector_atomicInt_i16\010:8", ptr @".objc_selector_setAtomicInt:_v20\010:8i16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @41, ptr @42, ptr @5, ptr @".objc_selector_nonatomicInt_i16\010:8", ptr @".objc_selector_setNonatomicInt:_v20\010:8i16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @43, ptr @44, ptr @13, ptr @".objc_selector_atomicStrong_\0116\010:8", ptr @".objc_selector_setAtomicStrong:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @45, ptr @46, ptr @13, ptr @".objc_selector_nonatomicStrong_\0116\010:8", ptr @".objc_selector_setNonatomicStrong:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @47, ptr @48, ptr @13, ptr @".objc_selector_atomicCopy_\0116\010:8", ptr @".objc_selector_setAtomicCopy:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @49, ptr @50, ptr @13, ptr @".objc_selector_nonatomicCopy_\0116\010:8", ptr @".objc_selector_setNonatomicCopy:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @51, ptr @52, ptr @13, ptr @".objc_selector_atomicWeak_\0116\010:8", ptr @".objc_selector_setAtomicWeak:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @53, ptr @54, ptr @13, ptr @".objc_selector_nonatomicWeak_\0116\010:8", ptr @".objc_selector_setNonatomicWeak:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @55, ptr @56, ptr @13, ptr @".objc_selector_atomicRetain_\0116\010:8", ptr @".objc_selector_setAtomicRetain:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @57, ptr @58, ptr @13, ptr @".objc_selector_assignObj_\0116\010:8", ptr @".objc_selector_setAssignObj:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @59, ptr @60, ptr @13, ptr @".objc_selector_unsafeObj_\0116\010:8", ptr @".objc_selector_setUnsafeObj:_v24\010:8\0116" }, { ptr, ptr, ptr, ptr, ptr } { ptr @61, ptr @62, ptr @13, ptr @".objc_selector_readOnly_\0116\010:8", ptr null }, { ptr, ptr, ptr, ptr, ptr } { ptr @63, ptr @64, ptr @26, ptr @".objc_selector_atomicPoint_{?=dd}16\010:8", ptr @".objc_selector_setAtomicPoint:_v32\010:8{?=dd}16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @65, ptr @66, ptr @26, ptr @".objc_selector_nonatomicPoint_{?=dd}16\010:8", ptr @".objc_selector_setNonatomicPoint:_v32\010:8{?=dd}16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @67, ptr @68, ptr @9, ptr @".objc_selector_atomicTiny_{?=[3C]}16\010:8", ptr @".objc_selector_setAtomicTiny:_v19\010:8{?=[3C]}16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @69, ptr @70, ptr @24, ptr @".objc_selector_atomicDouble_d16\010:8", ptr @".objc_selector_setAtomicDouble:_v24\010:8d16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @71, ptr @72, ptr @7, ptr @".objc_selector_isOn_B16\010:8", ptr @".objc_selector_turn:_v20\010:8B16" }, { ptr, ptr, ptr, ptr, ptr } { ptr @73, ptr @74, ptr @13, ptr @".objc_selector_dynamicProp_\0116\010:8", ptr @".objc_selector_setDynamicProp:_v24\010:8\0116" }] }, align 8
@._OBJC_CLASS_Props = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Props, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -136, ptr @.objc_ivar_list, ptr @.objc_method_list.1, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr @.objc_property_list.2 }, align 8
@._OBJC_REF_CLASS_Props = global ptr @._OBJC_CLASS_Props, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Props = global ptr @._OBJC_CLASS_Props, section "__objc_classes"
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Props, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal i32 @_c_Props__classProp(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret i32 0
}

; Function Attrs: noinline optnone uwtable
define internal void @_c_Props__setClassProp_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Props__atomicInt(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Props._renamed.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load atomic i32, ptr %8 unordered, align 4
  ret i32 %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicInt_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr @__objc_ivar_offset_Props._renamed.i, align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  %11 = load i32, ptr %6, align 4
  store atomic i32 %11, ptr %10 unordered, align 4
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i32 @_i_Props__nonatomicInt(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Props._nonatomicInt.i, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load i32, ptr %8, align 4
  ret i32 %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setNonatomicInt_(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @__objc_ivar_offset_Props._nonatomicInt.i, align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  store i32 %7, ptr %11, align 4
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__atomicStrong(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._atomicStrong.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = tail call ptr @objc_getProperty(ptr noundef %6, ptr noundef %5, i64 noundef %8, i1 noundef true)
  ret ptr %9
}

declare ptr @objc_getProperty(ptr, ptr, i64, i1)

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicStrong_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._atomicStrong.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = load ptr, ptr %6, align 8
  call void @objc_setProperty_atomic(ptr noundef %8, ptr noundef %7, ptr noundef %11, i64 noundef %10)
  ret void
}

declare void @objc_setProperty_atomic(ptr, ptr, ptr, i64)

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__nonatomicStrong(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicStrong.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load ptr, ptr %8, align 8
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setNonatomicStrong_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicStrong.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  call void @llvm.objc.storeStrong(ptr %11, ptr %7) #1
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.storeStrong(ptr, ptr) #1

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__atomicCopy(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._atomicCopy.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = tail call ptr @objc_getProperty(ptr noundef %6, ptr noundef %5, i64 noundef %8, i1 noundef true)
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicCopy_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._atomicCopy.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = load ptr, ptr %6, align 8
  call void @objc_setProperty_atomic_copy(ptr noundef %8, ptr noundef %7, ptr noundef %11, i64 noundef %10)
  ret void
}

declare void @objc_setProperty_atomic_copy(ptr, ptr, ptr, i64)

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__nonatomicCopy(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicCopy.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load ptr, ptr %8, align 8
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setNonatomicCopy_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicCopy.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = load ptr, ptr %6, align 8
  call void @objc_setProperty_nonatomic_copy(ptr noundef %8, ptr noundef %7, ptr noundef %11, i64 noundef %10)
  ret void
}

declare void @objc_setProperty_nonatomic_copy(ptr, ptr, ptr, i64)

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__atomicWeak(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Props._atomicWeak.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = call ptr @llvm.objc.loadWeakRetained(ptr %8) #1
  %10 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %9) #1
  ret ptr %10
}

; Function Attrs: nounwind
declare ptr @llvm.objc.loadWeakRetained(ptr) #1

; Function Attrs: nounwind
declare ptr @llvm.objc.autoreleaseReturnValue(ptr returned) #1

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicWeak_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._atomicWeak.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  %12 = call ptr @llvm.objc.storeWeak(ptr %11, ptr %7) #1
  ret void
}

; Function Attrs: nounwind
declare ptr @llvm.objc.storeWeak(ptr, ptr) #1

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__nonatomicWeak(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicWeak.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = call ptr @llvm.objc.loadWeakRetained(ptr %8) #1
  %10 = tail call ptr @llvm.objc.autoreleaseReturnValue(ptr %9) #1
  ret ptr %10
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setNonatomicWeak_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicWeak.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  %12 = call ptr @llvm.objc.storeWeak(ptr %11, ptr %7) #1
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__atomicRetain(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._atomicRetain.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = tail call ptr @objc_getProperty(ptr noundef %6, ptr noundef %5, i64 noundef %8, i1 noundef true)
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicRetain_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @"__objc_ivar_offset_Props._atomicRetain.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = load ptr, ptr %6, align 8
  call void @objc_setProperty_atomic(ptr noundef %8, ptr noundef %7, ptr noundef %11, i64 noundef %10)
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__assignObj(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._assignObj.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  %10 = load atomic i64, ptr %9 unordered, align 8
  store i64 %10, ptr %3, align 8
  %11 = load ptr, ptr %3, align 8
  ret ptr %11
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAssignObj_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr @"__objc_ivar_offset_Props._assignObj.\01", align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  %11 = load i64, ptr %6, align 8
  store atomic i64 %11, ptr %10 unordered, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__unsafeObj(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._unsafeObj.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  %10 = load atomic i64, ptr %9 unordered, align 8
  store i64 %10, ptr %3, align 8
  %11 = load ptr, ptr %3, align 8
  ret ptr %11
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setUnsafeObj_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr @"__objc_ivar_offset_Props._unsafeObj.\01", align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  %11 = load i64, ptr %6, align 8
  store atomic i64 %11, ptr %10 unordered, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Props__readOnly(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._readOnly.\01", align 4
  %8 = zext i32 %7 to i64
  %9 = tail call ptr @objc_getProperty(ptr noundef %6, ptr noundef %5, i64 noundef %8, i1 noundef true)
  ret ptr %9
}

; Function Attrs: noinline optnone uwtable
define internal %struct.Point @_i_Props__atomicPoint(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.Point, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._atomicPoint.{?=dd}", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  call void @objc_getPropertyStruct(ptr noundef %3, ptr noundef %9, i64 noundef 16, i1 noundef true, i1 noundef false)
  %10 = load %struct.Point, ptr %3, align 8
  ret %struct.Point %10
}

declare void @objc_getPropertyStruct(ptr, ptr, i64, i1, i1)

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicPoint_(ptr noundef %0, ptr noundef %1, [2 x double] alignstack(8) %2) #0 {
  %4 = alloca %struct.Point, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store [2 x double] %2, ptr %4, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load i32, ptr @"__objc_ivar_offset_Props._atomicPoint.{?=dd}", align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  call void @objc_setPropertyStruct(ptr noundef %10, ptr noundef %4, i64 noundef 16, i1 noundef true, i1 noundef false)
  ret void
}

declare void @objc_setPropertyStruct(ptr, ptr, i64, i1, i1)

; Function Attrs: noinline optnone uwtable
define internal %struct.Point @_i_Props__nonatomicPoint(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.Point, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}", align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %3, ptr align 8 %9, i64 16, i1 false)
  %10 = load %struct.Point, ptr %3, align 8
  ret %struct.Point %10
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setNonatomicPoint_(ptr noundef %0, ptr noundef %1, [2 x double] alignstack(8) %2) #0 {
  %4 = alloca %struct.Point, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store [2 x double] %2, ptr %4, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}", align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %10, ptr align 8 %4, i64 16, i1 false)
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i24 @_i_Props__atomicTiny(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.Tiny, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i24, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr @"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}", align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  call void @objc_getPropertyStruct(ptr noundef %3, ptr noundef %10, i64 noundef 3, i1 noundef true, i1 noundef false)
  %11 = getelementptr inbounds nuw %struct.Tiny, ptr %3, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 1 %11, i64 3, i1 false)
  %12 = load i24, ptr %6, align 4
  ret i24 %12
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicTiny_(ptr noundef %0, ptr noundef %1, i64 %2) #0 {
  %4 = alloca %struct.Tiny, align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = getelementptr inbounds nuw %struct.Tiny, ptr %4, i32 0, i32 0
  %8 = trunc i64 %2 to i24
  store i24 %8, ptr %7, align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load i32, ptr @"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}", align 4
  %11 = zext i32 %10 to i64
  %12 = getelementptr inbounds i8, ptr %9, i64 %11
  call void @objc_setPropertyStruct(ptr noundef %12, ptr noundef %4, i64 noundef 3, i1 noundef true, i1 noundef false)
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal double @_i_Props__atomicDouble(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca double, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = load i32, ptr @__objc_ivar_offset_Props._atomicDouble.d, align 4
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %6, i64 %8
  %10 = load atomic i64, ptr %9 unordered, align 8
  store i64 %10, ptr %3, align 8
  %11 = load double, ptr %3, align 8
  ret double %11
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__setAtomicDouble_(ptr noundef %0, ptr noundef %1, double noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca double, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store double %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i32, ptr @__objc_ivar_offset_Props._atomicDouble.d, align 4
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, ptr %7, i64 %9
  %11 = load i64, ptr %6, align 8
  store atomic i64 %11, ptr %10 unordered, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal i1 @_i_Props__isOn(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @__objc_ivar_offset_Props._on.B, align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  %9 = load atomic i8, ptr %8 unordered, align 1
  %10 = trunc i8 %9 to i1
  ret i1 %10
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__turn_(ptr noundef %0, ptr noundef %1, i1 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %7 = zext i1 %2 to i8
  store i8 %7, ptr %6, align 1
  %8 = load ptr, ptr %4, align 8
  %9 = load i32, ptr @__objc_ivar_offset_Props._on.B, align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %8, i64 %10
  %12 = load i8, ptr %6, align 1
  store atomic i8 %12, ptr %11 unordered, align 1
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Props__.cxx_destruct(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr @"__objc_ivar_offset_Props._readOnly.\01", align 4
  %7 = zext i32 %6 to i64
  %8 = getelementptr inbounds i8, ptr %5, i64 %7
  call void @llvm.objc.storeStrong(ptr %8, ptr null) #1
  %9 = load i32, ptr @"__objc_ivar_offset_Props._atomicRetain.\01", align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds i8, ptr %5, i64 %10
  call void @llvm.objc.storeStrong(ptr %11, ptr null) #1
  %12 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicWeak.\01", align 4
  %13 = zext i32 %12 to i64
  %14 = getelementptr inbounds i8, ptr %5, i64 %13
  call void @llvm.objc.destroyWeak(ptr %14) #1
  %15 = load i32, ptr @"__objc_ivar_offset_Props._atomicWeak.\01", align 4
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds i8, ptr %5, i64 %16
  call void @llvm.objc.destroyWeak(ptr %17) #1
  %18 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicCopy.\01", align 4
  %19 = zext i32 %18 to i64
  %20 = getelementptr inbounds i8, ptr %5, i64 %19
  call void @llvm.objc.storeStrong(ptr %20, ptr null) #1
  %21 = load i32, ptr @"__objc_ivar_offset_Props._atomicCopy.\01", align 4
  %22 = zext i32 %21 to i64
  %23 = getelementptr inbounds i8, ptr %5, i64 %22
  call void @llvm.objc.storeStrong(ptr %23, ptr null) #1
  %24 = load i32, ptr @"__objc_ivar_offset_Props._nonatomicStrong.\01", align 4
  %25 = zext i32 %24 to i64
  %26 = getelementptr inbounds i8, ptr %5, i64 %25
  call void @llvm.objc.storeStrong(ptr %26, ptr null) #1
  %27 = load i32, ptr @"__objc_ivar_offset_Props._atomicStrong.\01", align 4
  %28 = zext i32 %27 to i64
  %29 = getelementptr inbounds i8, ptr %5, i64 %28
  call void @llvm.objc.storeStrong(ptr %29, ptr null) #1
  ret void
}

; Function Attrs: nounwind
declare void @llvm.objc.destroyWeak(ptr) #1

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
