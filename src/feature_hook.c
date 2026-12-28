/* Freestanding, position-relative extensions for the supported original ELF. */
typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned short u16;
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
extern const u8 game_state_vtable[] __asm__("ext_144400");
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
extern void native_text_wide(void *, const u16 *) __asm__("ext_945bc");
extern void native_font_ctor(void *) __asm__("ext_3f200");
extern int native_font_init(void *, const char *, int) __asm__("ext_3f290");
extern void *native_gui(void) __asm__("ext_3df10");
extern void *gui_textures __asm__("ext_149d90");
extern void *native_image_attr(void *, const char *) __asm__("ext_3bfc0");
extern void native_image_ctor(void *, void *) __asm__("ext_3db00");
extern void native_image_stretch(void *, float, float, float, float) __asm__("ext_8b6c8");
extern void native_flush(void *) __asm__("ext_3cd20");
extern void native_enable(u32) __asm__("ext_3c980");
extern void native_enable_array(u32) __asm__("ext_3c9f0");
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
struct Motion {
    void *unit;
    u64 uid;
    float blocked, repath;
    u32 displaced;
    float avoid_wait;
    int route_x, route_y;
    u32 route_valid;
};
struct State {
    void *scene, *rows;
    struct FireTile *tiles;
    u32 width, height, cells, loading;
    struct CampStats camps[3];
    u64 fire_damage;
    u32 friendly_live, enemy_live, ready, text_ready;
    u8 texts[8][0x30];
    u32 preserve_loaded_round;
    struct Motion *motions;
    u32 motion_capacity, frame;
    float frame_dt;
};
struct State feature_state;
void features_panel_cancel(void);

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
    features_panel_cancel();
    if (feature_state.tiles) native_free(feature_state.tiles);
    if (feature_state.motions) native_free(feature_state.motions);
    feature_state.motions = 0;
    feature_state.motion_capacity = feature_state.frame = 0;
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
    if (!++feature_state.frame) ++feature_state.frame;
    feature_state.frame_dt = dt;
    feature_state.friendly_live = feature_state.enemy_live = 0;
    for (u32 index = 0; index < feature_state.cells; ++index) {
        struct FireTile *fire = feature_state.tiles + index;
        fire->reservation = 0;
        int x = index % feature_state.width, y = index / feature_state.width;
        void *cell = grid(x, y);
        if (!cell) continue;
        void *pitch = P(cell, 8);
        if (pitch && I(pitch, 0xc) == 9 && !B(pitch, 0x28) && !B(pitch, 0x48)) {
            for (int dy = -1; dy <= 1 && !B(pitch, 0x48); ++dy)
                for (int dx = -1; dx <= 1 && !B(pitch, 0x48); ++dx)
                    if ((dx || dy) && source_burning(x + dx, y + dy)) native_pitch_burn(pitch);
        }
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

static float absolute(float value) { return value < 0 ? -value : value; }
static float clamp(float value, float low, float high) {
    return value < low ? low : value > high ? high : value;
}
static u64 unit_uid(void *unit) {
    void *meta = native_meta(unit, 1);
    return meta ? *(u64 *)((u8 *)meta + 8) : (u64)(uptr)unit;
}
static struct Motion *motion(void *unit) {
    if (!feature_state.motions) {
        u32 capacity = 256;
        while (capacity < feature_state.cells * 2 && capacity < 131072) capacity *= 2;
        feature_state.motions = native_calloc(capacity, sizeof(struct Motion));
        if (!feature_state.motions) return 0;
        feature_state.motion_capacity = capacity;
    }
    u64 uid = unit_uid(unit);
    u32 mask = feature_state.motion_capacity - 1;
    u32 index = (u32)(((uptr)unit >> 4) ^ uid * 2654435761u) & mask;
    for (u32 n = 0; n < 64; ++n, index = (index + 1) & mask) {
        struct Motion *entry = feature_state.motions + index;
        if (entry->unit == unit && entry->uid == uid) return entry;
        if (!entry->unit || entry->unit == unit) {
            native_memset(entry, 0, sizeof(*entry)); entry->unit = unit; entry->uid = uid;
            return entry;
        }
    }
    return 0;
}
static void *occupant(int x, int y, void *except) {
    void *cell = grid(x, y), *end = cell ? sentinel(cell) : 0, *node = first_node(cell);
    for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
        void *unit = P(node, 0x10);
        if (unit != except && living(unit)) return unit;
    }
    return 0;
}
static int ground(void *unit, int x, int y) {
    void *cell = grid(x, y), *definition = P(unit, 0x420);
    if (!cell || !definition) return 0;
    /* Terrain checks must not mistake the live-occupancy bit for terrain. */
    u32 flags = U(cell, 0); U(cell, 0) = flags & ~0x80u;
    int result = original_check(feature_state.scene, definition, x, y);
    U(cell, 0) = flags;
    return result;
}
static int edge(void *unit, int x, int y, int nx, int ny) {
    return ground(unit, nx, ny) && (nx == x || ny == y ||
        (ground(unit, nx, y) && ground(unit, x, ny)));
}
static void preview(void *unit, float dt, float *px, float *py) {
    void *cell = grid(I(unit, 0x10), I(unit, 0x14));
    float scale = cell && (U(cell, 0) & 6) ? 0.8f : 1.0f;
    float dx = F(unit, 0x30c) * dt * scale, dy = F(unit, 0x310) * dt * scale;
    *px = F(unit, 0x54) + dx; *py = F(unit, 0x58) + dy;
    if (B(unit, 0x326)) {
        if ((int)absolute(*px - F(unit, 0x328)) <= (int)absolute(dx)) *px = F(unit, 0x328);
        if ((int)absolute(*py - F(unit, 0x32c)) <= (int)absolute(dy)) *py = F(unit, 0x32c);
    }
}
static float arrival(void *unit, int x, int y) {
    int ox = I(unit, 0x10), oy = I(unit, 0x14);
    float vx = F(unit, 0x30c), vy = F(unit, 0x310), tx = 0, ty = 0;
    void *cell = grid(ox, oy);
    float scale = cell && (U(cell, 0) & 6) ? 0.8f : 1.0f;
    if (x != ox) {
        if (absolute(vx) < 0.001f) return 10000.0f;
        tx = (((float)(x > ox ? ox + 1 : ox) * 20) - F(unit, 0x54)) / (vx * scale);
    }
    if (y != oy) {
        if (absolute(vy) < 0.001f) return 10000.0f;
        ty = (((float)(y > oy ? oy + 1 : oy) * 20) - F(unit, 0x58)) / (vy * scale);
    }
    return tx > ty ? tx : ty;
}
int features_claim(void *unit, int x, int y, float dt) {
    struct FireTile *dest = tile(x, y);
    if (!dest || !living(unit) || absolute((float)(x - I(unit, 0x10))) > 1 ||
        absolute((float)(y - I(unit, 0x14))) > 1) return 0;
    void *current = occupant(x, y, unit);
    if (current) return 0;
    if (dest->reservation && dest->reservation != (uptr)unit &&
        occupant(x, y, 0) == (void *)dest->reservation) return 0;
    void *winner = unit; float best = arrival(unit, x, y); u64 uid = unit_uid(unit);
    for (int gy = y - 2; gy <= y + 2; ++gy) for (int gx = x - 2; gx <= x + 2; ++gx) {
        void *cell = grid(gx, gy), *end = cell ? sentinel(cell) : 0, *node = first_node(cell);
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
            void *other = P(node, 0x10);
            if (other == unit || !living(other) || B(other, 0x43e) || I(other, 0x64) == 0x10) continue;
            if (absolute((float)(x - I(other, 0x10))) > 1 || absolute((float)(y - I(other, 0x14))) > 1) continue;
            float px, py; preview(other, dt, &px, &py);
            if (px < 0 || py < 0 || (int)px / 20 != x || (int)py / 20 != y) continue;
            float time = arrival(other, x, y); u64 other_uid = unit_uid(other);
            if (time < best - 0.0001f || (absolute(time - best) <= 0.0001f && other_uid < uid)) {
                winner = other; best = time; uid = other_uid;
            }
        }
    }
    dest->reservation = (uptr)winner;
    return winner == unit;
}
static int reserve(void *unit, int x, int y) {
    struct FireTile *dest = tile(x, y);
    if (!dest || occupied(grid(x, y), unit)) return 0;
    if (dest->reservation && dest->reservation != (uptr)unit) return 0;
    dest->reservation = (uptr)unit; return 1;
}
static void goal(void *unit, int *x, int *y) {
    *x = B(unit, 0x70); *y = B(unit, 0x71);
    void *target = P(unit, 0x2d0);
    if (target && native_meta(target, 0) && living(target)) {
        *x = I(target, 0x10); *y = I(target, 0x14);
    } else if (B(unit, 0x443) == 1 || B(unit, 0x443) == 3 || B(unit, 0x443) == 5) {
        *x = B(unit, 0x441); *y = B(unit, 0x442);
    }
    if (!in_map(*x, *y) || (!*x && !*y && !B(unit, 0x326))) {
        *x = I(unit, 0x10) + (F(unit, 0x30c) > 0) - (F(unit, 0x30c) < 0);
        *y = I(unit, 0x14) + (F(unit, 0x310) > 0) - (F(unit, 0x310) < 0);
    }
}
static void repath(void *unit, struct Motion *entry) {
    if (!ai_global || B(unit, 0x43e) || (entry && entry->repath > 0)) return;
    int x, y; goal(unit, &x, &y);
    if (!in_map(x, y)) return;
    B(unit, 0x72) = I(unit, 0x10); B(unit, 0x73) = I(unit, 0x14);
    if (native_road(ai_global, unit, x, y) >= 0) {
        I(unit, 0x64) = 2; I(unit, 0x6c) = 0;
    }
    if (entry) entry->repath = 0.4f;
}
struct SearchNode { int x, y, parent; void *unit; };
static struct SearchNode search_nodes[256];
static const signed char directions[8][2] = {{0,1},{0,-1},{1,0},{-1,0},{1,1},{1,-1},{-1,1},{-1,-1}};
static int seen(u32 count, int x, int y) {
    for (u32 n = 0; n < count; ++n) if (search_nodes[n].x == x && search_nodes[n].y == y) return 1;
    return 0;
}
int features_detour(void *unit, int goal_x, int goal_y, int *x, int *y) {
    int ox = I(unit, 0x10), oy = I(unit, 0x14), best = 0;
    int score = (ox - goal_x) * (ox - goal_x) + (oy - goal_y) * (oy - goal_y);
    search_nodes[0] = (struct SearchNode){ox, oy, -1, unit}; u32 count = 1;
    for (u32 head = 0; head < count && count < 256; ++head) {
        int cx = search_nodes[head].x, cy = search_nodes[head].y;
        for (u32 d = 0; d < 8 && count < 256; ++d) {
            int nx = cx + directions[d][0], ny = cy + directions[d][1];
            struct FireTile *dest = tile(nx, ny);
            if (!dest || absolute((float)(nx - ox)) > 12 || absolute((float)(ny - oy)) > 12 ||
                seen(count, nx, ny) || !edge(unit, cx, cy, nx, ny) || occupant(nx, ny, unit) ||
                (dest->reservation && dest->reservation != (uptr)unit)) continue;
            search_nodes[count] = (struct SearchNode){nx, ny, (int)head, 0};
            int distance = (nx - goal_x) * (nx - goal_x) + (ny - goal_y) * (ny - goal_y);
            if (distance < score) { score = distance; best = (int)count; }
            ++count;
        }
    }
    if (!best) return 0;
    while (search_nodes[best].parent > 0) best = search_nodes[best].parent;
    *x = search_nodes[best].x; *y = search_nodes[best].y; return 1;
}
int features_push(void *unit, int forbidden_x, int forbidden_y) {
    if (!living(unit) || B(unit, 0x43e)) return 0;
    int ox = I(unit, 0x10), oy = I(unit, 0x14), tail = -1;
    search_nodes[0] = (struct SearchNode){ox, oy, -1, unit}; u32 count = 1;
    for (u32 head = 0; head < count && count < 256 && tail < 0; ++head) {
        struct SearchNode current = search_nodes[head];
        for (u32 d = 0; d < 8 && count < 256; ++d) {
            int nx = current.x + directions[d][0], ny = current.y + directions[d][1];
            struct FireTile *dest = tile(nx, ny);
            if (!dest || (nx == forbidden_x && ny == forbidden_y) || seen(count, nx, ny) ||
                absolute((float)(nx - ox)) > 12 || absolute((float)(ny - oy)) > 12 ||
                !edge(current.unit, current.x, current.y, nx, ny) || dest->reservation) continue;
            void *other = occupant(nx, ny, unit);
            if (other && (B(other, 0x43e) || I(other, 0x64) == 0x10)) continue;
            search_nodes[count] = (struct SearchNode){nx, ny, (int)head, other};
            if (!other) { tail = (int)count; break; }
            ++count;
        }
    }
    if (tail < 0) return 0;
    /* Find the entire legal chain first, then transfer from its empty end. */
    while (search_nodes[tail].parent >= 0) {
        int parent = search_nodes[tail].parent;
        void *moved = search_nodes[parent].unit;
        int old_x = I(moved, 0x10), old_y = I(moved, 0x14);
        original_change_grid(feature_state.scene, moved, search_nodes[tail].x, search_nodes[tail].y);
        F(moved, 0x54) = search_nodes[tail].x * 20.0f + 10;
        F(moved, 0x58) = search_nodes[tail].y * 20.0f + 10;
        struct Motion *entry = motion(moved);
        if (entry) { entry->displaced = feature_state.frame; entry->blocked = 0; }
        native_refresh(grid(old_x, old_y)); native_refresh(grid(search_nodes[tail].x, search_nodes[tail].y));
        repath(moved, entry); tail = parent;
    }
    return 1;
}
static int position_clear(void *unit, float px, float py) {
    int x = (int)px / 20, y = (int)py / 20;
    for (int gy = y - 1; gy <= y + 1; ++gy) for (int gx = x - 1; gx <= x + 1; ++gx) {
        void *cell = grid(gx, gy), *end = cell ? sentinel(cell) : 0, *node = first_node(cell);
        for (u32 n = 0; node && node != end && n < MAX_RECORDS; ++n, node = P(node, 0)) {
            void *other = P(node, 0x10); if (other == unit || !living(other)) continue;
            float dx = px - F(other, 0x54), dy = py - F(other, 0x58);
            float bx = F(unit, 0x54) - F(other, 0x54), by = F(unit, 0x58) - F(other, 0x58);
            if (dx * dx + dy * dy < 225.0f && dx * dx + dy * dy < bx * bx + by * by - 0.001f) return 0;
        }
    }
    return 1;
}
static void native_step(void *unit, float dt, float vx, float vy, int altered) {
    float old_vx = F(unit, 0x30c), old_vy = F(unit, 0x310); u8 moving = B(unit, 0x326);
    if (altered) { F(unit, 0x30c) = vx; F(unit, 0x310) = vy; B(unit, 0x326) = 0; }
    original_move(unit, dt);
    if (altered) { F(unit, 0x30c) = old_vx; F(unit, 0x310) = old_vy; B(unit, 0x326) = moving; }
}
static int engage(void *unit, void *other) {
    if (!other || I(other, 0x50) == I(unit, 0x50)) return 0;
    void *definition = P(unit, 0x420); float range = definition ? F(definition, 0x30) : F(unit, 0x40);
    float dx = F(unit, 0x54) - F(other, 0x54), dy = F(unit, 0x58) - F(other, 0x58);
    if (!(range > 0) || dx * dx + dy * dy > (range * 20 + 2) * (range * 20 + 2)) return 0;
    P(unit, 0x2d0) = other; I(unit, 0x60) = 0xc3; I(unit, 0x64) = 0x10;
    B(unit, 0x70) = I(other, 0x10); B(unit, 0x71) = I(other, 0x14);
    return 1;
}
void features_move(void *unit, float dt) {
    if (!living(unit) || feature_state.loading || !prepare(scene_global) || !(dt > 0 && dt <= 2.0f) || B(unit, 0x43e)) {
        original_move(unit, dt); return;
    }
    struct Motion *entry = motion(unit);
    if (entry && entry->repath > 0) entry->repath -= dt;
    if (entry && entry->avoid_wait > 0) entry->avoid_wait -= dt;
    void *locked = P(unit, 0x2d0);
    if (I(unit, 0x64) == 0x10 && locked && native_meta(locked, 0) && !living(locked)) {
        P(unit, 0x2d0) = 0; I(unit, 0x64) = 2;
    }
    if ((entry && entry->displaced && entry->displaced == feature_state.frame) ||
        (I(unit, 0x64) == 0x10 && locked && native_meta(locked, 0) && living(locked))) {
        native_step(unit, dt, 0, 0, 1); return;
    }
    float remaining = dt;
    for (u32 step = 0; remaining > 0.00001f && step < 64; ++step) {
        int ox = I(unit, 0x10), oy = I(unit, 0x14);
        if (!in_map(ox, oy)) { native_step(unit, remaining, 0, 0, 1); break; }
        float speed = absolute(F(unit, 0x30c));
        if (absolute(F(unit, 0x310)) > speed) speed = absolute(F(unit, 0x310));
        float part = speed > 0.001f && remaining * speed > 8 ? 8 / speed : remaining;
        float px, py; preview(unit, part, &px, &py);
        int nx = px >= 0 ? (int)px / 20 : -1, ny = py >= 0 ? (int)py / 20 : -1;
        int crossing = nx != ox || ny != oy;
        void *blocker = crossing ? occupant(nx, ny, unit) : 0;
        int allowed = !crossing || (edge(unit, ox, oy, nx, ny) && !blocker &&
            features_claim(unit, nx, ny, feature_state.frame_dt > 0 ? feature_state.frame_dt : dt));
        int altered = 0;
        if (!allowed || !position_clear(unit, px, py)) {
            int gx, gy; goal(unit, &gx, &gy);
            if (engage(unit, blocker ? blocker : occupant(gx, gy, unit))) {
                native_step(unit, remaining, 0, 0, 1); break;
            }
            int sx = 0, sy = 0, detour = 0;
            if (entry && entry->route_valid && (entry->route_x != ox || entry->route_y != oy) &&
                edge(unit, ox, oy, entry->route_x, entry->route_y) && !occupant(entry->route_x, entry->route_y, unit)) {
                sx = entry->route_x; sy = entry->route_y; detour = 1;
            } else if (!entry || entry->avoid_wait <= 0) {
                detour = features_detour(unit, gx, gy, &sx, &sy);
                if (entry) { entry->route_x = sx; entry->route_y = sy; entry->route_valid = detour; entry->avoid_wait = 0.15f; }
            }
            if (detour) {
                float tx = sx * 20.0f + 10 - F(unit, 0x54), ty = sy * 20.0f + 10 - F(unit, 0x58);
                float distance = absolute(tx) > absolute(ty) ? absolute(tx) : absolute(ty);
                float travel = part * speed; if (travel > distance) travel = distance;
                px = F(unit, 0x54) + (distance > 0 ? tx * travel / distance : 0);
                py = F(unit, 0x58) + (distance > 0 ? ty * travel / distance : 0);
                nx = (int)px / 20; ny = (int)py / 20; altered = 1;
                allowed = (nx == ox && ny == oy) || reserve(unit, nx, ny);
            } else {
                struct FireTile *dest = tile(nx, ny);
                if (dest && dest->reservation && dest->reservation != (uptr)unit && features_push(unit, nx, ny)) {
                    native_step(unit, remaining, 0, 0, 1); break;
                }
                px = clamp(px, ox * 20.0f + 0.1f, ox * 20.0f + 19.9f);
                py = clamp(py, oy * 20.0f + 0.1f, oy * 20.0f + 19.9f);
                nx = ox; ny = oy; allowed = 1; altered = 1;
            }
            if (entry) entry->blocked += part;
        }
        if (!allowed) { px = F(unit, 0x54); py = F(unit, 0x58); altered = 1; }
        if (!position_clear(unit, px, py)) {
            float low = 0, high = 1;
            for (u32 n = 0; n < 12; ++n) {
                float middle = (low + high) * 0.5f;
                if (position_clear(unit, F(unit, 0x54) + (px - F(unit, 0x54)) * middle,
                    F(unit, 0x58) + (py - F(unit, 0x58)) * middle)) low = middle; else high = middle;
            }
            px = F(unit, 0x54) + (px - F(unit, 0x54)) * low;
            py = F(unit, 0x58) + (py - F(unit, 0x58)) * low; altered = 1;
        }
        float vx = (px - F(unit, 0x54)) / part, vy = (py - F(unit, 0x58)) / part;
        void *cell = grid(ox, oy);
        if (cell && (U(cell, 0) & 6)) { vx /= 0.8f; vy /= 0.8f; }
        native_step(unit, part, vx, vy, altered);
        nx = (int)F(unit, 0x54) / 20; ny = (int)F(unit, 0x58) / 20;
        if (in_map(nx, ny) && (nx != I(unit, 0x10) || ny != I(unit, 0x14)) && reserve(unit, nx, ny)) {
            float world_x = F(unit, 0x54), world_y = F(unit, 0x58);
            original_change_grid(scene_global, unit, nx, ny);
            F(unit, 0x54) = world_x; F(unit, 0x58) = world_y;
            native_refresh(grid(ox, oy)); native_refresh(grid(nx, ny));
        }
        if (altered && (I(unit, 0x10) != ox || I(unit, 0x14) != oy)) repath(unit, entry);
        remaining -= part;
    }
}
void features_change_grid(void *scene, void *unit, int x, int y) {
    int ox = I(unit, 0x10), oy = I(unit, 0x14);
    if (!feature_state.loading && living(unit) && !B(unit, 0x43e) && prepare(scene) &&
        (x != ox || y != oy) && (!edge(unit, ox, oy, x, y) || !reserve(unit, x, y))) {
        F(unit, 0x54) = clamp(F(unit, 0x54), ox * 20.0f + 0.1f, ox * 20.0f + 19.9f);
        F(unit, 0x58) = clamp(F(unit, 0x58), oy * 20.0f + 0.1f, oy * 20.0f + 19.9f);
        return;
    }
    original_change_grid(scene, unit, x, y);
    native_refresh(native_grid(scene, ox, oy)); native_refresh(native_grid(scene, x, y));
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

struct Panel {
    u32 ready, initialized, open, captured, dragging, fold, has_unit;
    int touch_id;
    float x, y, width, height, screen_width, screen_height, grab_x, grab_y;
    void *skin_resource;
    u8 font[0x50], images[3][0x90], texts[16][0x30];
};
struct Panel feature_panel;
void features_panel_cancel(void) {
    feature_panel.captured = feature_panel.dragging = feature_panel.fold = 0;
    feature_panel.skin_resource = 0;
}

const char *features_unit_name(void *unit) {
    int id = native_unit_id(unit);
    if (id >= 16 && id <= 19) id -= 16;
    else if (id >= 20 && id <= 26) id -= 16;
    else if (id == 27 || id == 28) id -= 15;
    else if (id == 29) id = 14;
    switch (id) {
    case 0: case 46: return u8"\u957f\u77db\u5175";
    case 1: return u8"\u621f\u5175";
    case 2: return u8"\u6218\u65a7\u5175";
    case 3: case 47: return u8"\u8fd1\u536b\u519b";
    case 4: return u8"\u519c\u592b";
    case 5: return u8"\u58eb\u5175";
    case 6: case 45: return u8"\u5251\u58eb";
    case 7: return u8"\u9a91\u5175";
    case 8: return u8"\u91cd\u9a91\u5175";
    case 9: case 43: return u8"\u5f13\u7bad\u624b";
    case 10: return u8"\u795e\u7bad\u624b";
    case 11: case 33: return u8"\u5f29\u5175";
    case 12: return u8"\u94c1\u9524\u5175";
    case 13: return u8"\u9a91\u58eb";
    case 14: return u8"\u5723\u9a91\u58eb";
    case 15: return u8"\u4e9a\u745f";
    case 30: return u8"\u7ef4\u4eac\u6218\u58eb";
    case 31: return u8"\u91ce\u86ee\u4eba";
    case 32: return u8"\u653b\u57ce\u51b2\u8f66";
    case 34: case 42: return u8"\u53f7\u89d2\u5175";
    case 35: return u8"\u6295\u77f3\u8f66";
    case 36: case 37: case 38: case 39: case 40: case 41: case 52: case 53:
        return u8"\u654c\u519b\u9996\u9886";
    case 44: return u8"\u9a91\u5c04\u624b";
    case 48: return u8"\u5f29\u70ae";
    case 49: return u8"\u9a86\u9a7c\u9a91\u5175";
    case 50: return u8"\u5974\u96b6\u5175";
    case 51: return u8"\u4fee\u58eb";
    case 99: return u8"\u4e9a\u745f\uff08\u9a91\u4e58\uff09";
    default: return u8"\u672a\u77e5\u5175\u79cd";
    }
}
static void panel_bounds(void) {
    void *gui = native_gui();
    float width = gui ? F(gui, 0x3c) : 0, height = gui ? F(gui, 0x40) : 0;
    if (!(width >= 320 && width <= 8192)) width = 960;
    if (!(height >= 240 && height <= 8192)) height = 640;
    feature_panel.screen_width = width; feature_panel.screen_height = height;
    feature_panel.width = width > 340 ? 324 : width - 16;
    feature_panel.height = !feature_panel.open ? 34 : feature_panel.has_unit ? 338 : 176;
    if (feature_panel.height > height - 8) feature_panel.height = height - 8;
    if (!feature_panel.initialized) {
        feature_panel.x = width - feature_panel.width - 12; feature_panel.y = 54;
        feature_panel.initialized = 1;
    }
    feature_panel.x = clamp(feature_panel.x, 4, width - feature_panel.width - 4);
    feature_panel.y = clamp(feature_panel.y, 4, height - feature_panel.height - 4);
}
static void wide_text(const char *value, u16 *wide, u32 capacity) {
    u32 count = 0; const u8 *text = (const u8 *)value;
    while (*text && count + 1 < capacity) {
        u32 code = *text++;
        if (code >= 0xe0 && code < 0xf0 && text[0] && text[1]) {
            code = ((code & 15) << 12) | ((text[0] & 63) << 6) | (text[1] & 63); text += 2;
        } else if (code >= 0xc0 && code < 0xe0 && text[0]) {
            code = ((code & 31) << 6) | (text[0] & 63); ++text;
        } else if (code >= 0x80) code = '?';
        wide[count++] = (u16)code;
    }
    wide[count] = 0;
}
static void text_row(u32 row, const char *value, float x, float y, u32 color) {
    u16 wide[192]; wide_text(value, wide, 192);
    native_text_wide(feature_panel.texts[row], wide);
    native_text_color(feature_panel.texts[row], color);
    native_text_draw(feature_panel.texts[row], x, y, 0);
}
static void panel_flush(void *graphics) {
    native_flush(graphics); P(graphics, 0x28) = 0;
    native_enable(0xde1); native_enable_array(0x8078);
}
static void panel_skin(void *graphics) {
    float x = feature_panel.x, y = feature_panel.y, w = feature_panel.width, h = feature_panel.height;
    native_rect(graphics, 0x80000000u, x + 3, y + 4, w, h);
    native_rect(graphics, 0xf02a2118u, x, y, w, h);
    native_rect(graphics, 0xffb89c64u, x, y, w, 2);
    native_rect(graphics, 0xffb89c64u, x, y + h - 2, w, 2);
    native_rect(graphics, 0xffb89c64u, x, y, 2, h);
    native_rect(graphics, 0xffb89c64u, x + w - 2, y, 2, h);
    if (gui_textures && feature_panel.skin_resource != gui_textures) {
        for (u32 i = 0; i < 3; ++i) {
            const char *name = i == 0 ? "board_unit1.png" : i == 1 ? "board_unit2.png" : "board_unit3.png";
            void *attr = native_image_attr(gui_textures, name);
            if (!attr) return;
            native_image_ctor(feature_panel.images[i], attr);
        }
        feature_panel.skin_resource = gui_textures;
    }
    if (feature_panel.skin_resource) {
        panel_flush(graphics);
        native_image_stretch(feature_panel.images[0], x, y, 28, h);
        native_image_stretch(feature_panel.images[1], x + 28, y, w - 40, h);
        native_image_stretch(feature_panel.images[2], x + w - 12, y, 12, h);
    }
    native_rect(graphics, 0xc04c3820u, x + 3, y + 3, w - 6, 28);
    native_rect(graphics, 0xffb89c64u, x + 10, y + 33, w - 20, 1);
    if (feature_panel.open && feature_panel.has_unit)
        native_rect(graphics, 0xff8d774du, x + 12, y + 171, w - 24, 1);
    panel_flush(graphics);
}
void features_draw(void) {
    if (!game_global || B(game_global, 0xc) || !feature_state.ready) return;
    void *manager = native_state_manager(), *state = manager ? P(manager, 0x38) : 0;
    if (!state || P(state, 0) != game_state_vtable + 16) return;
    if (!feature_panel.ready) {
        native_font_ctor(feature_panel.font);
        if (!native_font_init(feature_panel.font, "feature_panel_cn_hd.fnt", 1)) return;
        for (u32 i = 0; i < 16; ++i) {
            native_text_ctor(feature_panel.texts[i]); native_text_init(feature_panel.texts[i], feature_panel.font);
        }
        feature_panel.open = 1; feature_panel.ready = 1;
    }
    void *unit = state ? P(state, 0x48) : 0, *meta = native_meta(unit, 0);
    if (!meta || !living(unit)) unit = 0;
    feature_panel.has_unit = unit != 0; panel_bounds();
    void *graphics = native_graphics(); if (!graphics) return;
    panel_skin(graphics);
    float x = feature_panel.x + 14, y = feature_panel.y;
    text_row(0, u8"\u6218\u6597\u7edf\u8ba1", x, y + 7, 0xfff2d9a1u);
    text_row(1, feature_panel.open ? u8"\u6536\u8d77" : u8"\u5c55\u5f00", x + feature_panel.width - 70, y + 7, 0xfff2d9a1u);
    if (!feature_panel.open) { panel_flush(graphics); return; }
    char value[192];
    text_row(2, u8"\u6218\u573a\u6c47\u603b", x, y + 45, 0xffe2c58du);
    native_format(value, sizeof(value), u8"\u6211\u65b9\u5b58\u6d3b\uff1a%u  \u654c\u65b9\u5b58\u6d3b\uff1a%u", feature_state.friendly_live, feature_state.enemy_live);
    text_row(3, value, x, y + 71, 0xfff8ead0u);
    native_format(value, sizeof(value), u8"\u9020\u6210\u4f24\u5bb3\uff1a%llu", feature_state.camps[1].damage);
    text_row(4, value, x, y + 95, 0xfff8ead0u);
    native_format(value, sizeof(value), u8"\u51fb\u6740\uff1a%u  \u9635\u4ea1\uff1a%u", feature_state.camps[1].kills, feature_state.camps[1].deaths);
    text_row(5, value, x, y + 119, 0xfff8ead0u);
    native_format(value, sizeof(value), u8"\u706b\u7130\u4f24\u5bb3\uff1a%llu", feature_state.fire_damage);
    text_row(6, value, x, y + 143, 0xffe2c58du);
    if (unit) {
        native_format(value, sizeof(value), u8"\u5175\u79cd\uff1a%s", features_unit_name(unit));
        text_row(7, value, x, y + 182, 0xffe2c58du);
        native_format(value, sizeof(value), u8"\u9635\u8425\uff1a%s  \u7b49\u7ea7\uff1a%d", I(unit, 0x50) == 1 ? u8"\u6211\u65b9" : u8"\u654c\u65b9", I(unit, 0x430));
        text_row(8, value, x, y + 207, 0xfff8ead0u);
        native_format(value, sizeof(value), u8"\u7ecf\u9a8c\uff1a%u/%u  \u751f\u547d\uff1a%d/%d", U(meta, 16), 50u * ((u32)I(unit, 0x430) + 1), I(unit, 0x30), I(unit, 0x2c));
        text_row(9, value, x, y + 231, 0xfff8ead0u);
        native_format(value, sizeof(value), u8"\u653b\u51fb\uff1a%d  \u9632\u5fa1\uff1a%d", I(unit, 0x38), I(unit, 0x34));
        text_row(10, value, x, y + 255, 0xfff8ead0u);
        native_format(value, sizeof(value), u8"\u901f\u5ea6\uff1a%.1f  \u5c04\u7a0b\uff1a%.1f", (double)F(unit, 0x3c), (double)F(unit, 0x40));
        text_row(11, value, x, y + 279, 0xfff8ead0u);
        native_format(value, sizeof(value), u8"\u4e2a\u4eba\u4f24\u5bb3\uff1a%u  \u51fb\u6740\uff1a%u", U(meta, 20), U(meta, 24));
        text_row(12, value, x, y + 303, 0xfff8ead0u);
    }
    panel_flush(graphics);
}
int features_panel_touch(int kind, int id, float x, float y) {
    if (!feature_panel.ready || !game_global || B(game_global, 0xc) || !feature_state.ready) return 0;
    void *manager = native_state_manager(), *state = manager ? P(manager, 0x38) : 0;
    if (!state || P(state, 0) != game_state_vtable + 16) { features_panel_cancel(); return 0; }
    panel_bounds();
    if (kind == 0) {
        if (feature_panel.captured || x < feature_panel.x || x > feature_panel.x + feature_panel.width ||
            y < feature_panel.y || y > feature_panel.y + feature_panel.height) return 0;
        feature_panel.captured = 1; feature_panel.touch_id = id;
        feature_panel.fold = y <= feature_panel.y + 34 && x >= feature_panel.x + feature_panel.width - 60;
        feature_panel.dragging = y <= feature_panel.y + 34 && !feature_panel.fold;
        feature_panel.grab_x = x - feature_panel.x; feature_panel.grab_y = y - feature_panel.y;
        return 1;
    }
    if (!feature_panel.captured || feature_panel.touch_id != id) return 0;
    if (kind == 1 && feature_panel.dragging) {
        feature_panel.x = x - feature_panel.grab_x; feature_panel.y = y - feature_panel.grab_y;
        panel_bounds();
    } else if (kind == 2) {
        if (feature_panel.fold && x >= feature_panel.x + feature_panel.width - 60 &&
            x <= feature_panel.x + feature_panel.width && y >= feature_panel.y && y <= feature_panel.y + 34) {
            feature_panel.open = !feature_panel.open; panel_bounds();
        }
        feature_panel.captured = feature_panel.dragging = feature_panel.fold = 0;
    }
    return 1;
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
