/* Freestanding, position-relative extensions for the supported original ELF. */
typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned long long u64;
typedef unsigned long uptr;
typedef unsigned long usize;

#define I(p, n) (*(int *)((u8 *)(p) + (n)))
#define U(p, n) (*(u32 *)((u8 *)(p) + (n)))
#define F(p, n) (*(float *)((u8 *)(p) + (n)))
#define P(p, n) (*(void **)((u8 *)(p) + (n)))
#define B(p, n) (*((u8 *)(p) + (n)))
#define MAX_CELLS 65536u
#define MAX_RECORDS 131072u
#define FUEL_SECONDS 7.0f
#define SPREAD_SECONDS 0.2f
#define FIRE_DAMAGE 150

extern void *scene_global __asm__("ext_149770");
extern void *ai_global __asm__("ext_1497a8");
extern void *font_global __asm__("ext_149990");
extern void *game_global __asm__("ext_149ea8");
extern void *projectile_global __asm__("ext_17aea0");
extern void *native_calloc(usize, usize) __asm__("ext_3c300");
extern void native_free(void *) __asm__("ext_3c140");
extern void *native_memset(void *, int, usize) __asm__("ext_3e570");
extern void *native_grid(void *, int, int) __asm__("ext_3edf0");
extern void native_state(void *, int) __asm__("ext_3d440");
extern void native_add_state(void *, int, int, float) __asm__("ext_3c490");
extern int native_road(void *, void *, int, int) __asm__("ext_75f08");
extern void native_set_level(void *, int) __asm__("ext_70bfc");
extern void native_pitch_burn(void *) __asm__("ext_3e250");
extern void native_on_dead(void *, float) __asm__("ext_3fed0");
extern void *native_meta(void *, int);
extern void native_refresh(void *);
extern void *native_effect_manager(void) __asm__("ext_3fda0");
extern void *native_effect_create(void *, const char *) __asm__("ext_3e300");
extern void native_effect_fire(void *, float, float, float, float) __asm__("ext_3afe0");
extern void native_effect_destroy(void *) __asm__("ext_40080");
extern void native_delete(void *) __asm__("ext_3b4e0");
extern void *native_state_manager(void) __asm__("ext_3d610");
extern void *native_graphics(void) __asm__("ext_3c080");
extern void *native_objects(void) __asm__("ext_3ea00");
extern void *native_create_unit(void *, int) __asm__("ext_6477c");
extern void native_on_wall(void *, int) __asm__("ext_71bb4");
extern int native_unit_id(void *) __asm__("ext_70810");
extern void native_rect(void *, u32, float, float, float, float) __asm__("ext_40370");
extern void native_text_ctor(void *) __asm__("ext_3cca0");
extern void native_text_init(void *, void *) __asm__("ext_3e830");
extern void native_text_set(void *, const char *) __asm__("ext_3b5f0");
extern void native_text_color(void *, u32) __asm__("ext_3c900");
extern void native_text_draw(void *, float, float, int) __asm__("ext_3e280");
extern int native_format(char *, usize, const char *, ...) __asm__("ext_3d4e0");
extern const char *native_document(const char *) __asm__("ext_3d510");
extern void *native_open(const char *, const char *) __asm__("ext_3afd0");
extern usize native_read(void *, usize, usize, void *) __asm__("ext_3c210");
extern usize native_write(const void *, usize, usize, void *) __asm__("ext_3e070");
extern int native_close(void *) __asm__("ext_3cda0");
extern int native_seek(void *, long, int) __asm__("ext_3ecb0");
extern long native_tell(void *) __asm__("ext_3d7a0");

extern void original_manager(void *, float);
extern int original_check(void *, void *, int, int);
extern void original_place(void *, void *, int, int);
extern void original_move(void *, float);
extern void original_change_grid(void *, void *, int, int);
extern void original_save(void *, const char *);
extern int original_load(void *, const char *, int);

struct FireTile {
    float remaining, age, spread;
    u32 active;
    void *owner;
    uptr reservation;
};
struct CampStats { u64 damage; u32 kills, deaths; };
struct State {
    void *scene, *rows;
    struct FireTile *tiles;
    u32 width, height, cells, loading;
    struct CampStats camps[3];
    u64 fire_damage;
    u32 friendly_live, enemy_live, ready, text_ready;
    u8 texts[8][0x30];
    u32 preserve_loaded_round;
};
struct State feature_state;

