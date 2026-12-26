// 《要塞围城》arm64 攻城与占领注入代码（写入 .so 代码洞 0x800a0）
// 功能：替换 CUnit::DoAI 中 0x72cfc 处的 bl CActionAI::UnitMainCore 调用，在保留原自动索敌的基础上
//       增加「玩家下令攻打敌方建筑（camp==2 CBuilding）」与「敌方城池全灭后占领生成玩家基地」。
//
// 设计要点：
//   1. 攻城指令拦截：在 CActionAI 命令队列中找到属于本单位的首条指令；若目标格上是存活的
//      camp==2 建筑（CBuilding，type==3，dead==0），把该条目从队列移除，将目标格坐标记入
//      CUnit 尾部未使用字节 +0x441/+0x442（+0x443 为有效标志），再由 siege_handle 处理。
//   2. siege_handle：按 obj+0x10/+0x14 原点与 obj+0x18/+0x1c 宽高算本单位格到建筑足迹的
//      矩形最小格距平方，与 trunc(UnitDef+0x30 攻击射程^2)（至少 2，允许斜向相邻）比较：
//        - 在射程内：直接写 attack 状态（+0x64=0x10，+0x70/71=最近足迹格，+0x2d0=0，
//          +0x60=0xc3，+0x68=-1，+0x6c=0）后直接 ret 回 DoAI（不调 UnitMainCore，
//          避免其空目标校验清空状态）；之后由原生 DoAI→Attack→OnAttack→MeleeAttack/
//          RangeAttack 对 camp==2 建筑造成伤害。
//        - 不在射程内：移动中(2/4)交回原 UnitMainCore 继续沿路径推进；空闲时调用
//          CActionAI::SerPlayerOrder 向建筑格下指令，由原 PlayerNodeListOrder 重定位到
//          建筑旁空闲可达格并生成移动态，到达后再进入攻击态。
//   3. 自动索敌：无玩家指令、无攻城意图且空闲时，先按原逻辑找 300 像素内最近敌单位；
//      无近敌（弓手超射程视为无近敌）时在 ±12 格包围盒内找最近 camp==2 存活建筑并设意图。
//   4. 占领：每次 DoAI 入口调用 siege_tick，按场景指针维护 bss 尾页状态机
//      （0x17adc8 起：scene、state、候选数、占领坐标、候选表）。发现敌方建筑后进入
//      state=1 并记录建筑原点候选；全图再无存活 camp==2 建筑时调用原 CScene::SetGridElment
//      以 type=4 / id=150 在候选原点附近（切比雪夫环半径 0..6 由近及远重试）放置玩家
//      Wooden Keep 基地，全部失败则以 type=2 / id=110 放置 Big Church；成功后 state=2。
//      场景指针变化视为新关卡并重置状态。
// 约定：所有外部代码/数据地址写成 ext_<虚拟地址> 符号，经 .rela.text 重定位由
//       patch_arm64.py 在最终加载地址处回填：函数调用用 bl/b ext_xxx，全局数据用
//       adrp ext_xxx + :lo12:ext_xxx；禁止 ldr xN, =绝对地址 字面池（ASLR 下裸 VA 会
//       落在未映射页导致 SIGSEGV）。本地标签用相对分支。

