// 《要塞围城》arm64 补丁注入代码（汇编后由 patch_arm64.py 写入 .so 代码洞 0x132870）
// 功能：
//   1. batch_hook：替换 CScene::ConfirmAddEditElment 中放置单位的 bl PlaceUnit，
//      在原有逐个确认流程内按所选阵法批量落兵，并按实际人数扣金币。
//   2. draw_hook：替换帧渲染中的 bl GUIManager::Render，在其后绘制阵法选择框。
//   3. touch_hook：替换 CGameState::TouchBegin 前 4 条指令，拦截选择框点击并切换阵法。
//   4. tramp_touch_begin：执行被替换的 4 条原始指令后跳回 0x4a224。
// 约定：本文件通过重定位实现 PC 相对寻址（由 patch_arm64.py 解析 .rela.text 后按最终加载地址
//       回填）：外部地址一律写成 ext_<十六进制虚拟地址> 符号，bl/b 直接引用，数据地址用
//       adrp ext_xxx + :lo12:ext_xxx；本地标签与静态数据用 adr/相对分支（同块复制保持有效）。
//       禁止再用 ldr xN, =绝对地址 字面池：Android 随机基址加载时裸绝对 VA 会 SIGSEGV。

.text

// ---------------------------------------------------------------------------
// 批量落兵钩子：在 0x6b644 处被 bl 调用
// 入参：x0=scene, x1=pending unit, w2=gx, w3=gy
// ---------------------------------------------------------------------------
.global batch_hook
batch_hook:
    stp x29, x30, [sp, #-0x80]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    stp x27, x28, [sp, #0x50]

    mov x19, x0                 // scene
    mov x20, x1                 // 待放置单位
    mov w21, w2                 // 基准 gx
    mov w22, w3                 // 基准 gy
    ldr x23, [x20, #0x420]      // UnitDef*
    ldr x23, [x23]              // UnitDef 首字段 = 名称字符串指针

    // 仅主布防确认路径（OnEvent 返回点 0x499b4）启用批量；其余调用保持单兵放置
    ldr x16, [x29]              // 旧 x29 = ConfirmAddEditElment 的帧指针
    ldr x16, [x16, #8]          // ConfirmAddEditElment 的返回地址
    adrp x17, ext_499b4
    add x17, x17, :lo12:ext_499b4
    cmp x16, x17
    b.ne .Lsingle_only

    // 先放置中心原单位
    mov x0, x19
    mov x1, x20
    mov w2, w21
    mov w3, w22
    bl ext_3b7e0                // CScene::PlaceUnit
    str xzr, [x19, #0x60]       // 清空 pending，后续逐个创建幽灵

    // 读取当前单价与金币
    mov w27, #0                 // price
    mov x28, xzr                // g_GameManager
    bl ext_3d610                // CStateManager::Instance
    cbz x0, .Lno_price
    ldr x0, [x0, #0x38]
    cbz x0, .Lno_price
    ldr x0, [x0, #0x70]         // GUIBuildPanel
    cbz x0, .Lno_price
    bl ext_3dee0                // GUIBuildPanel::GetSeledtedItemPrice
    mov w27, w0
    adrp x0, ext_149ea8
    ldr x0, [x0, :lo12:ext_149ea8]   // g_GameManager 指针
    cbz x0, .Lno_price
    mov x28, x0
    b .Ldispatch
.Lno_price:
    mov w27, #0
    mov x28, xzr

.Ldispatch:
    adrp x0, ext_17adc0
    ldr w1, [x0, :lo12:ext_17adc0]   // 阵法索引
    cmp w1, #6
    b.lo 1f
    mov w1, #0
1:  cbz w1, .Lf_square
    cmp w1, #1
    b.eq .Lf_line
    cmp w1, #2
    b.eq .Lf_column
    cmp w1, #3
    b.eq .Lf_arrow
    cmp w1, #4
    b.eq .Lf_v
    b .Lf_circle

// ---- 阵法 0：坚阵 81（9×9 方阵，dx=-4..4, dy=-4..4） ----
.Lf_square:
    mov w24, #-4
.Lsq_dx:
    mov w25, #-4
.Lsq_dy:
    orr w0, w24, w25
    cbz w0, .Lsq_skip
    add w0, w21, w24
    add w1, w22, w25
    bl try_place
.Lsq_skip:
    add w25, w25, #1
    cmp w25, #5
    b.lt .Lsq_dy
    add w24, w24, #1
    cmp w24, #5
    b.lt .Lsq_dx
    b .Lbatch_finish

// ---- 阵法 1：枪阵 100（纵深 4 × 正面 25：dx=-1..2, dy=-12..12） ----
.Lf_line:
    mov w24, #-1
.Lln_dx:
    mov w25, #-12
.Lln_dy:
    orr w0, w24, w25
    cbz w0, .Lln_skip
    add w0, w21, w24
    add w1, w22, w25
    bl try_place
.Lln_skip:
    add w25, w25, #1
    cmp w25, #13
    b.lt .Lln_dy
    add w24, w24, #1
    cmp w24, #2
    b.le .Lln_dx
    b .Lbatch_finish

// ---- 阵法 2：长阵 80（纵深 20 × 正面 4：dx=-9..10, dy=-1..2） ----
.Lf_column:
    mov w24, #-9
.Lcol_dx:
    mov w25, #-1
.Lcol_dy:
    orr w0, w24, w25
    cbz w0, .Lcol_skip
    add w0, w21, w24
    add w1, w22, w25
    bl try_place
.Lcol_skip:
    add w25, w25, #1
    cmp w25, #2
    b.le .Lcol_dy
    add w24, w24, #1
    cmp w24, #10
    b.le .Lcol_dx
    b .Lbatch_finish

// ---- 阵法 3：箭形阵 100（前尖后宽箭头：dx=-1..2，宽度 10/20/30/40） ----
.Lf_arrow:
    mov w24, #-1
.Lar_dx:
    add w26, w24, #2
    mov w2, #10
    mul w26, w26, w2            // width
    lsr w26, w26, #1            // half
    neg w25, w26                // dy = -half
.Lar_dy:
    cmp w25, w26
    b.ge .Lar_next_dx
    orr w0, w24, w25
    cbz w0, .Lar_skip
    add w0, w21, w24
    add w1, w22, w25
    bl try_place
.Lar_skip:
    add w25, w25, #1
    b .Lar_dy
.Lar_next_dx:
    add w24, w24, #1
    cmp w24, #2
    b.le .Lar_dx
    b .Lbatch_finish

// ---- 阵法 4：人形阵 71（中央 1 人 + 左右两翼各 35 人 V 字后掠） ----
.Lf_v:
    mov w24, #1
.Lv_loop:
    lsr w25, w24, #1            // dx = floor(t/2)
    add w26, w24, #1
    lsr w26, w26, #1            // |dy| = ceil(t/2)
    add w0, w21, w25
    sub w1, w22, w26
    bl try_place
    add w0, w21, w25
    add w1, w22, w26
    bl try_place
    add w24, w24, #1
    cmp w24, #35
    b.le .Lv_loop
    b .Lbatch_finish

// ---- 阵法 5：圆阵 50（中央 + 上下左右四支十人队五点分布） ----
.Lf_circle:
    mov w24, #0
.Lci_block:
    lsl x3, x24, #1
    adr x10, circle_blocks
    add x10, x10, x3
    ldrsb w26, [x10]            // bx
    ldrsb w4, [x10, #1]         // by
    str w26, [sp, #0x60]        // dx = bx
    add w2, w26, #2
    str w2, [sp, #0x6c]         // dx_end = bx + 2
    mov x26, x4                 // 保存 by（w26 为 64 位零扩展/符号? 用 str 到栈更稳）
    sxtw x26, w4
.Lci_col:
    str w26, [sp, #0x64]        // dy = by
    add w2, w26, #5
    str w2, [sp, #0x68]         // dy_end = by + 5
.Lci_row:
    ldr w2, [sp, #0x60]
    ldr w3, [sp, #0x64]
    orr w0, w2, w3
    cbz w0, .Lci_skip
    add w0, w21, w2
    add w1, w22, w3
    bl try_place
.Lci_skip:
    ldr w3, [sp, #0x64]
    add w3, w3, #1
    str w3, [sp, #0x64]
    ldr w2, [sp, #0x68]
    cmp w3, w2
    b.lt .Lci_row
    ldr w2, [sp, #0x60]
    add w2, w2, #1
    str w2, [sp, #0x60]
    ldr w3, [sp, #0x6c]
    cmp w2, w3
    b.lt .Lci_col
    add w24, w24, #1
    cmp w24, #5
    b.lt .Lci_block

.Lbatch_finish:
    // 恢复所有单位正常颜色
    bl ext_3ea00                // CObjectManager::Instance
    mov w1, #-1
    bl ext_3e2b0                // CObjectManager::SetAllObjectColor
    // 还原 pending 指针，供原流程 0x6b65c 读取 type
    str x20, [x19, #0x60]
    b .Lbatch_done

.Lsingle_only:
    mov x0, x19
    mov x1, x20
    mov w2, w21
    mov w3, w22
    bl ext_3b7e0
.Lbatch_done:
    ldp x27, x28, [sp, #0x50]
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x80
    ret

// ---------------------------------------------------------------------------
// 单格尝试放置：w0=gx, w1=gy；成功则扣单价并返回 w0=1，否则返回 0
// 依赖：x19=scene, x23=name, w27=price, x28=g_GameManager(或0)
// 保证不修改 x19..x28
// ---------------------------------------------------------------------------
try_place:
    stp x29, x30, [sp, #-0x40]!
    mov x29, sp
    str w0, [sp, #0x10]         // 保存 gx
    str w1, [sp, #0x14]         // 保存 gy

    // 收费时预留 1 份单价给中心单位（原流程随后扣费）
    cmp w27, #0
    b.le .Ltp_add
    ldr w2, [x28, #0x64]
    add w3, w27, w27
    cmp w2, w3
    b.lt .Ltp_fail

.Ltp_add:
    mov x0, x19
    ldr w1, [sp, #0x10]
    ldr w2, [sp, #0x14]
    mov w3, #0
    mov x4, x23
    bl ext_3b750                // CScene::AddEditElment
    cbz w0, .Ltp_fail
    ldr x0, [x19, #0x60]
    cbz x0, .Ltp_fail
    ldr x1, [x0]
    ldr x1, [x1, #0x60]
    blr x1
    uxtb w0, w0
    cbz w0, .Ltp_invalid

    // 合法：正式放入
    ldr x1, [x19, #0x60]
    ldr w2, [sp, #0x10]
    ldr w3, [sp, #0x14]
    mov x0, x19
    bl ext_3b7e0                // CScene::PlaceUnit
    str xzr, [x19, #0x60]
    cmp w27, #0
    b.le .Ltp_ok
    ldr w2, [x28, #0x64]
    sub w2, w2, w27
    str w2, [x28, #0x64]
.Ltp_ok:
    mov w0, #1
    ldp x29, x30, [sp], #0x40
    ret
.Ltp_invalid:
    mov x0, x19
    bl ext_3d1c0                // CScene::DelEditElment
.Ltp_fail:
    mov w0, #0
    ldp x29, x30, [sp], #0x40
    ret

// ---------------------------------------------------------------------------
// 绘制钩子：在 0x42b60 处被 bl 调用，先执行原 GUIManager::Render 再画选择框
// ---------------------------------------------------------------------------
.global draw_hook
draw_hook:
    stp x29, x30, [sp, #-0x70]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    stp x27, x28, [sp, #0x50]

    str x0, [sp, #0x60]
    // Flush scene vertices before invalidating the cached texture binding.
    // Immediate rectangles and texture creation must not leak state into GUI.
    bl ext_3c080
    cbz x0, .Lgui_render
    mov x19, x0
    bl ext_3cd20
    str xzr, [x19, #0x28]
    mov w0, #0xde1
    bl ext_3c980
    mov w0, #0x8078
    bl ext_3c9f0
.Lgui_render:
    ldr x0, [sp, #0x60]
    bl ext_3c5c0                // GUIManager::Render
.ifdef BUNDLE_FEATURES
    bl ext_18400c
.endif

    // 仅编辑模式且选中兵种时显示
    adrp x0, ext_149ea8
    ldr x0, [x0, :lo12:ext_149ea8]
    cbz x0, .Ldraw_done
    ldrb w0, [x0, #0xc]
    cbz w0, .Ldraw_done
    bl ext_3d610                // CStateManager::Instance
    cbz x0, .Ldraw_done
    ldr x19, [x0, #0x38]        // 当前 CGameState
    cbz x19, .Ldraw_done
    ldr x0, [x19, #0x70]        // GUIBuildPanel
    cbz x0, .Ldraw_done
    bl ext_3d480                // GetSelectedItemType
    cmp w0, #0
    b.ne .Ldraw_done

    // 懒初始化 6 个 ecText（位于 bss 尾部 0x17ab80，状态区 0x17adc0..）
    adrp x21, ext_17adc4
    ldr w0, [x21, :lo12:ext_17adc4]  // 初始化标志
    cbnz w0, .Lui_ready
    adrp x0, ext_149990
    ldr x24, [x0, :lo12:ext_149990]  // font2
    cbz x24, .Ldraw_done
    adr x23, form_strings
    adrp x20, ext_17ab80
    add x20, x20, :lo12:ext_17ab80
    mov w22, #0
.Linit_loop:
    mov x0, x20
    bl ext_3cca0                // ecText::ecText()
    mov x0, x20
    mov x1, x24
    bl ext_3e830                // ecText::Init
    mov x0, x20
    mov x1, x23
    bl ext_3b5f0                // ecText::SetText
    mov x0, x20
    mov w1, #-1
    bl ext_3c900                // ecText::SetColor
    add x20, x20, #0x30
    add x23, x23, #16
    add w22, w22, #1
    cmp w22, #6
    b.lt .Linit_loop
    mov w0, #1
    str w0, [x21, :lo12:ext_17adc4]

.Lui_ready:
    bl ext_3c080                // ecGraphics::Instance
    mov x19, x0

    // 背景：x=4, y=44, w=148, h=168，颜色 0xC0181818
    mov x0, x19
    mov w2, #4
    scvtf s0, w2
    mov w2, #44
    scvtf s1, w2
    mov w2, #148
    scvtf s2, w2
    mov w2, #168
    scvtf s3, w2
    movz w1, #0x1818
    movk w1, #0xC018, lsl #16
    bl ext_40370                // ecGraphics::RenderRect

    adrp x21, ext_17adc0
    ldr w20, [x21, :lo12:ext_17adc0]  // 选中阵法索引
    cmp w20, #6
    b.lo 2f
    mov w20, #0
2:
    // 选中行高亮：x=4, y=44+sel*28, w=148, h=28，颜色 0xE0B07020
    mov x0, x19
    mov w2, #4
    scvtf s0, w2
    mov w2, #28
    mul w3, w20, w2
    add w3, w3, #44
    scvtf s1, w3
    mov w2, #148
    scvtf s2, w2
    mov w2, #28
    scvtf s3, w2
    movz w1, #0x7020
    movk w1, #0xE0B0, lsl #16
    bl ext_40370

    // 绘制 6 行文字
    adrp x23, ext_17ab80
    add x23, x23, :lo12:ext_17ab80
    mov w22, #0
    mov w24, #44
.Ltext_loop:
    mov x0, x23
    cmp w22, w20
    mov w1, #-1
    b.ne 3f
    movz w1, #0xff00
    movk w1, #0xffff, lsl #16
3:
    bl ext_3c900
    mov x0, x23
    mov w2, #14
    scvtf s0, w2
    add w2, w24, #3
    scvtf s1, w2
    mov w1, #0
    bl ext_3e280                // ecText::DrawText
    add x23, x23, #0x30
    add w24, w24, #28
    add w22, w22, #1
    cmp w22, #6
    b.lt .Ltext_loop

.Ldraw_done:
    ldp x27, x28, [sp, #0x50]
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x70
    ret

// ---------------------------------------------------------------------------
// 触摸钩子：替换 CGameState::TouchBegin 入口前 4 条指令
// 入参：x0=state, s0=x, s1=y, w1=touch id
// ---------------------------------------------------------------------------
.global touch_hook
touch_hook:
    sub sp, sp, #0x40
    stp x29, x30, [sp, #0x20]
    stp x0, x1, [sp, #0x30]
    stp s0, s1, [sp, #0x10]
.ifdef BUNDLE_FEATURES
    mov w0, #0
    bl ext_18404c
    cbnz w0, .Ltouch_consumed
    ldp x0, x1, [sp, #0x30]
    ldp s0, s1, [sp, #0x10]
.endif

    adrp x2, ext_149ea8
    ldr x2, [x2, :lo12:ext_149ea8]
    cbz x2, .Ltouch_fallback
    ldrb w2, [x2, #0xc]
    cbz w2, .Ltouch_fallback
    ldr x2, [x0, #0x70]
    cbz x2, .Ltouch_fallback
    mov x0, x2
    bl ext_3d480
    cmp w0, #0
    b.ne .Ltouch_fallback

    ldp s0, s1, [sp, #0x10]
    fcvtzs w2, s0
    fcvtzs w3, s1
    sub w4, w2, #4
    cmp w4, #148
    b.hs .Ltouch_fallback
    sub w5, w3, #44
    cmp w5, #168
    b.hs .Ltouch_fallback
    mov w6, #28
    udiv w7, w5, w6
    adrp x8, ext_17adc0
    str w7, [x8, :lo12:ext_17adc0]

.Ltouch_consumed:
    ldp s0, s1, [sp, #0x10]
    ldp x0, x1, [sp, #0x30]
    ldp x29, x30, [sp, #0x20]
    add sp, sp, #0x40
    ret

.Ltouch_fallback:
    ldp s0, s1, [sp, #0x10]
    ldp x0, x1, [sp, #0x30]
    ldp x29, x30, [sp, #0x20]
    add sp, sp, #0x40
    b tramp_touch_begin

// ---------------------------------------------------------------------------
// TouchBegin 原始前 4 条指令 + 跳回 0x4a224
// ---------------------------------------------------------------------------
.global tramp_touch_begin
tramp_touch_begin:
    stp x29, x30, [sp, #-0x80]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    adrp x20, ext_149000        // 原指令目标 0x149000
    b ext_4a224

// ---------------------------------------------------------------------------
// 静态数据
// ---------------------------------------------------------------------------
.balign 4
circle_blocks:
    .byte -1, -2                // 中央十人队
    .byte -7, -2                // 前（敌方向）十人队
    .byte 5, -2                 // 后十人队
    .byte -1, -9                // 上十人队
    .byte -1, 5                 // 下十人队

.balign 16
form_strings:
    .asciz "坚阵 81"
    .balign 16
    .asciz "枪阵 100"
    .balign 16
    .asciz "长阵 80"
    .balign 16
    .asciz "箭形阵 100"
    .balign 16
    .asciz "人形阵 71"
    .balign 16
    .asciz "圆阵 50"
    .balign 16
