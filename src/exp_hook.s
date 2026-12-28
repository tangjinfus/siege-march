// Combat XP uses independent lifetime records, not object-tail bytes.
// XP: damage * clamp(100+10*(target_lv-unit_lv),20,300)/100, plus
// 30+20*target_lv per enemy kill. Threshold is 50*(level+1).
// Unit records: 131072 x 32 bytes. Projectile records: 65536 x 32 bytes.
// Check opaque attacker key and lifetime generation before dereferencing it.
// External symbols use ext_<VA> relocations, never absolute literals.

.text

// =====================================================================
// unit_init_hook: 替代 CUnit::Init（0x71214）首条 stp x29,x30,[sp,#-0x30]!
// 由 0x71214 的 b 进入（不是 bl，x30 仍为 CreateUnit 的返回地址）。
// x0=this, x1=UnitDef*。清零尾部 24 位经验，重放被替换指令后跳回 0x71218。
// =====================================================================
.global unit_init_hook
unit_init_hook:
    stp x29, x30, [sp, #-0x20]!
    stp x0, x1, [sp, #0x10]
    bl unit_register
    ldp x0, x1, [sp, #0x10]
    ldp x29, x30, [sp], #0x20
    strb wzr, [x0, #0x443]
    str wzr, [x0, #0x444]
    stp x29, x30, [sp, #-0x30]!
    b ext_71218

// =====================================================================
// melee_exp_hook: 替代 CUnit::MeleeAttack 0x73188 的 bl CUnit::BeAttacked
// 返回地址 0x7318c；x19=attacker，x20=0x149000 页基（后续 0x73190 使用），
// x0=target，w1=伤害，s0/s1=浮点参数，w2=WEAPON_TYPE。必须保留 x19/x20。
// =====================================================================
.global melee_exp_hook
melee_exp_hook:
    stp x29, x30, [sp, #-0x50]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    mov x21, x0                 // target
    ldr w22, [x21, #0x30]       // hp_before
    bl ext_71d98                // CUnit::BeAttacked(原参数不变)
    str x0, [sp, #0x40]
    ldr w23, [x21, #0x30]       // hp_after
    mov w24, w23
    cmp w24, #0
    b.ge .Lme_clamp
    mov w24, #0
.Lme_clamp:
    subs w24, w22, w24          // dealt = hp_before - max(hp_after, 0)
    b.le .Lme_ret               // hp_before<=0 或 dealt<=0
.ifdef BUNDLE_FEATURES
    mov x0, x19
    mov x1, x21
    mov w2, w24
    cmp w23, #0
    cset w3, le
    bl ext_184010
.endif
    ldr w16, [x19, #0x50]
    cmp w16, #1
    b.ne .Lme_ret               // 仅我方攻击者
    ldr w16, [x21, #0x50]
    cmp w16, #2
    b.ne .Lme_ret               // 仅敌方目标
    mov x0, x19
    mov w1, w24
    ldr w2, [x21, #0x430]       // target_lv
    cmp w23, #0
    cset w3, le                 // killed = hp_after <= 0
    bl exp_award
.Lme_ret:
    ldr x0, [sp, #0x40]
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x29, x30, [sp], #0x50
    ret

// =====================================================================
// arrow_exp_hook: 替代 CFlyObject::Update 0x7c6ac / 0x7c7f8 的 bl CUnit::BeAttacked
// 返回地址分别为 0x7c6b0 / 0x7c7fc；x19=fly，w24 在路径 2 命中后需保留。
// 先以原参数调用 BeAttacked，再按 fly+0xc4 槽位找回攻击者结算经验。
// =====================================================================
.global arrow_exp_hook
arrow_exp_hook:
    stp x29, x30, [sp, #-0x60]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    mov x21, x0                 // target
    ldr w22, [x21, #0x30]       // hp_before
    bl ext_71d98                // CUnit::BeAttacked(原参数不变)
    str x0, [sp, #0x50]
    ldr w23, [x21, #0x30]       // hp_after
    mov w24, w23
    cmp w24, #0
    b.ge .Lae_clamp
    mov w24, #0
.Lae_clamp:
    subs w24, w22, w24
    b.le .Lae_ret               // hp_before<=0 或 dealt<=0
.ifdef BUNDLE_FEATURES
    mov x0, x19
    mov x1, x21
    mov w2, w24
    cmp w23, #0
    cset w3, le
    bl ext_184020
.endif
    ldr w16, [x21, #0x50]
    cmp w16, #2
    b.ne .Lae_ret               // 仅敌方目标
    // 读取箭矢攻击者槽位索引（-1 / >=2048 视为无效）
    ldr w25, [x19, #0xc4]
    mov w16, #0x10000
    cmp w25, w16
    b.hs .Lae_ret
    adrp x16, ext_17aea0
    ldr x26, [x16, :lo12:ext_17aea0]
    cbz x26, .Lae_ret           // 槽位表尚未分配
    uxtw x16, w25
    add x26, x26, x16, lsl #5   // entry = table + idx*32
    ldr x16, [x26]              // entry.fly
    cmp x16, x19
    b.ne .Lae_ret               // 槽位已被复用
    ldr x25, [x26, #16]         // generation at fire time
    ldr x26, [x26, #8]          // opaque attacker key, not yet safe to read
    cbz x26, .Lae_ret
    mov x0, x26
    mov w1, #0
    bl unit_meta_get            // never dereference a released pointer
    cbz x0, .Lae_ret
    ldr x16, [x0, #8]
    cmp x16, x25
    b.ne .Lae_ret               // address has been reused for another unit
    // vtable 校验：attacker 必须是 CUnit
    adrp x16, ext_149de0
    ldr x16, [x16, :lo12:ext_149de0]
    add x16, x16, #0x10
    ldr x0, [x26]
    cmp x0, x16
    b.ne .Lae_ret
    ldr w16, [x26, #0x50]
    cmp w16, #1
    b.ne .Lae_ret               // 仅我方攻击者
    ldr w16, [x26, #0x30]
    cmp w16, #0
    b.le .Lae_ret               // 攻击者已死亡
    ldr w16, [x26, #0x2dc]
    mov w0, #0x2000
    cmp w16, w0
    b.eq .Lae_ret               // 死亡状态
    mov w0, #0x4000
    cmp w16, w0
    b.eq .Lae_ret               // 移除中
    ldr x16, [x26, #0x420]
    cbz x16, .Lae_ret           // UnitDef 为空
    mov x0, x26
    mov w1, w24
    ldr w2, [x21, #0x430]       // target_lv
    cmp w23, #0
    cset w3, le
    bl exp_award
.Lae_ret:
    ldr x0, [sp, #0x50]
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x25, x26, [sp, #0x40]
    ldp x29, x30, [sp], #0x60
    ret

// =====================================================================
// fire_exp_hook: 替代 CUnit::RangeAttack 0x73364 的 bl CFlyObject::Fire
// 返回地址 0x73368；x0=fly，w1=camp，w2=伤害，w3=def；x19=attacker，x20=fly。
// 我方单位开火时写入槽位索引，否则清 -1（防止对象复用误算）。
// =====================================================================
.global fire_exp_hook
fire_exp_hook:
    stp x29, x30, [sp, #-0xd0]!
    mov x29, sp
    stp x0, x1, [sp, #0x10]
    stp x2, x3, [sp, #0x20]
    stp x4, x5, [sp, #0x30]
    stp x6, x7, [sp, #0x40]
    stp q0, q1, [sp, #0x50]
    stp q2, q3, [sp, #0x70]
    stp q4, q5, [sp, #0x90]
    stp q6, q7, [sp, #0xb0]
    cmp w1, #1
.ifdef BUNDLE_FEATURES
    b.eq .Lfe_track
    cmp w1, #2
    b.ne .Lfe_clear
.Lfe_track:
.else
    b.ne .Lfe_clear
.endif
    cbz x19, .Lfe_clear
    mov x1, x19                 // attacker
    bl exp_slot_set             // x0=fly
    b .Lfe_tail
.Lfe_clear:
    mov w16, #-1
    str w16, [x0, #0xc4]
.Lfe_tail:
    ldp q0, q1, [sp, #0x50]
    ldp q2, q3, [sp, #0x70]
    ldp q4, q5, [sp, #0x90]
    ldp q6, q7, [sp, #0xb0]
    ldp x0, x1, [sp, #0x10]
    ldp x2, x3, [sp, #0x20]
    ldp x4, x5, [sp, #0x30]
    ldp x6, x7, [sp, #0x40]
    ldp x29, x30, [sp], #0xd0
    b ext_7ca60                 // 尾调 CFlyObject::Fire

// =====================================================================
// fire_bldg_hook: 替代建筑开火 0x702c4 的 bl CFlyObject::Fire
// 返回地址 0x702c8；x21=建筑对象，x22=fly。建筑不属于玩家单位，清 -1。
// =====================================================================
.global fire_bldg_hook
fire_bldg_hook:
    mov w16, #-1
    str w16, [x0, #0xc4]
    b ext_7ca60

// =====================================================================
// exp_slot_set: x0=fly, x1=attacker
// 取/分配 2048 项槽位表，写入 (fly, attacker)，索引写入 fly+0xc4。
// 分配失败时 fly+0xc4 = -1。保存 x19-x23。
// =====================================================================
.global exp_slot_set
exp_slot_set:
    stp x29, x30, [sp, #-0x40]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    mov x19, x0                 // fly
    mov x20, x1                 // attacker
    mov x0, x20
    mov w1, #0
    bl unit_meta_get
    cbz x0, .Less_fail
    ldr x23, [x0, #8]           // stable lifetime generation
    adrp x16, ext_17aea0
    ldr x21, [x16, :lo12:ext_17aea0]
    cbnz x21, .Less_have_table
    mov w0, #0x10000            // 65536 * 32 = 2 MiB
    mov w1, #32
    bl ext_3c300                // calloc, no uninitialized slot reads
    cbz x0, .Less_fail
    mov x21, x0
    adrp x16, ext_17aea0
    str x21, [x16, :lo12:ext_17aea0]
.Less_have_table:
    adrp x16, ext_17aea8
    ldr w22, [x16, :lo12:ext_17aea8]   // 下一个索引
    add w17, w22, #1
    and w17, w17, #0xffff
    str w17, [x16, :lo12:ext_17aea8]
    uxtw x16, w22
    add x16, x21, x16, lsl #5
    str x19, [x16]
    str x20, [x16, #8]
    str x23, [x16, #16]
    str w22, [x19, #0xc4]
    b .Less_ret
.Less_fail:
    mov w16, #-1
    str w16, [x19, #0xc4]
.Less_ret:
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x29, x30, [sp], #0x40
    ret

// =====================================================================
// exp_award: x0=attacker, w1=dealt, w2=target_lv, w3=killed
// 结算经验、循环升级、调用 SetLevel、64 位修正当前血量、升级特效与音效。
// 保存 x19-x27；栈帧 0x60（保存 old_hp/old_max/new_max 等）。
// =====================================================================
.global exp_award
exp_award:
    stp x29, x30, [sp, #-0x70]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    stp x27, x28, [sp, #0x50]
    mov x19, x0                 // attacker
    cbz x19, .Lea_ret
    ldr w16, [x19, #0x50]
    cmp w16, #1
    b.ne .Lea_ret               // 仅我方
    ldr w16, [x19, #0x30]
    cmp w16, #0
    b.le .Lea_ret               // 攻击者已死亡
    ldr x16, [x19, #0x420]
    cbz x16, .Lea_ret           // UnitDef 为空
    mov w21, w1
    mov w22, w2
    mov w23, w3
    mov x0, x19
    mov w1, #1
    bl unit_meta_get
    cbz x0, .Lea_ret
    str x0, [sp, #0x60]
    mov w1, w21
    mov w2, w22
    mov w3, w23
    // 等级与经验
    ldr w20, [x19, #0x430]      // level
    cmp w20, #1
    b.ge .Lea_lv_ok
    mov w20, #1
.Lea_lv_ok:
    mov w16, #9999
    cmp w20, w16
    b.ge .Lea_ret               // 已达等级上限
    // target_lv / dealt 规范化
    cmp w2, #1
    b.ge .Lea_tlv_ok
    mov w2, #1
.Lea_tlv_ok:
    cmp w1, #0
    b.ge .Lea_dmg_ok
    mov w1, #0
.Lea_dmg_ok:
    mov w21, w1                 // dealt
    mov w22, w2                 // target_lv
    // mult = clamp(100 + 10*(tlv - lv), 20, 300)
    mov w23, #100
    subs w24, w22, w20
    b.ge .Lea_mul_pos
    neg w24, w24
    mov w25, #10
    mul w24, w24, w25
    subs w24, w23, w24
    cmp w24, #20
    b.ge .Lea_mul_ok
    mov w24, #20
    b .Lea_mul_ok
.Lea_mul_pos:
    mov w25, #10
    mul w24, w24, w25
    add w24, w23, w24
    mov w16, #300
    cmp w24, w16
    b.le .Lea_mul_ok
    mov w24, #300
.Lea_mul_ok:
    // gain = dealt*mult/100 + (killed ? 30 + 20*tlv : 0)
    umull x25, w21, w24
    mov w16, #100
    udiv x25, x25, x16
    cbz w3, .Lea_no_kill
    mov w26, #20
    mul w26, w22, w26
    add w26, w26, #30
    add x25, x25, x26
.Lea_no_kill:
    // XP belongs to the independent lifetime entry, never the burn float.
    ldr x16, [sp, #0x60]
    ldr w26, [x16, #16]
    add x26, x26, x25
    movz w16, #0xffff
    movk w16, #0xff, lsl #16
    cmp x26, x16
    b.le .Lea_exp_ok
    mov w26, w16
.Lea_exp_ok:
    // 升级循环：while exp >= 50*(level+1) && level < 9999
.Lea_loop:
    mov w16, #9999
    cmp w20, w16
    b.ge .Lea_loop_done
    add w27, w20, #1
    mov w28, #50
    mul w27, w27, w28           // 阈值
    cmp w26, w27
    b.lt .Lea_loop_done
    sub w26, w26, w27
    add w20, w20, #1
    b .Lea_loop
.Lea_loop_done:
    ldr x16, [sp, #0x60]
    str w26, [x16, #16]
    // 等级未变化则结束
    ldr w16, [x19, #0x430]
    cmp w20, w16
    b.eq .Lea_ret
    // 保存旧血量/旧上限，调用 SetLevel
    ldr w21, [x19, #0x30]       // old_hp
    ldr w22, [x19, #0x2c]       // old_max
    mov x0, x19
    mov w1, w20
    bl ext_70bfc                // CUnit::SetLevel(level)
    ldr w23, [x19, #0x2c]       // new_max
    cmp w23, #1
    b.ge .Lea_max_ok
    mov w23, #1
.Lea_max_ok:
    cmp w22, #1
    b.ge .Lea_oldmax_ok
    mov w22, #1
.Lea_oldmax_ok:
    // 64 位修正血量：new_hp = old_hp * new_max / old_max
    cmp w21, #0
    b.ge .Lea_oldhp_ok
    mov w21, #0
.Lea_oldhp_ok:
    uxtw x24, w21
    uxtw x25, w23
    mul x24, x24, x25
    uxtw x25, w22
    udiv x24, x24, x25
    mov x16, #1
    cmp x24, x16
    b.ge .Lea_hp_min
    mov x24, x16
.Lea_hp_min:
    uxtw x25, w23
    cmp x24, x25
    b.le .Lea_hp_max
    mov x24, x25
.Lea_hp_max:
    str w24, [x19, #0x30]
    // 升级表现：治疗特效（[0x2f0] 为空时）+ 升级音效
    ldr x16, [x19, #0x2f0]
    cbnz x16, .Lea_sound
    bl ext_3fda0                // ecEffectManager::Instance
    adrp x1, ext_104000
    add x1, x1, :lo12:ext_104000
    bl ext_3e300                // CreateEffect("effect_heal.eff")
    str x0, [x19, #0x2f0]
    cbz x0, .Lea_sound
    ldr s0, [x19, #0x54]
    ldr s1, [x19, #0x58]
    ldr s2, [x19, #0x5c]
    fsub s1, s1, s2
    ldrb w16, [x19, #0x43e]
    cbz w16, .Lea_fire
    fmov s2, #10.0
    fadd s0, s0, s2
    fmov s2, #28.0
    fsub s1, s1, s2
.Lea_fire:
    fmov s2, wzr
    fmov s3, wzr
    bl ext_3afe0                // ecEffect::FireAt(x, y, 0, 0)
.Lea_sound:
    bl ext_3dc30                // CCSoundBox::GetInstance
    adrp x1, ext_103c98
    add x1, x1, :lo12:ext_103c98
    bl ext_3ec30                // PlaySE("se_upgrade.wav")
.Lea_ret:
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x25, x26, [sp, #0x40]
    ldp x27, x28, [sp, #0x50]
    ldp x29, x30, [sp], #0x70
    ret

// Lifetime table: 131072 open-addressed entries of 32 bytes (4 MiB).
// Entry: opaque unit key, u64 generation, u32 XP, three reserved u32 fields.
// Key 0 is empty, key 1 is a tombstone. Allocation/table-full failure simply
// disables awards for that unit; an active entry is never overwritten.
.global unit_meta_get
unit_meta_get:                  // x0=opaque key, w1=create; x0=entry or null
    stp x29, x30, [sp, #-0x40]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    mov x19, x0
    mov w20, w1
    cmp x19, #1
    b.ls .um_fail
    adrp x16, ext_17aeb0
    ldr x21, [x16, :lo12:ext_17aeb0]
    cbnz x21, .um_hash
    cbz w20, .um_fail
    mov w0, #0x20000
    mov w1, #32
    bl ext_3c300
    cbz x0, .um_fail
    mov x21, x0
    adrp x16, ext_17aeb0
    str x21, [x16, :lo12:ext_17aeb0]
.um_hash:
    lsr x16, x19, #4
    eor x16, x16, x19, lsr #21
    and w22, w16, #0x1ffff
    mov w23, #0x20000
    mov x24, #0
.um_probe:
    add x16, x21, x22, lsl #5
    ldr x17, [x16]
    cmp x17, x19
    b.eq .um_found
    cbz x17, .um_empty
    cmp x17, #1
    b.ne .um_next
    cbnz x24, .um_next
    mov x24, x16
.um_next:
    add w22, w22, #1
    and w22, w22, #0x1ffff
    subs w23, w23, #1
    b.ne .um_probe
    cbz w20, .um_fail
    cbz x24, .um_fail
    b .um_insert
.um_empty:
    cbz w20, .um_fail
.um_insert:
    cmp x24, #0
    csel x16, x24, x16, ne
    str x19, [x16]
    stp xzr, xzr, [x16, #16]
    adrp x17, ext_17aeb8
    add x17, x17, :lo12:ext_17aeb8
    ldr x0, [x17]
    add x0, x0, #1
    cmp x0, #0
    csinc x0, x0, xzr, ne
    str x0, [x17]
    str x0, [x16, #8]
.um_found:
    mov x0, x16
    b .um_done
.um_fail:
    mov x0, #0
.um_done:
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x29, x30, [sp], #0x40
    ret

.global unit_register
unit_register:                 // Every Init establishes a new generation.
    stp x29, x30, [sp, #-0x20]!
    mov w1, #1
    bl unit_meta_get
    cbz x0, .ur_done
    stp xzr, xzr, [x0, #16]
    adrp x16, ext_17aeb8
    add x16, x16, :lo12:ext_17aeb8
    ldr x17, [x16]
    add x17, x17, #1
    cmp x17, #0
    csinc x17, x17, xzr, ne
    str x17, [x16]
    str x17, [x0, #8]
.ur_done:
    ldp x29, x30, [sp], #0x20
    ret

.global unit_dtor_hook
unit_dtor_hook:                 // D1 entry 0x70d74; D0 also calls D1.
    stp x29, x30, [sp, #-0x20]!
    str x0, [sp, #0x10]
    mov w1, #0
    bl unit_meta_get
    cbz x0, .ud_done
    mov x16, #1
    str x16, [x0]
.ud_done:
    ldr x0, [sp, #0x10]
    ldp x29, x30, [sp], #0x20
    adrp x1, ext_149de0          // replay the overwritten PC-relative ADRP
    b ext_70d78