.text
.global auto_hook
auto_hook:
    stp x29, x30, [sp, #-0x80]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    stp x27, x28, [sp, #0x50]
    str x1, [sp, #0x60]         // 保存 unit 供尾调恢复 x1

    mov x19, x1                 // unit

    // 全局占领状态机：检测敌方城池是否已全灭并执行占领
    bl siege_tick

    // 仅处理玩家阵营 camp==1
    ldr w0, [x19, #0x50]
    cmp w0, #1
    b.ne .Lcore

    // 城墙上的单位维持原守城逻辑，不参与攻城/自动出击
    ldrb w0, [x19, #0x43e]
    cbnz w0, .Lcore

    // 兵种过滤：7(号令)、8 以及 0xb 以上不参与自动进攻与攻城
    ldr w0, [x19, #0x2d8]
    cmp w0, #7
    b.eq .Lcore
    cmp w0, #8
    b.eq .Lcore
    cmp w0, #0xa
    b.hi .Lcore

    // 扫描命令队列：查找属于本单位的首条指令
    adrp x16, ext_1497a8        // g_AI（CActionAI 静态对象指针）
    ldr x20, [x16, :lo12:ext_1497a8]
    cbz x20, .Lcore
    ldr x21, [x20]              // vector begin
    ldr x22, [x20, #8]          // vector end
.Lscan_cmd:
    cmp x21, x22
    b.hs .Lno_cmd
    ldr x0, [x21, #8]           // 元素内 CUnit* 位于 +8
    cmp x0, x19
    b.eq .Lcmd_found
    add x21, x21, #0x10
    b .Lscan_cmd

.Lcmd_found:
    ldr w23, [x21]              // 目标格 gx
    ldr w24, [x21, #4]          // 目标格 gy
    mov w0, w23
    mov w1, w24
    bl siege_target_info        // 目标格是否为存活 camp==2 建筑
    cbz w0, .Lcmd_not_siege
    // 记录攻城意图到 CUnit 尾部空闲字节
    strb w23, [x19, #0x441]
    strb w24, [x19, #0x442]
    mov w0, #1
    strb w0, [x19, #0x443]
    // 从命令队列移除该条目（复刻 PlayerNodeListOrder 的 memmove 删除）
    ldr x22, [x20, #8]          // 重新读取 vector end
    add x1, x21, #0x10
    subs x2, x22, x1
    b.le .Lrm_done
    mov x0, x21
    bl ext_3c9c0                // memmove
.Lrm_done:
    sub x22, x22, #0x10
    str x22, [x20, #8]
    b .Lsiege_handle

.Lcmd_not_siege:
    // 普通指令：清除旧攻城意图，交由原 PlayerNodeListOrder 处理队列条目
    strb wzr, [x19, #0x443]
    b .Lcore

.Lno_cmd:
    // 有攻城意图则继续执行攻城流程
    ldrb w0, [x19, #0x443]
    cbnz w0, .Lsiege_handle
    // 仅空闲状态（1）自动索敌；移动(2/4)、攻击(0x10)等由原逻辑维持
    ldr w0, [x19, #0x64]
    cmp w0, #1
    b.ne .Lcore
    // 错误倒计时期间不重复下单，避免每帧刷错误提示
    ldrb w0, [x19, #0x2cd]
    cbnz w0, .Lcore
    b .Lauto_target

// ---- 攻城意图处理：在射程内直接攻击建筑，否则寻路接近 ----
.Lsiege_handle:
    ldrb w0, [x19, #0x441]
    ldrb w1, [x19, #0x442]
    bl siege_target_info
    cbz w0, .Lintent_clear      // 目标已毁或不再是敌方建筑
    // siege_target_info 输出：x1=obj, w2=ox, w3=oy, w4=gw, w5=gh
    mov w6, w2                  // ox
    mov w7, w3                  // oy
    mov w8, w4                  // gw
    mov w9, w5                  // gh
    ldr w10, [x19, #0x10]       // ux
    ldr w11, [x19, #0x14]       // uy
    // dx = max(ox - ux, ux - (ox+gw-1), 0)
    sub w12, w6, w10
    cmp w12, #0
    b.gt .sh_dx_ok
    add w13, w6, w8
    sub w13, w13, #1
    sub w12, w10, w13
    cmp w12, #0
    b.gt .sh_dx_ok
    mov w12, #0
.sh_dx_ok:
    // dy = max(oy - uy, uy - (oy+gh-1), 0)
    sub w13, w7, w11
    cmp w13, #0
    b.gt .sh_dy_ok
    add w14, w7, w9
    sub w14, w14, #1
    sub w13, w11, w14
    cmp w13, #0
    b.gt .sh_dy_ok
    mov w13, #0
.sh_dy_ok:
    mul w12, w12, w12
    madd w12, w13, w13, w12     // 格距平方
    ldr x1, [x19, #0x420]       // UnitDef*
    ldr s0, [x1, #0x30]         // 攻击射程（格）
    fmul s0, s0, s0
    fcvtzs w13, s0              // int(射程^2)
    cmp w13, #2
    b.ge .sh_range_ok
    mov w13, #2                 // 至少允许斜向相邻（dist^2<=2）
.sh_range_ok:
    cmp w13, w12
    b.lt .Lsiege_move
    // 在射程内：计算最近足迹格 tx/ty = clamp(u, origin, origin+size-1)
    add w13, w6, w8
    sub w13, w13, #1            // maxx
    mov w14, w10
    cmp w14, w6
    b.ge .sh_tx_chk
    mov w14, w6
    b .sh_tx_done
.sh_tx_chk:
    cmp w14, w13
    b.le .sh_tx_done
    mov w14, w13
.sh_tx_done:
    add w13, w7, w9
    sub w13, w13, #1            // maxy
    mov w15, w11
    cmp w15, w7
    b.ge .sh_ty_chk
    mov w15, w7
    b .sh_ty_done
.sh_ty_chk:
    cmp w15, w13
    b.le .sh_ty_done
    mov w15, w13
.sh_ty_done:
    // 写入原生攻击状态：空单位目标 + 目标格为最近足迹格，直接 ret 回 DoAI
    mov w0, #0x10
    str w0, [x19, #0x64]        // AI 状态 = 攻击
    strb w14, [x19, #0x70]      // 目标格 gx
    strb w15, [x19, #0x71]      // 目标格 gy
    str xzr, [x19, #0x2d0]      // 目标单位 = 空（打建筑格 obj）
    mov w0, #0xc3
    str w0, [x19, #0x60]        // 状态计时
    mov w0, #-1
    str w0, [x19, #0x68]        // 路径数 = -1
    str wzr, [x19, #0x6c]       // 路径索引 = 0
    b .Lret

.Lintent_clear:
    strb wzr, [x19, #0x443]
    b .Lcore

.Lsiege_move:
    // 正在移动(2/4)：交回原 UnitMainCore 沿路径继续推进
    ldr w0, [x19, #0x64]
    cmp w0, #2
    b.eq .Lcore
    cmp w0, #4
    b.eq .Lcore
    // 错误倒计时期间等待，避免重复下单
    ldrb w0, [x19, #0x2cd]
    cbnz w0, .Lcore
    // 向建筑格下达原生命令：PlayerNodeListOrder 会重定位到附近空闲可达格并寻路
    ldrb w2, [x19, #0x441]
    ldrb w3, [x19, #0x442]
    adrp x16, ext_1497a8
    ldr x0, [x16, :lo12:ext_1497a8]
    mov x1, x19
    bl ext_3b920                // CActionAI::SerPlayerOrder
    b .Lcore

// ---- 自动索敌：先找近敌单位，无近敌则找附近敌方建筑 ----
.Lauto_target:
    bl ext_3ea00                // CObjectManager::Instance
    cbz x0, .Lauto_building
    ldr s0, [x19, #0x54]        // 自身世界 x
    ldr s1, [x19, #0x58]        // 自身世界 y
    movz w16, #0x4396, lsl #16  // 300.0f（15 格搜索半径）；不可用 w0，x0 是 this
    fmov s2, w16
    bl ext_3f770                // CObjectManager::FindEnemyUnit(this,x,y,maxDist)
    cbz x0, .Lauto_building
    mov x8, x0                  // 目标 CUnit*
    // 弓手(4/5)沿用原逻辑：仅在射程内攻击，不自动追击
    ldr w0, [x19, #0x2d8]
    sub w0, w0, #4
    cmp w0, #1
    b.hi .Lorder_enemy
    ldr x2, [x19, #0x420]       // UnitDef*
    ldr s0, [x2, #0x30]
    fmul s0, s0, s0
    fcvtzs w4, s0               // int(射程^2)
    ldr w2, [x19, #0x10]
    ldr w3, [x19, #0x14]
    ldr w5, [x8, #0x10]
    ldr w6, [x8, #0x14]
    sub w2, w5, w2
    sub w3, w6, w3
    mul w2, w2, w2
    madd w2, w3, w3, w2
    cmp w4, w2
    b.lt .Lauto_building        // 弓手超射程：改看附近敌方建筑
.Lorder_enemy:
    ldr w2, [x8, #0x10]         // 目标 gx
    ldr w3, [x8, #0x14]         // 目标 gy
    adrp x16, ext_1497a8
    ldr x0, [x16, :lo12:ext_1497a8]
    mov x1, x19
    bl ext_3b920
    b .Lcore

.Lauto_building:
    bl find_near_building       // x19=unit；返回 w0=1, w1=gx, w2=gy
    cbz w0, .Lcore
    strb w1, [x19, #0x441]
    strb w2, [x19, #0x442]
    mov w0, #1
    strb w0, [x19, #0x443]
    b .Lsiege_handle

// ---- 公共出口 ----
.Lret:
    // 直接返回 DoAI（不调用 UnitMainCore），用于已写入攻击状态的情况
    ldp x27, x28, [sp, #0x50]
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x80
    ret

.Lcore:
    // 恢复寄存器后尾调原 CActionAI::UnitMainCore(g_AI, unit)
    ldr x1, [sp, #0x60]
    ldp x27, x28, [sp, #0x50]
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x80
    adrp x16, ext_1497a8
    ldr x0, [x16, :lo12:ext_1497a8]  // g_AI
    b ext_3e060                 // CActionAI::UnitMainCore

// =====================================================================
// get_cell: w0=gx, w1=gy -> x0=网格单元指针，越界或空行返回 0
// 仅使用 x0-x5、x16，不破坏 x6-x15 与 callee-saved 寄存器
// =====================================================================
get_cell:
    adrp x16, ext_1497a8
    ldr x2, [x16, :lo12:ext_1497a8]  // g_AI
    cbz x2, .gc_null
    ldr w3, [x2, #0x400]        // gw
    cmp w0, w3
    b.hs .gc_null
    ldr w3, [x2, #0x404]        // gh
    cmp w1, w3
    b.hs .gc_null
    ldr x3, [x2, #0x3f8]        // rows
    cbz x3, .gc_null
    uxtw x4, w1
    ldr x3, [x3, x4, lsl #3]    // row = rows[gy]
    cbz x3, .gc_null
    uxtw x4, w0
    mov x5, #0x28               // 每格 40 字节
    madd x0, x4, x5, x3
    ret
.gc_null:
    mov x0, #0
    ret

// =====================================================================
// siege_target_info: w0=gx, w1=gy
// 返回 w0=1 表示该格上是存活的 camp==2 CBuilding，并输出：
//   x1=obj, w2=ox, w3=oy, w4=gw(x 宽), w5=gh(y 高)
// 否则 w0=0。仅使用 x0-x6、x16。
// =====================================================================
siege_target_info:
    stp x29, x30, [sp, #-0x20]!
    mov x29, sp
    bl get_cell
    cbz x0, .sti_bad
    ldr x1, [x0, #8]            // 格上对象
    cbz x1, .sti_bad
    ldr w6, [x1, #0xc]          // 对象类型
    cmp w6, #3                  // CBuilding
    b.ne .sti_bad
    ldrb w6, [x1, #0x28]        // 死亡标记
    cbnz w6, .sti_bad
    ldr w6, [x1, #0x64]         // camp
    cmp w6, #2
    b.ne .sti_bad
    ldr w2, [x1, #0x10]         // 原点 x
    ldr w3, [x1, #0x14]         // 原点 y
    ldr w4, [x1, #0x18]         // 宽
    ldr w5, [x1, #0x1c]         // 高
    cmp w4, #0
    b.le .sti_bad
    cmp w5, #0
    b.le .sti_bad
    mov w0, #1
    ldp x29, x30, [sp], #0x20
    ret
.sti_bad:
    mov w0, #0
    ldp x29, x30, [sp], #0x20
    ret

// =====================================================================
// find_near_building: x19=unit（调用者保存）
// 在本单位格 ±12 格包围盒内找最近的存活 camp==2 建筑格
// 返回 w0=1 时 w1=gx, w2=gy；未找到 w0=0
// =====================================================================
find_near_building:
    stp x29, x30, [sp, #-0x60]!
    mov x29, sp
    stp x20, x21, [sp, #0x10]
    stp x22, x23, [sp, #0x20]
    stp x24, x25, [sp, #0x30]
    stp x26, x27, [sp, #0x40]
    str x28, [sp, #0x50]
    adrp x16, ext_1497a8
    ldr x0, [x16, :lo12:ext_1497a8]
    cbz x0, .fnb_none
    ldr w20, [x0, #0x400]       // gw
    ldr w21, [x0, #0x404]       // gh
    ldr x22, [x0, #0x3f8]       // rows
    cbz x22, .fnb_none
    ldr w23, [x19, #0x10]       // ux
    ldr w24, [x19, #0x14]       // uy
    // 包围盒边界
    sub w0, w23, #12
    cmp w0, #0
    csel w0, w0, wzr, gt        // wx0
    add w1, w23, #12
    sub w2, w20, #1
    cmp w1, w2
    csel w1, w1, w2, lt         // wx1
    sub w3, w24, #12
    cmp w3, #0
    csel w3, w3, wzr, gt        // wy0
    add w4, w24, #12
    sub w5, w21, #1
    cmp w4, w5
    csel w4, w4, w5, lt         // wy1
    mov w25, w0
    mov w26, w1
    mov w27, w3
    mov w28, w4
    mov w9, #0x7fffffff         // best_d2
    mov w10, #-1                // best_x
    mov w11, #-1                // best_y
    mov w12, w27                // y
.fnb_y:
    cmp w12, w28
    b.gt .fnb_done
    uxtw x0, w12
    ldr x14, [x22, x0, lsl #3]  // row
    cbz x14, .fnb_y_next
    uxtw x0, w25
    mov x1, #0x28
    madd x15, x0, x1, x14       // cell = row + wx0*0x28
    mov w13, w25                // x
.fnb_x:
    cmp w13, w26
    b.gt .fnb_y_next
    ldr w0, [x15]               // flags
    tbz w0, #6, .fnb_x_next     // 0x40 building 标志
    ldr x1, [x15, #8]
    cbz x1, .fnb_x_next
    ldr w0, [x1, #0xc]
    cmp w0, #3
    b.ne .fnb_x_next
    ldr w0, [x1, #0x64]
    cmp w0, #2
    b.ne .fnb_x_next
    ldrb w0, [x1, #0x28]
    cbnz w0, .fnb_x_next
    // 与自身格距离平方
    sub w2, w13, w23
    sub w3, w12, w24
    mul w2, w2, w2
    madd w2, w3, w3, w2
    cmp w2, w9
    b.ge .fnb_x_next
    mov w9, w2
    mov w10, w13
    mov w11, w12
.fnb_x_next:
    add x15, x15, #0x28
    add w13, w13, #1
    b .fnb_x
.fnb_y_next:
    add w12, w12, #1
    b .fnb_y
.fnb_done:
    cmp w10, #0
    b.lt .fnb_none
    mov w0, #1
    mov w1, w10
    mov w2, w11
    b .fnb_ret
.fnb_none:
    mov w0, #0
.fnb_ret:
    ldr x28, [sp, #0x50]
    ldp x26, x27, [sp, #0x40]
    ldp x24, x25, [sp, #0x30]
    ldp x22, x23, [sp, #0x20]
    ldp x20, x21, [sp, #0x10]
    ldp x29, x30, [sp], #0x60
    ret

// =====================================================================
// city_scan: w0=mode（0=全图扫描并收集建筑原点候选；1=找到即提前返回）
// 返回 w0=1 表示存在至少一座存活 camp==2 建筑，否则 0
// mode=0 时把每座建筑原点按 {byte x, byte y} 追加到状态区候选表（最多 48 个）
// =====================================================================
city_scan:
    stp x29, x30, [sp, #-0x50]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    mov w19, w0
    adrp x16, ext_1497a8
    ldr x20, [x16, :lo12:ext_1497a8]
    cbz x20, .cs_none
    ldr w21, [x20, #0x400]      // gw
    ldr w22, [x20, #0x404]      // gh
    ldr x23, [x20, #0x3f8]      // rows
    cbz x23, .cs_none
    adrp x24, ext_17adc8
    add x24, x24, :lo12:ext_17adc8  // 状态区基址
    mov w25, #0                 // found
    mov w12, #0                 // y
.cs_y:
    cmp w12, w22
    b.ge .cs_end
    uxtw x0, w12
    ldr x13, [x23, x0, lsl #3]  // row
    cbz x13, .cs_y_next
    mov x14, x13                // cell ptr
    mov w11, #0                 // x
.cs_x:
    cmp w11, w21
    b.ge .cs_y_next
    ldr w0, [x14]
    tbz w0, #6, .cs_x_next      // flags 0x40 building
    ldr x1, [x14, #8]
    cbz x1, .cs_x_next
    ldr w0, [x1, #0xc]
    cmp w0, #3
    b.ne .cs_x_next
    ldr w0, [x1, #0x64]
    cmp w0, #2
    b.ne .cs_x_next
    ldrb w0, [x1, #0x28]
    cbnz w0, .cs_x_next
    mov w25, #1
    cbnz w19, .cs_end           // mode=1 找到即返回
    // 仅记录建筑原点格，避免同一建筑重复入表
    ldr w0, [x1, #0x10]
    cmp w0, w11
    b.ne .cs_x_next
    ldr w0, [x1, #0x14]
    cmp w0, w12
    b.ne .cs_x_next
    ldr w0, [x24, #0x0c]        // cand_count
    cmp w0, #48
    b.ge .cs_x_next
    add w2, w0, #1
    str w2, [x24, #0x0c]
    add x2, x24, #0x18
    add x2, x2, w0, uxtw #2     // 候选条目 = base + 0x18 + idx*4
    strb w11, [x2]              // x
    strb w12, [x2, #1]          // y
.cs_x_next:
    add x14, x14, #0x28
    add w11, w11, #1
    b .cs_x
.cs_y_next:
    add w12, w12, #1
    b .cs_y
.cs_end:
    mov w0, w25
    b .cs_ret
.cs_none:
    mov w0, #0
.cs_ret:
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x50
    ret

// =====================================================================
// capture_city: x0=状态区基址
// 在候选原点附近（±1 格 3×3 重试）用原 CScene::SetGridElment 生成玩家基地
// （type=4, id=150 Wooden Keep）；全部失败再尝试 type=2, id=110 Big Church。
// 成功时把最终放置坐标写回状态区 +0x10/+0x14。
// =====================================================================
capture_city:
    stp x29, x30, [sp, #-0x60]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    stp x27, x28, [sp, #0x50]
    mov x19, x0                 // 状态区基址
    adrp x16, ext_149770
    ldr x20, [x16, :lo12:ext_149770]  // CScene*
    cbz x20, .cap_ret
    ldr w21, [x19, #0x0c]       // cand_count
    cbz w21, .cap_ret

    // ---- 第一轮：玩家基地 Wooden Keep（type=4, id=150） ----
    // 对每个候选原点按切比雪夫环半径 0..6 由近及远搜索（应对帐篷位于狭窄地形如 map01 的情况）
    mov w22, #0                 // 候选索引
.cap_cand1:
    cmp w22, w21
    b.ge .cap_church
    add x0, x19, #0x18
    add x0, x0, w22, uxtw #2
    ldrb w23, [x0]              // cx
    ldrb w24, [x0, #1]          // cy
    mov w25, #0                 // 环半径 r
.cap_r1:
    cmp w25, #6
    b.gt .cap_cand1_next
    neg w26, w25                // dx = -r
.cap_dx1:
    cmp w26, w25
    b.gt .cap_r1_next
    neg w27, w25                // dy = -r
.cap_dy1:
    cmp w27, w25
    b.gt .cap_dx1_next
    // 仅处理 max(|dx|,|dy|)==r 的环上格
    mov w0, w26
    cmp w0, #0
    b.ge .cap_abs1x
    neg w0, w0
.cap_abs1x:
    mov w1, w27
    cmp w1, #0
    b.ge .cap_abs1y
    neg w1, w1
.cap_abs1y:
    cmp w0, w1
    csel w0, w0, w1, gt
    cmp w0, w25
    b.ne .cap_dy1_next
    add w1, w23, w26            // tx
    add w2, w24, w27            // ty
    cmp w1, #0
    b.lt .cap_dy1_next
    cmp w2, #0
    b.lt .cap_dy1_next
    mov x0, x20                 // scene
    mov w3, #4                  // MAP_ELEMENT_TYPE base
    mov w4, #150                // Wooden Keep
    movz w5, #0x3f80, lsl #16   // 1.0f（百分比血量）
    fmov s0, w5
    mov w5, #0                  // flag
    bl ext_3bd20                // CScene::SetGridElment
    // 验证：目标格 flags 带 0x200 且 obj 非空
    add w0, w23, w26
    add w1, w24, w27
    bl get_cell
    cbz x0, .cap_dy1_next
    ldr w2, [x0]
    tst w2, #0x200
    b.eq .cap_dy1_next
    ldr x2, [x0, #8]
    cbz x2, .cap_dy1_next
    add w2, w23, w26
    add w3, w24, w27
    str w2, [x19, #0x10]
    str w3, [x19, #0x14]
    b .cap_ret
.cap_dy1_next:
    add w27, w27, #1
    b .cap_dy1
.cap_dx1_next:
    add w26, w26, #1
    b .cap_dx1
.cap_r1_next:
    add w25, w25, #1
    b .cap_r1
.cap_cand1_next:
    add w22, w22, #1
    b .cap_cand1

    // ---- 第二轮：大教堂 Big Church（type=2, id=110） ----
.cap_church:
    mov w22, #0
.cap_cand2:
    cmp w22, w21
    b.ge .cap_ret
    add x0, x19, #0x18
    add x0, x0, w22, uxtw #2
    ldrb w23, [x0]
    ldrb w24, [x0, #1]
    mov w25, #0
.cap_r2:
    cmp w25, #6
    b.gt .cap_cand2_next
    neg w26, w25
.cap_dx2:
    cmp w26, w25
    b.gt .cap_r2_next
    neg w27, w25
.cap_dy2:
    cmp w27, w25
    b.gt .cap_dx2_next
    mov w0, w26
    cmp w0, #0
    b.ge .cap_abs2x
    neg w0, w0
.cap_abs2x:
    mov w1, w27
    cmp w1, #0
    b.ge .cap_abs2y
    neg w1, w1
.cap_abs2y:
    cmp w0, w1
    csel w0, w0, w1, gt
    cmp w0, w25
    b.ne .cap_dy2_next
    add w1, w23, w26
    add w2, w24, w27
    cmp w1, #0
    b.lt .cap_dy2_next
    cmp w2, #0
    b.lt .cap_dy2_next
    mov x0, x20
    mov w3, #2                  // MAP_ELEMENT_TYPE building
    mov w4, #110                // Big Church
    movz w5, #0x3f80, lsl #16
    fmov s0, w5
    mov w5, #0
    bl ext_3bd20
    add w0, w23, w26
    add w1, w24, w27
    bl get_cell
    cbz x0, .cap_dy2_next
    ldr x2, [x0, #8]
    cbz x2, .cap_dy2_next
    ldr w3, [x2, #0xc]
    cmp w3, #3
    b.ne .cap_dy2_next
    add w2, w23, w26
    add w3, w24, w27
    str w2, [x19, #0x10]
    str w3, [x19, #0x14]
    b .cap_ret
.cap_dy2_next:
    add w27, w27, #1
    b .cap_dy2
.cap_dx2_next:
    add w26, w26, #1
    b .cap_dx2
.cap_r2_next:
    add w25, w25, #1
    b .cap_r2
.cap_cand2_next:
    add w22, w22, #1
    b .cap_cand2
.cap_ret:
    ldp x27, x28, [sp, #0x50]
    ldp x25, x26, [sp, #0x40]
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x60
    ret

// =====================================================================
// siege_tick: 全局占领状态机（每次 DoAI 入口调用）
// 状态区 0x17adc8：
//   +0x00 u64 scene_seen
//   +0x08 u32 state（0=未发现敌城；1=敌城存在；2=已占领）
//   +0x0c u32 cand_count
//   +0x10 u32 cap_x
//   +0x14 u32 cap_y
//   +0x18 候选表（每项 4 字节：x, y, 0, 0；最多 48 项）
// =====================================================================
siege_tick:
    stp x29, x30, [sp, #-0x40]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    adrp x16, ext_149770
    ldr x19, [x16, :lo12:ext_149770]  // CScene*
    cbz x19, .st_ret
    adrp x20, ext_17adc8
    add x20, x20, :lo12:ext_17adc8
    ldr x0, [x20]               // scene_seen
    cmp x0, x19
    b.eq .st_same
    // 场景变化（新关卡）：重置状态与候选表
    str x19, [x20]
    str wzr, [x20, #8]
    str wzr, [x20, #0x0c]
.st_same:
    ldr w0, [x20, #8]
    cmp w0, #1
    b.eq .st_alive
    cmp w0, #2
    b.eq .st_captured
    // state==0：首次全图扫描，记录候选并判断是否存在敌方建筑
    mov w0, #0
    bl city_scan
    cbz w0, .st_ret
    mov w0, #1
    str w0, [x20, #8]
    b .st_ret
.st_alive:
    // state==1：只检测是否仍有存活敌方建筑
    mov w0, #1
    bl city_scan
    cbnz w0, .st_ret
    // 敌方城池全灭：执行占领并转入 state=2
    mov x0, x20
    bl capture_city
    mov w0, #2
    str w0, [x20, #8]
    b .st_ret
.st_captured:
    // state==2：重新扫描；若又出现敌方建筑（同一场景重开等）则视为新战役
    str wzr, [x20, #0x0c]
    mov w0, #0
    bl city_scan
    cbz w0, .st_ret
    mov w0, #1
    str w0, [x20, #8]
.st_ret:
    ldp x23, x24, [sp, #0x30]
    ldp x21, x22, [sp, #0x20]
    ldp x19, x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x40
    ret