static int living(void *unit) {
    return unit && I(unit, 0x30) > 0 && I(unit, 0x2dc) != 0x2000 &&
        I(unit, 0x2dc) != 0x4000 && !B(unit, 0x28);
}
static int corpse(void *unit) {
    return unit && I(unit, 0x2dc) == 0x2000 && !B(unit, 0x28);
}
static int in_map(int x, int y) {
    return (u32)x < feature_state.width && (u32)y < feature_state.height;
}
static struct FireTile *tile(int x, int y) {
    if (!feature_state.tiles || !in_map(x, y)) return 0;
    return feature_state.tiles + (u32)y * feature_state.width + (u32)x;
}
static void *grid(int x, int y) {
    if (!feature_state.scene || !in_map(x, y)) return 0;
    return native_grid(feature_state.scene, x, y);
}
static void *first_node(void *cell) { return cell ? P(cell, 0x10) : 0; }
static void *sentinel(void *cell) { return (u8 *)cell + 0x10; }
static u32 sat_add(u32 a, u32 b) { return a > 0xffffffffu - b ? 0xffffffffu : a + b; }

void features_reset(void) {
    if (feature_state.tiles) native_free(feature_state.tiles);
    feature_state.tiles = 0;
    feature_state.scene = 0;
    feature_state.rows = 0;
    feature_state.width = feature_state.height = feature_state.cells = 0;
    feature_state.ready = 0;
    feature_state.preserve_loaded_round = 0;
    native_memset(feature_state.camps, 0, sizeof(feature_state.camps));
    feature_state.fire_damage = 0;
    feature_state.friendly_live = feature_state.enemy_live = 0;
    /* ecText instances retain ownership of their internal allocations. */
}

void features_round_reset(void) {
    /* CScene::Init invokes AI initialization after the map/sidecar has loaded. */
    if (feature_state.preserve_loaded_round && feature_state.scene == scene_global &&
        scene_global && feature_state.rows == P(scene_global, 0x28)) {
        feature_state.preserve_loaded_round = 0;
        for (u32 i = 0; i < feature_state.cells; ++i) feature_state.tiles[i].reservation = 0;
        return;
    }
    features_reset();
}

static int prepare(void *scene) {
    if (!scene) return 0;
    u32 width = U(scene, 0x30), height = U(scene, 0x34);
    void *rows = P(scene, 0x28);
    if (!width || !height || width > 255 || height > 255 || !rows ||
        width * height > MAX_CELLS) return 0;
    if (feature_state.scene != scene || feature_state.rows != rows ||
        feature_state.width != width || feature_state.height != height) {
        features_reset();
        feature_state.scene = scene;
        feature_state.rows = rows;
        feature_state.width = width;
        feature_state.height = height;
        feature_state.cells = width * height;
    }
    if (!feature_state.tiles) feature_state.tiles = native_calloc(feature_state.cells, sizeof(struct FireTile));
    feature_state.ready = feature_state.tiles != 0;
    return feature_state.ready;
}

int features_cell_has_corpse(void *cell) {
    if (!cell) return 0;
    void *end = sentinel(cell), *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
        if (corpse(P(node, 0x10))) return 1;
    }
    return 0;
}

static int occupied(void *cell, void *except) {
    if (!cell) return 1;
    void *end = sentinel(cell), *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
        void *unit = P(node, 0x10);
        if (unit != except && living(unit)) return 1;
    }
    return 0;
}

int features_burning(void *unit) {
    if (!unit) return 0;
    struct FireTile *fire = tile(I(unit, 0x10), I(unit, 0x14));
    return fire && fire->active && fire->remaining > 0;
}

static void attach_effect(struct FireTile *fire, void *owner, int replace) {
    if (!owner) return;
    if (replace && P(owner, 0x2f0)) {
        void *effect = P(owner, 0x2f0);
        P(owner, 0x2f0) = 0;
        native_effect_destroy(effect);
        native_delete(effect);
    }
    fire->owner = owner;
    if (P(owner, 0x2f0)) return;
    void *manager = native_effect_manager();
    if (!manager) return;
    void *effect = native_effect_create(manager, "effect_burn.eff");
    P(owner, 0x2f0) = effect;
    if (effect) native_effect_fire(effect, F(owner, 0x54), F(owner, 0x58) - F(owner, 0x5c), 0, 0);
}

