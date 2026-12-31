target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.Point = type { double, double }

$.objcv2_load_function = comdat any

$".objc_sel_name_m:b:c:d:e:f:" = comdat any

$".objc_sel_types_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52" = comdat any

$".objc_selector_m:b:c:d:e:f:_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52" = comdat any

$.objc_sel_name_async = comdat any

$".objc_sel_types_Vv16\010:8" = comdat any

$".objc_selector_async_Vv16\010:8" = comdat any

$".objc_sel_name_inout:in:out:bycopy:byref:" = comdat any

$".objc_sel_types_v56\010:8N^i16n^i24o^i32O\0140R\0148" = comdat any

$".objc_selector_inout:in:out:bycopy:byref:_v56\010:8N^i16n^i24o^i32O\0140R\0148" = comdat any

$.objc_sel_name_g = comdat any

$".objc_sel_types_\0116\010:8" = comdat any

$".objc_selector_g_\0116\010:8" = comdat any

$.objc_init = comdat any

$.objc_ctor = comdat any

$.objc_null_selector = comdat any

$.objc_null_category = comdat any

$.objc_null_protocol = comdat any

$.objc_null_protocol_ref = comdat any

$.objc_null_class_alias = comdat any

$.objc_null_constant_string = comdat any

@0 = private unnamed_addr constant [4 x i8] c"Enc\00", align 1
@._OBJC_METACLASS_Enc = internal global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr null, ptr null, ptr @0, i64 0, i64 1, i64 0, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr null }, align 8
@._OBJC_CLASS_Object = external global ptr
@1 = private unnamed_addr constant [2 x i8] c"c\00", align 1
@2 = private unnamed_addr constant [2 x i8] c"C\00", align 1
@__objc_ivar_offset_Enc.c.C = dso_local global i32 0
@3 = private unnamed_addr constant [3 x i8] c"uc\00", align 1
@__objc_ivar_offset_Enc.uc.C = dso_local global i32 1
@4 = private unnamed_addr constant [2 x i8] c"s\00", align 1
@__objc_ivar_offset_Enc.s.s = dso_local global i32 2
@5 = private unnamed_addr constant [3 x i8] c"us\00", align 1
@6 = private unnamed_addr constant [2 x i8] c"S\00", align 1
@__objc_ivar_offset_Enc.us.S = dso_local global i32 4
@7 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@__objc_ivar_offset_Enc.i.i = dso_local global i32 8
@8 = private unnamed_addr constant [3 x i8] c"ui\00", align 1
@9 = private unnamed_addr constant [2 x i8] c"I\00", align 1
@__objc_ivar_offset_Enc.ui.I = dso_local global i32 12
@10 = private unnamed_addr constant [2 x i8] c"l\00", align 1
@11 = private unnamed_addr constant [2 x i8] c"q\00", align 1
@__objc_ivar_offset_Enc.l.q = dso_local global i32 16
@12 = private unnamed_addr constant [3 x i8] c"ul\00", align 1
@13 = private unnamed_addr constant [2 x i8] c"Q\00", align 1
@__objc_ivar_offset_Enc.ul.Q = dso_local global i32 24
@14 = private unnamed_addr constant [3 x i8] c"ll\00", align 1
@__objc_ivar_offset_Enc.ll.q = dso_local global i32 32
@15 = private unnamed_addr constant [4 x i8] c"ull\00", align 1
@__objc_ivar_offset_Enc.ull.Q = dso_local global i32 40
@16 = private unnamed_addr constant [2 x i8] c"f\00", align 1
@__objc_ivar_offset_Enc.f.f = dso_local global i32 48
@17 = private unnamed_addr constant [2 x i8] c"d\00", align 1
@__objc_ivar_offset_Enc.d.d = dso_local global i32 56
@18 = private unnamed_addr constant [3 x i8] c"ld\00", align 1
@19 = private unnamed_addr constant [2 x i8] c"D\00", align 1
@__objc_ivar_offset_Enc.ld.D = dso_local global i32 72
@20 = private unnamed_addr constant [2 x i8] c"b\00", align 1
@21 = private unnamed_addr constant [2 x i8] c"B\00", align 1
@__objc_ivar_offset_Enc.b.B = dso_local global i32 88
@22 = private unnamed_addr constant [4 x i8] c"str\00", align 1
@23 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@"__objc_ivar_offset_Enc.str.*" = dso_local global i32 96
@24 = private unnamed_addr constant [4 x i8] c"ptr\00", align 1
@25 = private unnamed_addr constant [3 x i8] c"^v\00", align 1
@"__objc_ivar_offset_Enc.ptr.^v" = dso_local global i32 104
@26 = private unnamed_addr constant [3 x i8] c"ip\00", align 1
@27 = private unnamed_addr constant [3 x i8] c"^i\00", align 1
@"__objc_ivar_offset_Enc.ip.^i" = dso_local global i32 112
@28 = private unnamed_addr constant [2 x i8] c"o\00", align 1
@29 = private unnamed_addr constant [2 x i8] c"@\00", align 1
@"__objc_ivar_offset_Enc.o.\01" = dso_local global i32 120
@30 = private unnamed_addr constant [4 x i8] c"cls\00", align 1
@31 = private unnamed_addr constant [2 x i8] c"#\00", align 1
@"__objc_ivar_offset_Enc.cls.#" = dso_local global i32 128
@32 = private unnamed_addr constant [4 x i8] c"sel\00", align 1
@33 = private unnamed_addr constant [2 x i8] c":\00", align 1
@"__objc_ivar_offset_Enc.sel.:" = dso_local global i32 136
@34 = private unnamed_addr constant [3 x i8] c"pt\00", align 1
@35 = private unnamed_addr constant [11 x i8] c"{Point=dd}\00", align 1
@"__objc_ivar_offset_Enc.pt.{Point=dd}" = dso_local global i32 144
@36 = private unnamed_addr constant [2 x i8] c"u\00", align 1
@37 = private unnamed_addr constant [7 x i8] c"(U=if)\00", align 1
@"__objc_ivar_offset_Enc.u.(U=if)" = dso_local global i32 160
@38 = private unnamed_addr constant [5 x i8] c"bits\00", align 1
@39 = private unnamed_addr constant [16 x i8] c"{Bits=b0I3b3I5}\00", align 1
@"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}" = dso_local global i32 164
@40 = private unnamed_addr constant [4 x i8] c"arr\00", align 1
@41 = private unnamed_addr constant [5 x i8] c"[4i]\00", align 1
@"__objc_ivar_offset_Enc.arr.[4i]" = dso_local global i32 168
@42 = private unnamed_addr constant [4 x i8] c"blk\00", align 1
@43 = private unnamed_addr constant [8 x i8] c"@?<v@?>\00", align 1
@"__objc_ivar_offset_Enc.blk.\01?" = dso_local global i32 184
@44 = private unnamed_addr constant [6 x i8] c"typed\00", align 1
@45 = private unnamed_addr constant [7 x i8] c"@\22Enc\22\00", align 1
@"__objc_ivar_offset_Enc.typed.\01" = dso_local global i32 192
@46 = private unnamed_addr constant [3 x i8] c"cd\00", align 1
@47 = private unnamed_addr constant [3 x i8] c"jd\00", align 1
@__objc_ivar_offset_Enc.cd.jd = dso_local global i32 200
@48 = private unnamed_addr constant [5 x i8] c"i128\00", align 1
@49 = private unnamed_addr constant [2 x i8] c"t\00", align 1
@__objc_ivar_offset_Enc.i128.t = dso_local global i32 216
@.objc_ivar_list = private global { i32, i64, [28 x { ptr, ptr, ptr, i32, i32 }] } { i32 28, i64 32, [28 x { ptr, ptr, ptr, i32, i32 }] [{ ptr, ptr, ptr, i32, i32 } { ptr @1, ptr @2, ptr @__objc_ivar_offset_Enc.c.C, i32 1, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @3, ptr @2, ptr @__objc_ivar_offset_Enc.uc.C, i32 1, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @4, ptr @4, ptr @__objc_ivar_offset_Enc.s.s, i32 2, i32 12 }, { ptr, ptr, ptr, i32, i32 } { ptr @5, ptr @6, ptr @__objc_ivar_offset_Enc.us.S, i32 2, i32 12 }, { ptr, ptr, ptr, i32, i32 } { ptr @7, ptr @7, ptr @__objc_ivar_offset_Enc.i.i, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @8, ptr @9, ptr @__objc_ivar_offset_Enc.ui.I, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @10, ptr @11, ptr @__objc_ivar_offset_Enc.l.q, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @12, ptr @13, ptr @__objc_ivar_offset_Enc.ul.Q, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @14, ptr @11, ptr @__objc_ivar_offset_Enc.ll.q, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @15, ptr @13, ptr @__objc_ivar_offset_Enc.ull.Q, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @16, ptr @16, ptr @__objc_ivar_offset_Enc.f.f, i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @17, ptr @17, ptr @__objc_ivar_offset_Enc.d.d, i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @18, ptr @19, ptr @__objc_ivar_offset_Enc.ld.D, i32 16, i32 36 }, { ptr, ptr, ptr, i32, i32 } { ptr @20, ptr @21, ptr @__objc_ivar_offset_Enc.b.B, i32 1, i32 4 }, { ptr, ptr, ptr, i32, i32 } { ptr @22, ptr @23, ptr @"__objc_ivar_offset_Enc.str.*", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @24, ptr @25, ptr @"__objc_ivar_offset_Enc.ptr.^v", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @26, ptr @27, ptr @"__objc_ivar_offset_Enc.ip.^i", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @28, ptr @29, ptr @"__objc_ivar_offset_Enc.o.\01", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @30, ptr @31, ptr @"__objc_ivar_offset_Enc.cls.#", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @32, ptr @33, ptr @"__objc_ivar_offset_Enc.sel.:", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @34, ptr @35, ptr @"__objc_ivar_offset_Enc.pt.{Point=dd}", i32 16, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @36, ptr @37, ptr @"__objc_ivar_offset_Enc.u.(U=if)", i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @38, ptr @39, ptr @"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}", i32 4, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @40, ptr @41, ptr @"__objc_ivar_offset_Enc.arr.[4i]", i32 16, i32 20 }, { ptr, ptr, ptr, i32, i32 } { ptr @42, ptr @43, ptr @"__objc_ivar_offset_Enc.blk.\01?", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @44, ptr @45, ptr @"__objc_ivar_offset_Enc.typed.\01", i32 8, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @46, ptr @47, ptr @__objc_ivar_offset_Enc.cd.jd, i32 16, i32 28 }, { ptr, ptr, ptr, i32, i32 } { ptr @48, ptr @49, ptr @__objc_ivar_offset_Enc.i128.t, i32 16, i32 36 }] }, align 8
@".objc_sel_name_m:b:c:d:e:f:" = linkonce_odr hidden constant [13 x i8] c"m:b:c:d:e:f:\00", comdat
@".objc_sel_types_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52" = linkonce_odr hidden constant [46 x i8] c"{Point=dd}60@0:8i16@20:28*36^{Point=dd}44@?52\00", comdat
@".objc_selector_m:b:c:d:e:f:_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_m:b:c:d:e:f:", ptr @".objc_sel_types_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52" }, section "__objc_selectors", comdat, align 8
@50 = private unnamed_addr constant [51 x i8] c"{Point=dd}60@0:8i16@20:28*36^{Point=dd}44@?<v@?>52\00", align 1
@.objc_sel_name_async = linkonce_odr hidden constant [6 x i8] c"async\00", comdat
@".objc_sel_types_Vv16\010:8" = linkonce_odr hidden constant [9 x i8] c"Vv16@0:8\00", comdat
@".objc_selector_async_Vv16\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_async, ptr @".objc_sel_types_Vv16\010:8" }, section "__objc_selectors", comdat, align 8
@51 = private unnamed_addr constant [9 x i8] c"Vv16@0:8\00", align 1
@".objc_sel_name_inout:in:out:bycopy:byref:" = linkonce_odr hidden constant [27 x i8] c"inout:in:out:bycopy:byref:\00", comdat
@".objc_sel_types_v56\010:8N^i16n^i24o^i32O\0140R\0148" = linkonce_odr hidden constant [31 x i8] c"v56@0:8N^i16n^i24o^i32O@40R@48\00", comdat
@".objc_selector_inout:in:out:bycopy:byref:_v56\010:8N^i16n^i24o^i32O\0140R\0148" = linkonce_odr hidden global { ptr, ptr } { ptr @".objc_sel_name_inout:in:out:bycopy:byref:", ptr @".objc_sel_types_v56\010:8N^i16n^i24o^i32O\0140R\0148" }, section "__objc_selectors", comdat, align 8
@52 = private unnamed_addr constant [31 x i8] c"v56@0:8N^i16n^i24o^i32O@40R@48\00", align 1
@.objc_sel_name_g = linkonce_odr hidden constant [2 x i8] c"g\00", comdat
@".objc_sel_types_\0116\010:8" = linkonce_odr hidden constant [8 x i8] c"@16@0:8\00", comdat
@".objc_selector_g_\0116\010:8" = linkonce_odr hidden global { ptr, ptr } { ptr @.objc_sel_name_g, ptr @".objc_sel_types_\0116\010:8" }, section "__objc_selectors", comdat, align 8
@53 = private unnamed_addr constant [8 x i8] c"@16@0:8\00", align 1
@.objc_method_list = internal global { ptr, i32, i64, [4 x { ptr, ptr, ptr }] } { ptr null, i32 4, i64 24, [4 x { ptr, ptr, ptr }] [{ ptr, ptr, ptr } { ptr @_i_Enc__m_b_c_d_e_f_, ptr @".objc_selector_m:b:c:d:e:f:_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52", ptr @50 }, { ptr, ptr, ptr } { ptr @_i_Enc__async, ptr @".objc_selector_async_Vv16\010:8", ptr @51 }, { ptr, ptr, ptr } { ptr @_i_Enc__inout_in_out_bycopy_byref_, ptr @".objc_selector_inout:in:out:bycopy:byref:_v56\010:8N^i16n^i24o^i32O\0140R\0148", ptr @52 }, { ptr, ptr, ptr } { ptr @_i_Enc__g, ptr @".objc_selector_g_\0116\010:8", ptr @53 }] }, align 8
@54 = private unnamed_addr constant [5 x i8] c"prop\00", align 1
@55 = private unnamed_addr constant [12 x i8] c"T@,R,C,N,Gg\00", align 1
@.objc_property_list = internal global { i32, i32, ptr, [1 x { ptr, ptr, ptr, ptr, ptr }] } { i32 1, i32 40, ptr null, [1 x { ptr, ptr, ptr, ptr, ptr }] [{ ptr, ptr, ptr, ptr, ptr } { ptr @54, ptr @55, ptr @29, ptr @".objc_selector_g_\0116\010:8", ptr null }] }, align 8
@._OBJC_CLASS_Enc = global { ptr, ptr, ptr, i64, i64, i64, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i64, ptr } { ptr @._OBJC_METACLASS_Enc, ptr @._OBJC_CLASS_Object, ptr @0, i64 0, i64 0, i64 -232, ptr @.objc_ivar_list, ptr @.objc_method_list, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null, i64 0, ptr @.objc_property_list }, align 8
@._OBJC_REF_CLASS_Enc = global ptr @._OBJC_CLASS_Enc, section "__objc_class_refs"
@._OBJC_INIT_CLASS_Enc = global ptr @._OBJC_CLASS_Enc, section "__objc_classes"
@.str = private unnamed_addr constant [2 x i8] c"v\00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"@?\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"r^i\00", align 1
@.str.3 = private unnamed_addr constant [12 x i8] c"^{Point=dd}\00", align 1
@t_encodings = dso_local global [27 x ptr] [ptr @2, ptr @2, ptr @4, ptr @7, ptr @11, ptr @11, ptr @13, ptr @16, ptr @17, ptr @19, ptr @21, ptr @.str, ptr @23, ptr @25, ptr @29, ptr @31, ptr @33, ptr @29, ptr @35, ptr @37, ptr @39, ptr @41, ptr @.str.1, ptr @.str.2, ptr @47, ptr @.str.3, ptr @49], align 8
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
@llvm.used = appending global [8 x ptr] [ptr @._OBJC_INIT_CLASS_Enc, ptr @.objc_ctor, ptr @.objc_null_selector, ptr @.objc_null_category, ptr @.objc_null_protocol, ptr @.objc_null_protocol_ref, ptr @.objc_null_class_alias, ptr @.objc_null_constant_string], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @.objcv2_load_function], section "llvm.metadata"

