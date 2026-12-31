target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Point = type { double, double }

$.objcv2_load_function = comdat any

$.objc_str_abcdefghi = comdat any

$.objc_str_a_longer_constant_string = comdat any

$".objc_sel_name_numberWithUnsignedChar:" = comdat any

$".objc_sel_types_\0120\010:8C16" = comdat any

$".objc_selector_numberWithUnsignedChar:_\0120\010:8C16" = comdat any

$".objc_sel_name_numberWithInt:" = comdat any

$".objc_sel_types_\0120\010:8i16" = comdat any

$".objc_selector_numberWithInt:_\0120\010:8i16" = comdat any

$".objc_sel_name_numberWithUnsignedInt:" = comdat any

$".objc_sel_types_\0120\010:8I16" = comdat any

$".objc_selector_numberWithUnsignedInt:_\0120\010:8I16" = comdat any

$".objc_sel_name_numberWithLong:" = comdat any

$".objc_sel_types_\0124\010:8q16" = comdat any

$".objc_selector_numberWithLong:_\0124\010:8q16" = comdat any

$".objc_sel_name_numberWithUnsignedLong:" = comdat any

$".objc_sel_types_\0124\010:8Q16" = comdat any

$".objc_selector_numberWithUnsignedLong:_\0124\010:8Q16" = comdat any

$".objc_sel_name_numberWithLongLong:" = comdat any

$".objc_selector_numberWithLongLong:_\0124\010:8q16" = comdat any

$".objc_sel_name_numberWithUnsignedLongLong:" = comdat any

$".objc_selector_numberWithUnsignedLongLong:_\0124\010:8Q16" = comdat any

$".objc_sel_name_numberWithFloat:" = comdat any

$".objc_sel_types_\0120\010:8f16" = comdat any

$".objc_selector_numberWithFloat:_\0120\010:8f16" = comdat any

$".objc_sel_name_numberWithDouble:" = comdat any

$".objc_sel_types_\0124\010:8d16" = comdat any

$".objc_selector_numberWithDouble:_\0124\010:8d16" = comdat any

$".objc_sel_name_numberWithBool:" = comdat any

$".objc_sel_types_\0120\010:8B16" = comdat any

$".objc_selector_numberWithBool:_\0120\010:8B16" = comdat any

$".objc_sel_name_stringWithUTF8String:" = comdat any

$".objc_sel_types_\0124\010:8r*16" = comdat any

$".objc_selector_stringWithUTF8String:_\0124\010:8r*16" = comdat any

$".objc_sel_name_valueWithBytes:objCType:" = comdat any

$".objc_sel_types_\0132\010:8r^v16r*24" = comdat any

$".objc_selector_valueWithBytes:objCType:_\0132\010:8r^v16r*24" = comdat any

$".objc_sel_name_arrayWithObjects:count:" = comdat any

$".objc_sel_types_\0132\010:8r^\0116Q24" = comdat any

$".objc_selector_arrayWithObjects:count:_\0132\010:8r^\0116Q24" = comdat any

$".objc_sel_name_dictionaryWithObjects:forKeys:count:" = comdat any

$".objc_sel_types_\0140\010:8r^\0116r^\0124Q32" = comdat any

$".objc_selector_dictionaryWithObjects:forKeys:count:_\0140\010:8r^\0116r^\0124Q32" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_cls_init_ref = comdat any

$.objc_null_class_ref = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