static u32 collect_fuel(void *cell, struct FireTile *fire) {
    u32 added = 0;
    void *owner = 0, *end = sentinel(cell), *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
        void *unit = P(node, 0x10);
        if (!corpse(unit)) continue;
        if (!owner) owner = unit;
        if (F(unit, 0x444) <= 0 && F(unit, 0x444) > -2.0f) {
            F(unit, 0x444) = FUEL_SECONDS;
            ++added;
        }
    }
    if (added) fire->remaining += (float)added * FUEL_SECONDS;
    if (owner) attach_effect(fire, owner, added && !fire->active);
    return added;
}

int features_ignite(int x, int y) {
    if (!prepare(scene_global)) return 0;
    struct FireTile *fire = tile(x, y);
    void *cell = grid(x, y);
    if (!fire || !cell || !features_cell_has_corpse(cell)) return 0;
    u32 added = collect_fuel(cell, fire);
    if (!added && !fire->active) return 0;
    if (!fire->active) fire->age = fire->spread = 0;
    fire->active = 1;
    return 1;
}

int features_arrow(void *fly, void *cell) {
    if (!fly || !cell) return 0;
    int camp = I(fly, 0x7c);
    void *candidate = 0, *end = sentinel(cell), *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
        void *unit = P(node, 0x10);
        if (!B(fly, 0x81) && living(unit) && I(unit, 0x50) != camp) return 0;
        if (corpse(unit) && !candidate) candidate = unit;
    }
    if (!candidate || !features_ignite(I(candidate, 0x10), I(candidate, 0x14))) return 0;
    B(fly, 0xc0) = B(fly, 0x28) = 1;
    return 1;
}

static int source_burning(int x, int y) {
    struct FireTile *fire = tile(x, y);
    if (fire && fire->active && fire->remaining > 0 && fire->age >= SPREAD_SECONDS) return 1;
    void *cell = grid(x, y), *pitch = cell ? P(cell, 8) : 0;
    return pitch && I(pitch, 0xc) == 9 && !B(pitch, 0x28) &&
        B(pitch, 0x48) && F(pitch, 0x4c) >= SPREAD_SECONDS;
}

static void death_stats(void *unit) {
    void *meta = native_meta(unit, 1);
    if (!meta || (U(meta, 28) & 1)) return;
    U(meta, 28) |= 1;
    int camp = I(unit, 0x50);
    if (camp == 1 || camp == 2) feature_state.camps[camp].deaths++;
}

void features_corpse_update(void *unit, float dt) {
    if (!unit) return;
    death_stats(unit);
    B(unit, 0x43f) = 1;
    /* Native OnDead still owns one-time gold/animation settlement. */
    if (!B(unit, 0x443)) native_on_dead(unit, dt);
}

static void expire_tile(void *cell, struct FireTile *fire) {
    fire->active = 0;
    fire->remaining = 0;
    fire->owner = 0;
    void *end = sentinel(cell), *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n) {
        void *next = P(node, 0), *unit = P(node, 0x10);
        if (corpse(unit) && F(unit, 0x444) > 0) {
            F(unit, 0x444) = -2.0f;
            native_state(unit, 0x4000);
        }
        node = next;
    }
    native_refresh(cell);
}