; Function Attrs: noinline optnone uwtable
define internal %struct.Point @_i_Enc__m_b_c_d_e_f_(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca %struct.Point, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  store ptr %0, ptr %10, align 8
  store ptr %1, ptr %11, align 8
  store i32 %2, ptr %12, align 4
  store ptr %3, ptr %13, align 8
  store ptr %4, ptr %14, align 8
  store ptr %5, ptr %15, align 8
  store ptr %6, ptr %16, align 8
  store ptr %7, ptr %17, align 8
  %18 = load ptr, ptr %16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %9, ptr align 8 %18, i64 16, i1 false)
  %19 = load %struct.Point, ptr %9, align 8
  ret %struct.Point %19
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noinline optnone uwtable
define internal void @_i_Enc__async(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal void @_i_Enc__inout_in_out_bycopy_byref_(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store ptr %2, ptr %10, align 8
  store ptr %3, ptr %11, align 8
  store ptr %4, ptr %12, align 8
  store ptr %5, ptr %13, align 8
  store ptr %6, ptr %14, align 8
  ret void
}

; Function Attrs: noinline optnone uwtable
define internal ptr @_i_Enc__g(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret ptr null
}

define linkonce_odr hidden void @.objcv2_load_function() comdat {
  call void @__objc_load(ptr @.objc_init)
  ret void
}

declare void @__objc_load(ptr)

attributes #0 = { noinline optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