@._OBJC_CLASS_NSConstantString = external global ptr
@0 = private unnamed_addr constant [10 x i8] c"abcdefghi\00", align 1
@.objc_str_abcdefghi = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } { ptr @._OBJC_CLASS_NSConstantString, i32 0, i32 9, i32 9, i32 0, ptr @0 }, section "__objc_constant_string", comdat, align 8
@1 = private unnamed_addr constant [25 x i8] c"a longer constant string\00", align 1
@.objc_str_a_longer_constant_string = linkonce_odr hidden global { ptr, i32, i32, i32, i32, ptr } { ptr @._OBJC_CLASS_NSConstantString, i32 0, i32 24, i32 24, i32 0, ptr @1 }, section "__objc_constant_string", comdat, align 8
@.str = private unnamed_addr constant [7 x i16] [i16 960, i16 8776, i16 51, i16 46, i16 49, i16 52, i16 0]
@.objc_string = private global { ptr, i32, i32, i32, i32, ptr } { ptr @._OBJC_CLASS_NSConstantString, i32 2, i32 6, i32 12, i32 0, ptr @.str }, section "__objc_constant_string", align 8
@._OBJC_REF_CLASS_NSNumber = external global ptr
@".objc_sel_name_numberWithUnsignedChar:" = linkonce_odr hidden constant [24 x i8] c"numberWithUnsignedChar:\00", comdat
@".objc_sel_types_\0120\010:8C16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8C16\00", comdat
@".objc_selector_numberWithUnsignedChar:_\0120\010:8C16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithUnsignedChar:", ptr @".objc_sel_types_\0120\010:8C16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithInt:" = linkonce_odr hidden constant [15 x i8] c"numberWithInt:\00", comdat
@".objc_sel_types_\0120\010:8i16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8i16\00", comdat
@".objc_selector_numberWithInt:_\0120\010:8i16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithInt:", ptr @".objc_sel_types_\0120\010:8i16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithUnsignedInt:" = linkonce_odr hidden constant [23 x i8] c"numberWithUnsignedInt:\00", comdat
@".objc_sel_types_\0120\010:8I16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8I16\00", comdat
@".objc_selector_numberWithUnsignedInt:_\0120\010:8I16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithUnsignedInt:", ptr @".objc_sel_types_\0120\010:8I16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithLong:" = linkonce_odr hidden constant [16 x i8] c"numberWithLong:\00", comdat
@".objc_sel_types_\0124\010:8q16" = linkonce_odr hidden constant [11 x i8] c"@24@0:8q16\00", comdat
@".objc_selector_numberWithLong:_\0124\010:8q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithLong:", ptr @".objc_sel_types_\0124\010:8q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithUnsignedLong:" = linkonce_odr hidden constant [24 x i8] c"numberWithUnsignedLong:\00", comdat
@".objc_sel_types_\0124\010:8Q16" = linkonce_odr hidden constant [11 x i8] c"@24@0:8Q16\00", comdat
@".objc_selector_numberWithUnsignedLong:_\0124\010:8Q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithUnsignedLong:", ptr @".objc_sel_types_\0124\010:8Q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithLongLong:" = linkonce_odr hidden constant [20 x i8] c"numberWithLongLong:\00", comdat
@".objc_selector_numberWithLongLong:_\0124\010:8q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithLongLong:", ptr @".objc_sel_types_\0124\010:8q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithUnsignedLongLong:" = linkonce_odr hidden constant [28 x i8] c"numberWithUnsignedLongLong:\00", comdat
@".objc_selector_numberWithUnsignedLongLong:_\0124\010:8Q16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithUnsignedLongLong:", ptr @".objc_sel_types_\0124\010:8Q16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithFloat:" = linkonce_odr hidden constant [17 x i8] c"numberWithFloat:\00", comdat
@".objc_sel_types_\0120\010:8f16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8f16\00", comdat
@".objc_selector_numberWithFloat:_\0120\010:8f16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithFloat:", ptr @".objc_sel_types_\0120\010:8f16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithDouble:" = linkonce_odr hidden constant [18 x i8] c"numberWithDouble:\00", comdat
@".objc_sel_types_\0124\010:8d16" = linkonce_odr hidden constant [11 x i8] c"@24@0:8d16\00", comdat
@".objc_selector_numberWithDouble:_\0124\010:8d16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithDouble:", ptr @".objc_sel_types_\0124\010:8d16" }, section "__objc_selectors", comdat, align 8
@".objc_sel_name_numberWithBool:" = linkonce_odr hidden constant [16 x i8] c"numberWithBool:\00", comdat
@".objc_sel_types_\0120\010:8B16" = linkonce_odr hidden constant [11 x i8] c"@20@0:8B16\00", comdat
@".objc_selector_numberWithBool:_\0120\010:8B16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_numberWithBool:", ptr @".objc_sel_types_\0120\010:8B16" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_NSString = external global ptr
@".objc_sel_name_stringWithUTF8String:" = linkonce_odr hidden constant [22 x i8] c"stringWithUTF8String:\00", comdat
@".objc_sel_types_\0124\010:8r*16" = linkonce_odr hidden constant [12 x i8] c"@24@0:8r*16\00", comdat
@".objc_selector_stringWithUTF8String:_\0124\010:8r*16" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_stringWithUTF8String:", ptr @".objc_sel_types_\0124\010:8r*16" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_NSValue = external global ptr
@.str.1 = private unnamed_addr constant [7 x i8] c"{?=dd}\00", align 1
@".objc_sel_name_valueWithBytes:objCType:" = linkonce_odr hidden constant [25 x i8] c"valueWithBytes:objCType:\00", comdat
@".objc_sel_types_\0132\010:8r^v16r*24" = linkonce_odr hidden constant [17 x i8] c"@32@0:8r^v16r*24\00", comdat
@".objc_selector_valueWithBytes:objCType:_\0132\010:8r^v16r*24" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_valueWithBytes:objCType:", ptr @".objc_sel_types_\0132\010:8r^v16r*24" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_NSArray = external global ptr
@".objc_sel_name_arrayWithObjects:count:" = linkonce_odr hidden constant [24 x i8] c"arrayWithObjects:count:\00", comdat
@".objc_sel_types_\0132\010:8r^\0116Q24" = linkonce_odr hidden constant [16 x i8] c"@32@0:8r^@16Q24\00", comdat
@".objc_selector_arrayWithObjects:count:_\0132\010:8r^\0116Q24" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_arrayWithObjects:count:", ptr @".objc_sel_types_\0132\010:8r^\0116Q24" }, section "__objc_selectors", comdat, align 8
@._OBJC_REF_CLASS_NSDictionary = external global ptr
@".objc_sel_name_dictionaryWithObjects:forKeys:count:" = linkonce_odr hidden constant [37 x i8] c"dictionaryWithObjects:forKeys:count:\00", comdat
@".objc_sel_types_\0140\010:8r^\0116r^\0124Q32" = linkonce_odr hidden constant [21 x i8] c"@40@0:8r^@16r^@24Q32\00", comdat
@".objc_selector_dictionaryWithObjects:forKeys:count:_\0140\010:8r^\0116r^\0124Q32" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_dictionaryWithObjects:forKeys:count:", ptr @".objc_sel_types_\0140\010:8r^\0116r^\0124Q32" }, section "__objc_selectors", comdat, align 8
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
@llvm.used = appending global [8 x ptr] [ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_cls_init_ref, ptr @.objc_null_class_ref, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_short() #0 {
  ret ptr inttoptr (i64 -3340545023602065388 to ptr)
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_eight() #0 {
  ret ptr inttoptr (i64 -4356354899668899772 to ptr)
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_nine() #0 {
  ret ptr @.objc_str_abcdefghi
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_long() #0 {
  ret ptr @.objc_str_a_longer_constant_string
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_utf() #0 {
  ret ptr @.objc_string
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @t_same() #0 {
  ret ptr @.objc_str_a_longer_constant_string
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_numbers() #1 {
  %1 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %2 = call ptr @objc_msgSend(ptr noundef %1, ptr noundef @".objc_selector_numberWithUnsignedChar:_\0120\010:8C16", i8 noundef 99), !GNUObjCMessageSend !5
  call void @t_use(ptr noundef %2)
  %3 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %4 = call ptr @objc_msgSend(ptr noundef %3, ptr noundef @".objc_selector_numberWithInt:_\0120\010:8i16", i32 noundef 42), !GNUObjCMessageSend !6
  call void @t_use(ptr noundef %4)
  %5 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %6 = call ptr @objc_msgSend(ptr noundef %5, ptr noundef @".objc_selector_numberWithUnsignedInt:_\0120\010:8I16", i32 noundef 42), !GNUObjCMessageSend !7
  call void @t_use(ptr noundef %6)
  %7 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %8 = call ptr @objc_msgSend(ptr noundef %7, ptr noundef @".objc_selector_numberWithLong:_\0124\010:8q16", i64 noundef 42), !GNUObjCMessageSend !8
  call void @t_use(ptr noundef %8)
  %9 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %10 = call ptr @objc_msgSend(ptr noundef %9, ptr noundef @".objc_selector_numberWithUnsignedLong:_\0124\010:8Q16", i64 noundef 42), !GNUObjCMessageSend !9
  call void @t_use(ptr noundef %10)
  %11 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %12 = call ptr @objc_msgSend(ptr noundef %11, ptr noundef @".objc_selector_numberWithLongLong:_\0124\010:8q16", i64 noundef 42), !GNUObjCMessageSend !10
  call void @t_use(ptr noundef %12)
  %13 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %14 = call ptr @objc_msgSend(ptr noundef %13, ptr noundef @".objc_selector_numberWithUnsignedLongLong:_\0124\010:8Q16", i64 noundef 42), !GNUObjCMessageSend !11
  call void @t_use(ptr noundef %14)
  %15 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %16 = call ptr @objc_msgSend(ptr noundef %15, ptr noundef @".objc_selector_numberWithFloat:_\0120\010:8f16", float noundef 1.500000e+00), !GNUObjCMessageSend !12
  call void @t_use(ptr noundef %16)
  %17 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %18 = call ptr @objc_msgSend(ptr noundef %17, ptr noundef @".objc_selector_numberWithDouble:_\0124\010:8d16", double noundef 2.500000e+00), !GNUObjCMessageSend !13
  call void @t_use(ptr noundef %18)
  %19 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %20 = call ptr @objc_msgSend(ptr noundef %19, ptr noundef @".objc_selector_numberWithBool:_\0120\010:8B16", i1 noundef true), !GNUObjCMessageSend !14
  call void @t_use(ptr noundef %20)
  %21 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %22 = call ptr @objc_msgSend(ptr noundef %21, ptr noundef @".objc_selector_numberWithBool:_\0120\010:8B16", i1 noundef false), !GNUObjCMessageSend !14
  ret ptr %22
}