void features_tick(void *manager, float dt) {
    (void)manager;
    if (!(dt >= 0 && dt <= 2.0f) || !prepare(scene_global)) return;
    feature_state.friendly_live = feature_state.enemy_live = 0;
    for (u32 index = 0; index < feature_state.cells; ++index) {
        struct FireTile *fire = feature_state.tiles + index;
        fire->reservation = 0;
        int x = index % feature_state.width, y = index / feature_state.width;
        void *cell = grid(x, y);
        if (!cell) continue;
        float damage_step = 0;
        if (!fire->active && features_cell_has_corpse(cell)) {
            for (int dy = -1; dy <= 1 && !fire->active; ++dy)
                for (int dx = -1; dx <= 1 && !fire->active; ++dx)
                    if ((dx || dy) && source_burning(x + dx, y + dy)) features_ignite(x, y);
        }
        if (fire->active) {
            collect_fuel(cell, fire);
            damage_step = dt < fire->remaining ? dt : fire->remaining;
            fire->remaining -= dt;
            fire->age += dt;
            fire->spread += dt;
            if (fire->remaining > 0 && fire->age >= SPREAD_SECONDS && fire->spread >= SPREAD_SECONDS) {
                fire->spread = 0;
                for (int dy = -1; dy <= 1; ++dy) for (int dx = -1; dx <= 1; ++dx) {
                    if (!dx && !dy) continue;
                    features_ignite(x + dx, y + dy);
                    void *neighbor = grid(x + dx, y + dy);
                    void *pitch = neighbor ? P(neighbor, 8) : 0;
                    if (pitch && I(pitch, 0xc) == 9 && !B(pitch, 0x28) && !B(pitch, 0x48)) native_pitch_burn(pitch);
                }
            }
        }
        void *end = sentinel(cell), *node = first_node(cell);
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
            void *unit = P(node, 0x10);
            if (corpse(unit) && fire->active) F(unit, 0x444) = fire->remaining > 0 ? fire->remaining : 0.001f;
            if (!living(unit)) continue;
            int camp = I(unit, 0x50);
            if (camp == 1) feature_state.friendly_live++;
            if (camp == 2) feature_state.enemy_live++;
            void *meta = native_meta(unit, 0);
            if (fire->active) {
                if (!meta || !(U(meta, 28) & 2)) F(unit, 0x444) = 0;
                if (meta) U(meta, 28) |= 2;
                float period = F(unit, 0x2f8);
                if (!(period > 0 && period <= 100)) period = 1.0f;
                float clock = F(unit, 0x444) + damage_step;
                while (clock >= period && living(unit)) {
                    clock -= period;
                    if (ai_global && B(ai_global, 0x3f0)) continue;
                    int hp = I(unit, 0x30);
                    feature_state.fire_damage += (u32)(hp < FIRE_DAMAGE ? hp : FIRE_DAMAGE);
                    I(unit, 0x30) = hp > FIRE_DAMAGE ? hp - FIRE_DAMAGE : 0;
                    if (!I(unit, 0x30)) native_state(unit, 0x2000);
                }
                if (living(unit)) F(unit, 0x444) = clock;
            } else if (meta && (U(meta, 28) & 2)) {
                U(meta, 28) &= ~2u;
                F(unit, 0x444) = 0;
            }
        }
        if (fire->active && fire->remaining <= 0) {
            collect_fuel(cell, fire);
            if (fire->remaining <= 0) expire_tile(cell, fire);
        }
        native_refresh(cell);
    }
}

void features_manager(void *manager, float dt) {
    features_tick(manager, dt);
    original_manager(manager, dt);
}

int features_check(void *scene, void *definition, int x, int y) {
    void *cell = native_grid(scene, x, y);
    if (!cell) return 0;
    native_refresh(cell);
    if (!original_check(scene, definition, x, y)) return 0;
    if (feature_state.loading) return 1;
    return cell && !occupied(cell, 0);
}

static int free_position(void *scene, void *unit, int *x, int *y) {
    void *definition = P(unit, 0x420);
    if (!definition || !prepare(scene)) return 0;
    int ox = *x, oy = *y;
    for (int radius = 0; radius <= 16; ++radius) {
        for (int dy = -radius; dy <= radius; ++dy) for (int dx = -radius; dx <= radius; ++dx) {
            if (radius && dx != -radius && dx != radius && dy != -radius && dy != radius) continue;
            int nx = ox + dx, ny = oy + dy;
            if (in_map(nx, ny) && features_check(scene, definition, nx, ny)) { *x = nx; *y = ny; return 1; }
        }
    }
    return 0;
}

void features_place(void *scene, void *unit, int x, int y) {
    if (!unit) return;
    if (!feature_state.loading && prepare(scene) && in_map(x, y) && occupied(grid(x, y), unit)) {
        if (!free_position(scene, unit, &x, &y)) { native_state(unit, 0x4000); return; }
    }
    original_place(scene, unit, x, y);
}

static int reserve(void *unit, int x, int y) {
    struct FireTile *dest = tile(x, y);
    if (!dest || occupied(grid(x, y), unit)) return 0;
    if (dest->reservation && dest->reservation != (uptr)unit) return 0;
    dest->reservation = (uptr)unit;
    return 1;
}

