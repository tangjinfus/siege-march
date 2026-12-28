.text
.global feature_gate
feature_gate:
    b features_manager             // +0x00
    b features_corpse_update       // +0x04
    b arrow_gateway                // +0x08
    b features_draw                // +0x0c
    b features_melee_hit           // +0x10
    b features_round_reset         // +0x14
    b features_order               // +0x18
    b features_manual              // +0x1c
    b features_arrow_hit           // +0x20
    b features_check               // +0x24
    b features_place               // +0x28
    b features_move                // +0x2c
    b features_change_grid         // +0x30
    b burn_gateway                 // +0x34
    b burn_gateway2                // +0x38
    b touch_pitch_gateway          // +0x3c
    b features_save                // +0x40
    b features_load                // +0x44
    b fire_hit_gateway             // +0x48
    b features_panel_touch         // +0x4c
    b panel_touch_move             // +0x50
    b panel_touch_end              // +0x54

.global original_manager
original_manager:
    stp x29, x30, [sp, #-0x50]!
    b ext_653d4
.global original_check
original_check:
    stp x29, x30, [sp, #-0x20]!
    b ext_6936c
.global original_place
original_place:
    stp x29, x30, [sp, #-0x30]!
    b ext_69568
.global original_move
original_move:
    stp x29, x30, [sp, #-0x40]!
    b ext_713ac
.global original_change_grid
original_change_grid:
    stp x29, x30, [sp, #-0x50]!
    b ext_6963c
.global original_save
original_save:
    stp x29, x30, [sp, #-0xd0]!
    b ext_682a0
.global original_load
original_load:
    stp x29, x30, [sp, #-0xb0]!
    b ext_6bcc8

.macro panel_touch name, kind, resume
\name:
    stp x29, x30, [sp, #-0x50]!
    stp x0, x1, [sp, #0x10]
    stp q0, q1, [sp, #0x20]
    mov w0, #\kind
    bl features_panel_touch
    mov w16, w0
    ldp x0, x1, [sp, #0x10]
    ldp q0, q1, [sp, #0x20]
    ldp x29, x30, [sp], #0x50
    cbnz w16, .panel_touch_consumed
    stp x29, x30, [sp, #-0x80]!
    b \resume
.endm
panel_touch panel_touch_move, 1, ext_475e4
panel_touch panel_touch_end, 2, ext_47d18
.panel_touch_consumed:
    ret

arrow_gateway:
    stp x29, x30, [sp, #-0x20]!
    ldrb w0, [x23, #0x20]
    cbz w0, .arrow_try
    ldrb w0, [x19, #0x98]
    cbz w0, .arrow_try
    ldrb w0, [x19, #0x9a]
    cbnz w0, .arrow_original
.arrow_try:
    mov x0, x19
    mov x1, x23
    bl features_arrow
    cbz w0, .arrow_original
    ldp x29, x30, [sp], #0x20
    b ext_7c560
.arrow_original:
    ldr w3, [x19, #0x7c]
    ldp x29, x30, [sp], #0x20
    ret

.macro burn_probe name, original
\name:
    stp x29, x30, [sp, #-0x20]!
    str x0, [sp, #0x10]
    mov x0, x19
    bl features_burning
    mov w16, w0
    ldr x0, [sp, #0x10]
    ldp x29, x30, [sp], #0x20
    cbnz w16, .burn_damage
    cbz x0, .burn_original_empty
    b ext_72f74
.endm
burn_probe burn_gateway, 0x72f74
burn_probe burn_gateway2, 0x72f74
.burn_damage:
    // The shared tile emitter owns this damage; never also tick native pitch damage.
    b ext_72f88
.burn_original_empty:
    b ext_72f88

touch_pitch_gateway:
    stp x29, x30, [sp, #-0x40]!
    stp x0, x1, [sp, #0x10]
    stp x2, x3, [sp, #0x20]
    mov x0, x23
    bl features_cell_has_corpse
    mov w16, w0
    ldp x0, x1, [sp, #0x10]
    ldp x2, x3, [sp, #0x20]
    ldp x29, x30, [sp], #0x40
    cbnz w16, .touch_pitch
    tbnz w2, #3, .touch_pitch
    b ext_47fa0
.touch_pitch:
    b ext_480f4

fire_hit_gateway:
    stp x29, x30, [sp, #-0x30]!
    stp x0, x1, [sp, #0x10]
    mov w2, w1
    mov w1, w0
    mov x0, x19
    bl features_fire_hit
    ldp x0, x1, [sp, #0x10]
    ldp x29, x30, [sp], #0x30
    sub w0, w0, w1
    b ext_73048