declare void @t_use(ptr noundef) #2

declare ptr @objc_msgSend(ptr, ...)

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_boxed(i32 noundef %0, ptr noundef %1, [2 x double] alignstack(8) %2) #1 {
  %4 = alloca %struct.Point, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca %struct.Point, align 8
  store [2 x double] %2, ptr %4, align 8
  store i32 %0, ptr %5, align 4
  store ptr %1, ptr %6, align 8
  %8 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %9 = load i32, ptr %5, align 4
  %10 = add nsw i32 %9, 1
  %11 = call ptr @objc_msgSend(ptr noundef %8, ptr noundef @".objc_selector_numberWithInt:_\0120\010:8i16", i32 noundef %10), !GNUObjCMessageSend !6
  call void @t_use(ptr noundef %11)
  %12 = load ptr, ptr @._OBJC_REF_CLASS_NSString, align 8
  %13 = load ptr, ptr %6, align 8
  %14 = call ptr @objc_msgSend(ptr noundef %12, ptr noundef @".objc_selector_stringWithUTF8String:_\0124\010:8r*16", ptr noundef %13), !GNUObjCMessageSend !15
  call void @t_use(ptr noundef %14)
  %15 = load ptr, ptr @._OBJC_REF_CLASS_NSValue, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %7, ptr align 8 %4, i64 16, i1 false)
  %16 = call ptr @objc_msgSend(ptr noundef %15, ptr noundef @".objc_selector_valueWithBytes:objCType:_\0132\010:8r^v16r*24", ptr noundef %7, ptr noundef @.str.1), !GNUObjCMessageSend !16
  ret ptr %16
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_array(ptr noundef %0, ptr noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca [3 x ptr], align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = getelementptr inbounds [3 x ptr], ptr %5, i64 0, i64 0
  %7 = load ptr, ptr %3, align 8
  store ptr %7, ptr %6, align 8
  %8 = getelementptr inbounds [3 x ptr], ptr %5, i64 0, i64 1
  %9 = load ptr, ptr %4, align 8
  store ptr %9, ptr %8, align 8
  %10 = getelementptr inbounds [3 x ptr], ptr %5, i64 0, i64 2
  store ptr inttoptr (i64 -4179340454199820276 to ptr), ptr %10, align 8
  %11 = load ptr, ptr @._OBJC_REF_CLASS_NSArray, align 8
  %12 = call ptr @objc_msgSend(ptr noundef %11, ptr noundef @".objc_selector_arrayWithObjects:count:_\0132\010:8r^\0116Q24", ptr noundef %5, i64 noundef 3), !GNUObjCMessageSend !17
  ret ptr %12
}