void features_move(void *unit, float dt) {
    if (!living(unit) || feature_state.loading || !prepare(scene_global) || !(dt > 0 && dt <= 2.0f)) {
        original_move(unit, dt); return;
    }
    int ox = I(unit, 0x10), oy = I(unit, 0x14);
    if (!in_map(ox, oy)) { original_move(unit, dt); return; }
    void *cell = grid(ox, oy);
    float scale = cell && (U(cell, 0) & 6) ? 0.8f : 1.0f;
    float dx = F(unit, 0x30c) * dt * scale, dy = F(unit, 0x310) * dt * scale;
    float px = F(unit, 0x54) + dx, py = F(unit, 0x58) + dy;
    if (B(unit, 0x326)) {
        float ex = px - F(unit, 0x328), ey = py - F(unit, 0x32c);
        if ((int)(ex < 0 ? -ex : ex) <= (int)(dx < 0 ? -dx : dx)) px = F(unit, 0x328);
        if ((int)(ey < 0 ? -ey : ey) <= (int)(dy < 0 ? -dy : dy)) py = F(unit, 0x32c);
    }
    int nx = (int)px / 20, ny = (int)py / 20;
    if ((nx != ox || ny != oy) && !reserve(unit, nx, ny)) return;
    original_move(unit, dt);
    /* Knockback/free movement can update world position without transferring its grid. */
    nx = (int)F(unit, 0x54) / 20; ny = (int)F(unit, 0x58) / 20;
    if (in_map(nx, ny) && (nx != I(unit, 0x10) || ny != I(unit, 0x14)) && reserve(unit, nx, ny)) {
        original_change_grid(scene_global, unit, nx, ny);
        native_refresh(grid(ox, oy));
        native_refresh(grid(nx, ny));
    }
}

void features_change_grid(void *scene, void *unit, int x, int y) {
    int ox = I(unit, 0x10), oy = I(unit, 0x14);
    if (!feature_state.loading && living(unit) && prepare(scene) && in_map(x, y) &&
        (x != ox || y != oy) && !reserve(unit, x, y)) {
        F(unit, 0x54) = (float)ox * 20.0f + 10.0f;
        F(unit, 0x58) = (float)oy * 20.0f + 10.0f;
        return;
    }
    original_change_grid(scene, unit, x, y);
    native_refresh(native_grid(scene, ox, oy));
    native_refresh(native_grid(scene, x, y));
}

int features_order(void *unit, int x, int y) {
    if (!living(unit) || I(unit, 0x50) != 1 || B(unit, 0x43e) ||
        (I(unit, 0x2d8) != 4 && I(unit, 0x2d8) != 5) || !prepare(scene_global) ||
        !features_cell_has_corpse(grid(x, y))) return 0;
    B(unit, 0x441) = (u8)x; B(unit, 0x442) = (u8)y; B(unit, 0x443) = 5;
    I(unit, 0x434) = x; I(unit, 0x438) = y; B(unit, 0x43c) = 1;
    I(unit, 0x64) = 1; I(unit, 0x68) = -1; I(unit, 0x6c) = 0;
    P(unit, 0x2d0) = 0;
    return 1;
}

int features_manual(void *unit) {
    int x = B(unit, 0x441), y = B(unit, 0x442);
    struct FireTile *fire = tile(x, y);
    if (!living(unit) || !fire || fire->active || !features_cell_has_corpse(grid(x, y))) {
        B(unit, 0x443) = B(unit, 0x43c) = 0;
        return 0;
    }
    int dx = x - I(unit, 0x10), dy = y - I(unit, 0x14);
    void *definition = P(unit, 0x420);
    float range = definition ? F(definition, 0x30) : 1.0f;
    float range2 = range * range;
    if (range2 < 2.0f) range2 = 2.0f;
    if ((float)(dx * dx + dy * dy) <= range2) {
        B(unit, 0x43c) = 1;
        I(unit, 0x434) = x; I(unit, 0x438) = y;
        B(unit, 0x70) = x; B(unit, 0x71) = y;
        I(unit, 0x60) = 0xc3; I(unit, 0x64) = 0x10;
        I(unit, 0x68) = -1; I(unit, 0x6c) = 0; P(unit, 0x2d0) = 0;
        return 1;
    }
    if (ai_global && I(unit, 0x64) != 2 && I(unit, 0x64) != 4) {
        B(unit, 0x72) = I(unit, 0x10); B(unit, 0x73) = I(unit, 0x14);
        if (native_road(ai_global, unit, x, y) >= 0) I(unit, 0x64) = 2;
    }
    return 2;
}

static void record_hit(void *attacker, void *target, int damage, int killed) {
    if (!attacker || !target || damage <= 0) return;
    void *meta = native_meta(attacker, 0);
    if (!meta || !living(attacker)) return;
    int camp = I(attacker, 0x50), other = I(target, 0x50);
    if ((camp != 1 && camp != 2) || camp == other) return;
    U(meta, 20) = sat_add(U(meta, 20), (u32)damage);
    feature_state.camps[camp].damage += (u32)damage;
    if (killed) {
        U(meta, 24) = sat_add(U(meta, 24), 1);
        feature_state.camps[camp].kills++;
    }
}
void features_melee_hit(void *attacker, void *target, int damage, int killed) {
    record_hit(attacker, target, damage, killed);
}
void features_arrow_hit(void *fly, void *target, int damage, int killed) {
    u32 index = U(fly, 0xc4);
    if (index >= 65536 || !projectile_global) return;
    void *entry = (u8 *)projectile_global + (usize)index * 32;
    if (P(entry, 0) != fly) return;
    void *attacker = P(entry, 8), *meta = native_meta(attacker, 0);
    if (!meta || *(u64 *)((u8 *)meta + 8) != *(u64 *)((u8 *)entry + 16)) return;
    record_hit(attacker, target, damage, killed);
}
void features_fire_hit(void *unit, int hp, int damage) {
    if (!features_burning(unit) || hp <= 0 || damage <= 0) return;
    feature_state.fire_damage += (u32)(damage < hp ? damage : hp);
}

