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
//   3. 自动索敌：无玩家指令、无攻城意图且空闲时，全图查找最近敌单位（不限 300px 射程，
//      弓手等所有兵种统一追击）；全图无存活敌单位时，遍历攻城状态区候选表找全图最近
//      camp==2 存活建筑并设意图（不再限制 ±12 格包围盒）。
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
    // 攻击中(0x10)且仍有目标：交回原 UnitMainCore 校验目标并维持攻击
    ldr w0, [x19, #0x64]
    cmp w0, #0x10
    b.eq .Lnc_atk
    // 移动中(2/4)且有路径：交回原 UnitMainCore 沿路径推进
    cmp w0, #2
    b.eq .Lnc_move
    cmp w0, #4
    b.eq .Lnc_move
    // 死亡(0x2000)/攻城就位(0x4000)状态交回原逻辑
    cmp w0, #0x2000
    b.eq .Lcore
    cmp w0, #0x4000
    b.eq .Lcore
    // 其余（空闲含冷却锁定、巡逻 0x20/0x1000 等）：重新索敌
    b .Lnc_retarget
.Lnc_atk:
    ldr x1, [x19, #0x2d0]
    cbnz x1, .Lcore
    b .Lnc_retarget
.Lnc_move:
    ldr w1, [x19, #0x68]
    cmn w1, #1
    b.ne .Lcore
.Lnc_retarget:
    // 清除攻击冷却锁(+0x35c)与寻路错误倒计时(+0x2cd)，保证每轮 DoAI 都能响应敌人
    strb wzr, [x19, #0x35c]
    strb wzr, [x19, #0x2cd]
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

// ---- 自动索敌：全图找最近敌单位，无存活敌单位则全图找最近敌方建筑 ----
.Lauto_target:
    bl ext_3ea00                // CObjectManager::Instance
    cbz x0, .Lauto_building
    ldr s0, [x19, #0x54]        // 自身世界 x
    ldr s1, [x19, #0x58]        // 自身世界 y
    movz w16, #0x4980, lsl #16  // 1048576.0f（2^20，远超 96x60 大地图对角 2264 像素，等价全图搜索）
    fmov s2, w16
    bl ext_3f770                // CObjectManager::FindEnemyUnit(this,x,y,maxDist)
    cbz x0, .Lauto_building
    ldr w2, [x0, #0x10]         // 目标 gx
    ldr w3, [x0, #0x14]         // 目标 gy
    // 地图外（负坐标）敌人不追：原版寻路只对地图内目标格写攻击态，追过去只会卡在边界空砍
    orr w4, w2, w3
    tbnz w4, #0x1f, .Lauto_building
    adrp x16, ext_1497a8
    ldr x16, [x16, :lo12:ext_1497a8]
    mov x1, x19
    mov x0, x16
    bl ext_3b920                // CActionAI::SerPlayerOrder(g_AI, unit, enemy_gx, enemy_gy)
    b .Lcore

// 全图查找最近存活 camp==2 建筑：遍历攻城状态区候选表（siege_tick 已按场景维护）
// 输入 x19=unit；返回 w0=1 时 w1=gx, w2=gy；未找到 w0=0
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
// 遍历攻城状态区候选表（siege_tick 已按当前场景收集全部 camp==2 建筑原点），
// 校验存活后返回全图最近的一座建筑格；不再限定 ±12 格范围。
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
    adrp x16, ext_17adc8
    add x20, x16, :lo12:ext_17adc8  // 攻城状态区基址
    ldr w21, [x20, #0x0c]       // 候选数
    cbz w21, .fnb_none
    ldr w22, [x19, #0x10]       // ux
    ldr w23, [x19, #0x14]       // uy
    mov w24, #0x7fffffff        // best_d2
    mov w25, #-1                // best_x
    mov w26, #-1                // best_y
    mov w27, #0                 // i
    add x28, x20, #0x18         // 候选表
.fnb_loop:
    cmp w27, w21
    b.ge .fnb_done
    ldrb w0, [x28]
    ldrb w1, [x28, #1]
    bl siege_target_info        // 仍在原格且为存活 camp==2 建筑才有效
    cbz w0, .fnb_next
    ldrb w0, [x28]
    ldrb w1, [x28, #1]
    sub w2, w0, w22
    sub w3, w1, w23
    mul w2, w2, w2
    madd w2, w3, w3, w2
    cmp w2, w24
    b.ge .fnb_next
    mov w24, w2
    mov w25, w0
    mov w26, w1
.fnb_next:
    add x28, x28, #4
    add w27, w27, #1
    b .fnb_loop
.fnb_done:
    cmp w25, #0
    b.lt .fnb_none
    mov w0, #1
    mov w1, w25
    mov w2, w26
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

// =====================================================================
// FindMapKeyElement 表写越界守卫（修复大地图多 base 足迹导致的崩溃）
//
// 原版 CActionAI::FindMapKeyElement（0x7879c）第二阶段把 0x200（base）格
// 包围盒内每格写入 CActionAI+0x2a8 起的固定表（每项 8 字节，行步长 6，
// idx=(y-y0+1)*6+(x-x0+1)，x0/y0 为盒子左上格）。原版仅假设单个 5x4 城堡，
// 最大 idx=36；大地图出现多个 base 足迹时盒子跨度 65~84 格，idx 可达 222，
// 越界覆写 +0x3f8(rows 指针)/+0x400(gw)/+0x404(gh)/+0x408(起点)/+0x418
// (盒子原点)/+0x420(盒子宽高) 及路径数组，导致 0x78a00 解引用与 OpenNote
// 写 0xffff 崩溃。全二进制无任何读取该表的代码，故仅需阻止越界写。
//
// 两个入口替换两处 str 对（0x78a2c/0x78a30 与 0x78a88/0x78a8c）：
//   - 目标地址 x0 = x19 + idx*8；delta = x0 - x19；仅 delta <= 0x140
//     （idx <= 40，表项 0..40 位于 0x2a8..0x3ef，0x3f0 起为状态字节）时写入；
//   - 原 str 对之后紧跟依赖标志位的分支（0x78a34 b.eq 依赖 0x78a20 的
//     cmp w1,w5-1；0x78a90 b.ge 依赖 0x78a78 的 cmp w3,w1），bl 返回后
//     必须恢复对应 cmp 标志；
//   - x30 在原函数 0x78a2c 之后为死值（0x789e4 每格重载），但 bl 会把 LR 写入
//     x30，故入口先用 sp 保存 LR，再用 x30 作临时寄存器，返回前恢复。
// =====================================================================
guard_pair1:
    str x30, [sp, #-16]!
    sub x30, x0, x19
    cmp x30, #0x140
    b.hi .gp1_skip
    str w1, [x0, #0x2a8]
    str w10, [x0, #0x2ac]
.gp1_skip:
    sub w30, w5, #1
    cmp w1, w30
    ldr x30, [sp], #16
    ret

guard_skip:
    str x30, [sp, #-16]!
    sub x30, x0, x19
    cmp x30, #0x140
    b.hi .gsk_skip
    str w4, [x0, #0x2a8]
    str w4, [x0, #0x2ac]
.gsk_skip:
    cmp w3, w1
    ldr x30, [sp], #16
    ret

// =====================================================================
// 尸体持久化与箭矢点燃（任务③）
//
// 原版：CUnit::Update（state 0x2000）每帧 bl OnDead（0x7385c）；OnDead 在死亡计时
// [0x36c] > 2.0 时结算金币并尾调 ChangeState(0x4000)（0x72898/0x7295c），
// ChangeState(0x4000) 移除单位并置 [0x28]=1，下一帧被 CObjectManager 回收。
// 改造：
//   1. 0x7385c 的 bl OnDead -> bl corpse_update：未燃烧时只在 [0x36c] <= 2.0 时尾调
//      OnDead；OnDead 结算后走 corpse_dead_tail 保留尸体并写 [0x444] = -1.0f 哨兵
//      （避免 OnDead 因 w2=(timer>2.0) 与动画无关而每帧重复结算金币）。
//   2. 燃烧倒计时存于 CUnit+0x444（原版无引用的 4 字节空隙）：0=未燃烧，>0=剩余秒数，
//      -1.0f=已结算未燃烧。箭矢命中尸体（corpse_arrow_hook）时置 3.0f 并挂
//      effect_burn.eff 到 [0x2f0] 特效槽（由 CUnit::Update 0x7373c 每帧 Update/IsLive
//      自动回收，CUnit::Render 0x70a6c 渲染）；倒计时归零后 ChangeState(0x4000) 移除。
//   3. 0x717ac 进入死亡状态时的 str s0,[x19,#0x36c] -> bl corpse_init：同时清零
//      [0x444]（每具新尸体从未燃烧开始）。
//   4. 0x7c610 箭矢落点处 ldr w3,[x19,#0x7c] -> bl corpse_arrow_hook：先按原版判断墙
//      反弹；否则扫落点格单位链表——有存活敌方（与原 GetGridEnemy 过滤一致）走原路径，
//      无活敌且有 state==0x2000 且 [0x444]<=0 的尸体则点燃并消耗箭矢（跳 0x7c560）。
// =====================================================================
corpse_update:
    ldr s1, [x0, #0x444]
    fmov s2, wzr
    fcmpe s1, s2
    b.gt .cu_burn
    // 未燃烧（0 或 -1.0f 哨兵）：死亡计时 <= 2.0 时继续原生 OnDead 动画/滑行/结算
    ldr s1, [x0, #0x36c]
    movz w16, #0x4000, lsl #16   // 2.0f
    fmov s2, w16
    fcmpe s1, s2
    b.le .cu_tail_ondead
    // 计时已过 2.0：若哨兵未写（0）则补写 -1.0f，之后不再进入 OnDead 重复结算
    ldr s1, [x0, #0x444]
    fmov s2, wzr
    fcmpe s1, s2
    b.ne .cu_settled
    movz w1, #0xbf80, lsl #16    // -1.0f 哨兵
    str w1, [x0, #0x444]
.cu_settled:
    mov w1, #1
    strb w1, [x0, #0x43f]
    ret
.cu_burn:
    fsub s1, s1, s0
    str s1, [x0, #0x444]
    fmov s2, wzr
    fcmpe s1, s2
    b.le .cu_remove
    mov w1, #1
    strb w1, [x0, #0x43f]
    ldr s1, [x0, #0x36c]
    movz w16, #0x4000, lsl #16
    fmov s2, w16
    fcmpe s1, s2
    b.gt .cu_ret
.cu_tail_ondead:
    b ext_3fed0                  // 尾调原生 OnDead（返回地址仍为 0x73860）
.cu_ret:
    ret
.cu_remove:
    mov w1, #0x4000
    b ext_3d440                  // ChangeState(0x4000)：原生移除并回收

corpse_dead_tail:
    // OnDead 两处结算尾部（0x72898/0x7295c 原 b ChangeState(0x4000)）：保留尸体
    mov w1, #1
    strb w1, [x0, #0x43f]
    ldr s1, [x0, #0x444]
    fmov s2, wzr
    fcmpe s1, s2
    b.ne .cdt_ret                // 燃烧中（>0）或已写哨兵：不动
    movz w1, #0xbf80, lsl #16    // -1.0f 哨兵：已结算、未燃烧
    str w1, [x0, #0x444]
.cdt_ret:
    ret

corpse_init:
    // ChangeState 0x717ac 调用（x19=unit）：进入 state 0x2000 时清零死亡计时与燃烧计时
    str wzr, [x19, #0x36c]
    str wzr, [x19, #0x444]
    ret

corpse_arrow_hook:
    // 替代 CFlyObject::Update 0x7c610 的 ldr w3,[x19,#0x7c]
    // x19=fly, x20=gy, x21=gx, x22=scene, x23=cell, x24=objtype, d8=dt
    stp x29, x30, [sp, #-0x20]!
    mov x29, sp
    // 墙反弹条件（原版 0x7c628-0x7c63c）：成立时直接走原路径反弹
    ldrb w0, [x23, #0x20]
    cbz w0, .cah_scan
    ldrb w0, [x19, #0x98]
    cbz w0, .cah_scan
    ldrb w0, [x19, #0x9a]
    cbnz w0, .cah_normal
.cah_scan:
    add x2, x23, #0x10          // 单位链表头地址
    ldr x3, [x2]                // 首个节点
    mov x6, #0                  // 尸体候选
    ldr w7, [x19, #0x7c]        // 箭矢阵营
.cah_loop:
    cmp x3, x2
    b.eq .cah_loop_end
    ldr x4, [x3, #0x10]         // CUnit*
    ldr w5, [x4, #0x30]         // hp
    cmp w5, #0
    b.le .cah_chk_corpse
    ldr w5, [x4, #0x2dc]        // state
    cmp w5, #0x2000
    b.eq .cah_chk_corpse
    cmp w5, #0x4000
    b.eq .cah_chk_corpse
    ldr w5, [x4, #0x50]         // camp
    cmp w5, w7
    b.eq .cah_normal            // 有存活敌方：交给原生 GetGridEnemy 命中
    b .cah_next
.cah_chk_corpse:
    ldr w5, [x4, #0x2dc]
    cmp w5, #0x2000
    b.ne .cah_next
    cbnz x6, .cah_next          // 已有候选
    ldr s1, [x4, #0x444]
    fmov s2, wzr
    fcmpe s1, s2
    b.gt .cah_next              // 已点燃
    mov x6, x4
.cah_next:
    ldr x3, [x3]
    b .cah_loop
.cah_loop_end:
    cbz x6, .cah_normal
    str x6, [sp, #0x10]
    movz w5, #0x4040, lsl #16   // 3.0f 燃烧时长
    str w5, [x6, #0x444]
    mov w5, #1
    strb w5, [x6, #0x43f]
    ldr x5, [x6, #0x2f0]
    cbz x5, .cah_create
    mov x0, x5
    bl ext_40080                // ecEffect::~ecEffect D1
    ldr x0, [sp, #0x10]
    ldr x0, [x0, #0x2f0]
    bl ext_3b4e0                // operator delete
    ldr x4, [sp, #0x10]
    str xzr, [x4, #0x2f0]
.cah_create:
    bl ext_3fda0                // ecEffectManager::Instance
    adrp x1, ext_103fa8
    add x1, x1, :lo12:ext_103fa8
    bl ext_3e300                // CreateEffect("effect_burn.eff")
    ldr x4, [sp, #0x10]
    str x0, [x4, #0x2f0]
    ldr s0, [x4, #0x54]         // 尸体 x
    ldr s1, [x4, #0x58]
    ldr s2, [x4, #0x5c]
    fsub s1, s1, s2             // 尸体脚底 y
    fmov s2, wzr
    fmov s3, wzr
    bl ext_3afe0                // ecEffect::FireAt(x, y, 0, 0)
    adrp x16, ext_149918
    ldr x0, [x16, :lo12:ext_149918]
    mov w1, #0x15
    mov w2, #0
    bl ext_3e5f0                // PlaySE(0x15, 0)
    adrp x16, ext_149918
    ldr x0, [x16, :lo12:ext_149918]
    mov w1, #0x16
    mov w2, #0
    bl ext_3e5f0                // PlaySE(0x16, 0)
    mov w0, #1
    strb w0, [x19, #0xc0]       // 箭矢已命中
    strb w0, [x19, #0x28]       // 标记销毁
    ldp x29, x30, [sp], #0x20
    b ext_7c560                 // 原生清理路径
.cah_normal:
    ldr w3, [x19, #0x7c]
    ldp x29, x30, [sp], #0x20
    ret