; Function Attrs: noinline optnone uwtable
define dso_local ptr @t_dict(ptr noundef %0, ptr noundef %1) #1 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca [2 x ptr], align 8
  %6 = alloca [2 x ptr], align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = getelementptr inbounds [2 x ptr], ptr %6, i64 0, i64 0
  %8 = load ptr, ptr %3, align 8
  store ptr %8, ptr %7, align 8
  %9 = getelementptr inbounds [2 x ptr], ptr %5, i64 0, i64 0
  %10 = load ptr, ptr %4, align 8
  store ptr %10, ptr %9, align 8
  %11 = getelementptr inbounds [2 x ptr], ptr %6, i64 0, i64 1
  store ptr inttoptr (i64 -2911638731746181092 to ptr), ptr %11, align 8
  %12 = getelementptr inbounds [2 x ptr], ptr %5, i64 0, i64 1
  %13 = load ptr, ptr @._OBJC_REF_CLASS_NSNumber, align 8
  %14 = call ptr @objc_msgSend(ptr noundef %13, ptr noundef @".objc_selector_numberWithInt:_\0120\010:8i16", i32 noundef 1), !GNUObjCMessageSend !6
  store ptr %14, ptr %12, align 8
  %15 = load ptr, ptr @._OBJC_REF_CLASS_NSDictionary, align 8
  %16 = call ptr @objc_msgSend(ptr noundef %15, ptr noundef @".objc_selector_dictionaryWithObjects:forKeys:count:_\0140\010:8r^\0116r^\0124Q32", ptr noundef %5, ptr noundef %6, i64 noundef 2), !GNUObjCMessageSend !18
  ret ptr %16
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"numberWithUnsignedChar:", !"NSNumber", i1 true}
!6 = !{!"numberWithInt:", !"NSNumber", i1 true}
!7 = !{!"numberWithUnsignedInt:", !"NSNumber", i1 true}
!8 = !{!"numberWithLong:", !"NSNumber", i1 true}
!9 = !{!"numberWithUnsignedLong:", !"NSNumber", i1 true}
!10 = !{!"numberWithLongLong:", !"NSNumber", i1 true}
!11 = !{!"numberWithUnsignedLongLong:", !"NSNumber", i1 true}
!12 = !{!"numberWithFloat:", !"NSNumber", i1 true}
!13 = !{!"numberWithDouble:", !"NSNumber", i1 true}
!14 = !{!"numberWithBool:", !"NSNumber", i1 true}
!15 = !{!"stringWithUTF8String:", !"NSString", i1 true}
!16 = !{!"valueWithBytes:objCType:", !"NSValue", i1 true}
!17 = !{!"arrayWithObjects:count:", !"NSArray", i1 true}
!18 = !{!"dictionaryWithObjects:forKeys:count:", !"NSDictionary", i1 true}