static void text_row(u32 row, const char *value, float y, u32 color) {
    native_text_set(feature_state.texts[row], value);
    native_text_color(feature_state.texts[row], color);
    native_text_draw(feature_state.texts[row], 18.0f, y, 0);
}

void features_draw(void) {
    if (!game_global || B(game_global, 0xc) || !feature_state.ready || !font_global) return;
    if (!feature_state.text_ready) {
        for (u32 i = 0; i < 8; ++i) {
            native_text_ctor(feature_state.texts[i]);
            native_text_init(feature_state.texts[i], font_global);
        }
        feature_state.text_ready = 1;
    }
    void *manager = native_state_manager(), *state = manager ? P(manager, 0x38) : 0;
    void *unit = state ? P(state, 0x48) : 0;
    void *meta = native_meta(unit, 0);
    if (!meta || !living(unit)) unit = 0;
    void *graphics = native_graphics();
    if (!graphics) return;
    native_rect(graphics, 0xc0181818u, 8.0f, 44.0f, 330.0f, unit ? 198.0f : 84.0f);
    char value[192];
    native_format(value, sizeof(value), "Battle: allies %u  enemies %u", feature_state.friendly_live, feature_state.enemy_live);
    text_row(0, value, 50, 0xffe6c684u);
    native_format(value, sizeof(value), "Damage %llu  Kills %u  Lost %u", feature_state.camps[1].damage, feature_state.camps[1].kills, feature_state.camps[1].deaths);
    text_row(1, value, 72, 0xffffffffu);
    native_format(value, sizeof(value), "Fire damage (both camps): %llu", feature_state.fire_damage);
    text_row(2, value, 94, 0xffe6c684u);
    if (!unit) return;
    int level = I(unit, 0x430);
    native_format(value, sizeof(value), "Unit camp %d  Level %d  XP %u/%u", I(unit, 0x50), level, U(meta, 16), 50u * ((u32)level + 1));
    text_row(3, value, 122, 0xffe6c684u);
    native_format(value, sizeof(value), "HP %d/%d  Attack %d  Defense %d", I(unit, 0x30), I(unit, 0x2c), I(unit, 0x38), I(unit, 0x34));
    text_row(4, value, 144, 0xffffffffu);
    native_format(value, sizeof(value), "Speed %.1f  Range %.1f", (double)F(unit, 0x3c), (double)F(unit, 0x40));
    text_row(5, value, 166, 0xffffffffu);
    native_format(value, sizeof(value), "Unit damage %u  Kills %u", U(meta, 20), U(meta, 24));
    text_row(6, value, 188, 0xffffffffu);
    text_row(7, "One live unit / tile; corpses are fuel", 210, 0xffe6c684u);
}

/* Sidecars bind to the exact native save digest, never to opaque pointers. */
struct UnitSave { int x, y, id, camp, level, hp; u32 xp, damage, kills, flags; float burn, death; u32 state; };
struct FireSave { float remaining, age; u32 active, unused; };
struct SaveHeader {
    u32 magic, version, width, height, units, cells, native_hash, native_size;
    struct CampStats camps[3];
    u64 fire_damage;
    u32 body_hash, reserved;
};
static u32 hash_bytes(u32 hash, const void *data, usize size) {
    const u8 *bytes = data;
    while (size--) hash = (hash ^ *bytes++) * 16777619u;
    return hash;
}
static int file_digest(const char *filename, u32 *hash, u32 *size) {
    void *file = native_open(filename, "rb");
    if (!file) return 0;
    u8 bytes[1024]; usize count;
    *hash = 2166136261u; *size = 0;
    while ((count = native_read(bytes, 1, sizeof(bytes), file)) != 0) {
        if (*size > 16777216u - count) { native_close(file); return 0; }
        *size += count;
        *hash = hash_bytes(*hash, bytes, count);
    }
    native_close(file);
    return *size >= 48;
}
static int paths(const char *name, char *native_path, char *sidecar) {
    if (!name) return 0;
    const char *full = native_document(name);
    if (!full) return 0;
    int a = native_format(native_path, 768, "%s", full);
    int b = native_format(sidecar, 768, "%s.f123", full);
    return a > 0 && a < 768 && b > 0 && b < 768;
}
static int unit_id(void *unit) {
    return native_unit_id(unit);
}
static u32 capture_units(struct UnitSave *records, u32 capacity) {
    u32 count = 0;
    for (u32 index = 0; index < feature_state.cells; ++index) {
        void *cell = grid(index % feature_state.width, index / feature_state.width);
        if (!cell) continue;
        void *end = sentinel(cell), *node = first_node(cell);
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
            void *unit = P(node, 0x10);
            if (!living(unit) && !corpse(unit)) continue;
            if (count >= capacity) return capacity + 1;
            if (records) {
                void *meta = native_meta(unit, 0);
                struct UnitSave *r = records + count;
                r->x = I(unit, 0x10); r->y = I(unit, 0x14); r->id = unit_id(unit);
                r->camp = I(unit, 0x50); r->level = I(unit, 0x430); r->hp = I(unit, 0x30);
                r->xp = meta ? U(meta, 16) : 0; r->damage = meta ? U(meta, 20) : 0;
                r->kills = meta ? U(meta, 24) : 0;
                r->flags = (meta ? U(meta, 28) & 1 : 0) | (B(unit, 0x43e) ? 2 : 0) |
                    (corpse(unit) && B(unit, 0x443) ? 4 : 0) | (meta && (U(meta, 28) & 2) ? 8 : 0);
                r->burn = F(unit, 0x444); r->death = F(unit, 0x36c); r->state = I(unit, 0x2dc);
            }
            ++count;
        }
    }
    return count;
}

void features_save(void *scene, const char *name) {
    original_save(scene, name);
    if (!prepare(scene)) return;
    char native_path[768], sidecar[768];
    struct SaveHeader header = {0};
    if (!paths(name, native_path, sidecar) || !file_digest(native_path, &header.native_hash, &header.native_size)) return;
    header.magic = 0x33323146u; header.version = 1;
    header.width = feature_state.width; header.height = feature_state.height; header.cells = feature_state.cells;
    header.units = capture_units(0, MAX_RECORDS);
    if (header.units > MAX_RECORDS) return;
    usize bytes = (usize)header.units * sizeof(struct UnitSave) + (usize)header.cells * sizeof(struct FireSave);
    u8 *body = native_calloc(1, bytes ? bytes : 1);
    if (!body) return;
    if (capture_units((struct UnitSave *)body, header.units) != header.units) { native_free(body); return; }
    struct FireSave *fires = (void *)(body + (usize)header.units * sizeof(struct UnitSave));
    for (u32 i = 0; i < header.cells; ++i) {
        fires[i].remaining = feature_state.tiles[i].remaining;
        fires[i].age = feature_state.tiles[i].age;
        fires[i].active = feature_state.tiles[i].active;
    }
    for (u32 i = 0; i < 3; ++i) header.camps[i] = feature_state.camps[i];
    header.fire_damage = feature_state.fire_damage;
    header.body_hash = hash_bytes(2166136261u, body, bytes);
    void *file = native_open(sidecar, "wb");
    if (file) {
        native_write(&header, sizeof(header), 1, file);
        native_write(body, 1, bytes, file);
        native_close(file);
    }
    native_free(body);
}

static void restore_one(void *unit, struct UnitSave *r) {
    native_set_level(unit, r->level); I(unit, 0x30) = r->hp; I(unit, 0x50) = r->camp;
    void *meta = native_meta(unit, 1);
    if (meta) { U(meta, 16) = r->xp; U(meta, 20) = r->damage; U(meta, 24) = r->kills;
        U(meta, 28) = (r->flags & 1) | (r->flags & 8 ? 2 : 0); }
    if (r->flags & 2) native_on_wall(unit, 1);
    if (r->state == 0x2000 || r->hp <= 0) {
        native_state(unit, 0x2000); B(unit, 0x443) = (r->flags & 4) != 0; B(unit, 0x43f) = 1;
        F(unit, 0x36c) = r->death;
    }
    F(unit, 0x444) = r->burn;
    r->state = 0xffffffffu;
}

static void restore_units(struct UnitSave *records, u32 count) {
    /* Native map loading preserves list order; consume each matching record once. */
    for (u32 index = 0; index < feature_state.cells; ++index) {
        void *cell = grid(index % feature_state.width, index / feature_state.width);
        if (!cell) continue;
        void *end = sentinel(cell), *node = first_node(cell);
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
            void *unit = P(node, 0x10);
            int x = I(unit, 0x10), y = I(unit, 0x14), id = unit_id(unit);
            for (u32 j = 0; j < count; ++j) {
                struct UnitSave *r = records + j;
                if (r->state == 0xffffffffu || r->x != x || r->y != y || r->id != id) continue;
                if (r->level < 1 || r->level > 9999 || (r->camp != 1 && r->camp != 2)) break;
                restore_one(unit, r);
                break;
            }
        }
    }
    /* Corpse-only cells can be omitted by the original map's unit-flag filter. */
    for (u32 i = 0; i < count; ++i) {
        struct UnitSave *r = records + i;
        if (r->state == 0xffffffffu || !in_map(r->x, r->y) || r->id < 1 || r->id > 65535 ||
            r->level < 1 || r->level > 9999 || (r->camp != 1 && r->camp != 2)) continue;
        void *manager = native_objects(), *unit = manager ? native_create_unit(manager, r->id) : 0;
        if (!unit) continue;
        original_place(feature_state.scene, unit, r->x, r->y);
        restore_one(unit, r);
    }
}

static void separate_legacy_units(void *scene) {
    for (u32 index = 0; index < feature_state.cells; ++index) {
        void *cell = grid(index % feature_state.width, index / feature_state.width);
        if (!cell) continue;
        void *end = sentinel(cell), *node = first_node(cell), *first = 0;
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n) {
            void *next = P(node, 0), *unit = P(node, 0x10);
            if (living(unit)) {
                if (!first) first = unit;
                else {
                    int x = I(unit, 0x10), y = I(unit, 0x14);
                    if (free_position(scene, unit, &x, &y)) original_change_grid(scene, unit, x, y);
                }
            }
            node = next;
        }
        native_refresh(cell);
    }
}

int features_load(void *scene, const char *name, int document) {
    feature_state.preserve_loaded_round = 0;
    feature_state.loading = 1;
    int result = original_load(scene, name, document);
    feature_state.loading = 0;
    if (!result || !prepare(scene)) return result;
    char native_path[768], sidecar[768]; u32 original_hash, original_size;
    struct SaveHeader header;
    if (!document || !paths(name, native_path, sidecar) || !file_digest(native_path, &original_hash, &original_size)) {
        separate_legacy_units(scene); return result;
    }
    void *file = native_open(sidecar, "rb");
    if (!file) { separate_legacy_units(scene); return result; }
    int valid = native_read(&header, sizeof(header), 1, file) == 1 && header.magic == 0x33323146u &&
        header.version == 1 && header.width == feature_state.width && header.height == feature_state.height &&
        header.cells == feature_state.cells && header.units <= MAX_RECORDS &&
        header.native_hash == original_hash && header.native_size == original_size;
    u8 *body = 0;
    usize bytes = valid ? (usize)header.units * sizeof(struct UnitSave) + (usize)header.cells * sizeof(struct FireSave) : 0;
    if (valid && native_seek(file, 0, 2) == 0 && native_tell(file) == (long)(sizeof(header) + bytes) &&
        native_seek(file, sizeof(header), 0) == 0) {
        body = native_calloc(1, bytes ? bytes : 1);
        valid = body && native_read(body, 1, bytes, file) == bytes &&
            hash_bytes(2166136261u, body, bytes) == header.body_hash;
    } else valid = 0;
    native_close(file);
    if (valid) {
        restore_units((struct UnitSave *)body, header.units);
        struct FireSave *fires = (void *)(body + (usize)header.units * sizeof(struct UnitSave));
        for (u32 i = 0; i < header.cells; ++i) {
            if (!(fires[i].remaining >= 0 && fires[i].remaining <= 917504.0f) || !(fires[i].age >= 0)) continue;
            feature_state.tiles[i].remaining = fires[i].remaining;
            feature_state.tiles[i].age = fires[i].age;
            feature_state.tiles[i].active = fires[i].active == 1 && fires[i].remaining > 0;
        }
        for (u32 i = 0; i < 3; ++i) feature_state.camps[i] = header.camps[i];
        feature_state.fire_damage = header.fire_damage;
        feature_state.preserve_loaded_round = 1;
    }
    if (body) native_free(body);
    separate_legacy_units(scene);
    return result;
}
