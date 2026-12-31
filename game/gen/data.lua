-- 자동 변환. 고칠 때는 원본을 고치고 다시 변환한다
require('js')
local root = ROOT
local _M = {}
local _K = {
KEYS({"name", "color", "mul", "aff"}),
KEYS({"name", "color", "val"}),
KEYS({"scrap", "cloth", "parts", "chem", "food", "water", "meds", "ammo"}),
KEYS({"name", "dmg", "spd", "range", "poise", "wt", "cut", "kb", "look"}),
KEYS({"name", "dmg", "spd", "range", "poise", "crit", "wt", "cut", "kb", "look"}),
KEYS({"crowbar", "bat", "knife", "axe", "hammer", "machete"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "noise", "look", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "noise", "ammoEvery", "look", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "noise", "pierce", "kb", "poise", "look", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "heat", "noise", "ammoEvery", "auto", "reach", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "heat", "noise", "ammoEvery", "auto", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "burst", "gap", "spread", "noise", "ammoEvery", "reach", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "heat", "noise", "ammoEvery", "auto", "pierce", "kb", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "noise", "reach", "kb", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "pierce", "cost", "noise", "reach", "kb", "poise", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "heat", "spin", "noise", "ammoEvery", "auto", "reach", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "boom", "cost", "noise", "reach", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "pierce", "noise", "look", "long", "lv", "mz", "kick"}),
KEYS({"name", "cls", "cal", "mode", "tip", "dmg", "cd", "pellets", "spread", "noise", "ammoEvery", "auto", "look", "lv", "mz", "kick"}),
KEYS({"pistol", "glock", "deagle", "mp5", "k1a", "k2", "m4", "ak47", "shotgun", "benelli", "k14", "k3", "m79", "crossbow", "nailgun"}),
KEYS({"name", "hp", "armor"}),
KEYS({"jacket", "vest", "padding", "raincoat"}),
KEYS({"cdr"}),
KEYS({"name", "st"}),
KEYS({"hpPct"}),
KEYS({"burn"}),
KEYS({"luck"}),
KEYS({"crit"}),
KEYS({"watch", "photo", "lighter", "coin", "whistle"}),
KEYS({"hp", "armor"}),
KEYS({"armor"}),
KEYS({"hp", "streg"}),
KEYS({"hardhat", "gasmask", "goggles", "beanie"}),
KEYS({"atk"}),
KEYS({"aspd"}),
KEYS({"shock"}),
KEYS({"work", "leather", "tactical", "rubber"}),
KEYS({"bag"}),
KEYS({"armor", "hp"}),
KEYS({"hp"}),
KEYS({"cargo", "knee", "denim"}),
KEYS({"spd"}),
KEYS({"stam"}),
KEYS({"hush"}),
KEYS({"boots", "sneakers", "hiking", "soft"}),
KEYS({"name", "w"}),
KEYS({"head", "armor", "hands", "legs", "feet", "charm", "melee", "gun"}),
KEYS({"hardhat", "gasmask", "goggles", "beanie", "work", "leather", "tactical", "rubber", "cargo", "knee", "denim", "boots", "sneakers", "hiking", "soft"}),
KEYS({"hp", "armor", "luck", "streg", "atk", "aspd", "crit", "shock", "bag", "spd", "stam", "hush", "cdr", "hpPct", "burn"}),
KEYS({"id", "name", "lo", "hi", "pct"}),
KEYS({"name", "desc", "max", "st", "icon"}),
KEYS({"cdmg"}),
KEYS({"armor", "ward"}),
KEYS({"spd", "cut"}),
KEYS({"streg", "stam"}),
KEYS({"search", "sxp"}),
KEYS({"bag", "hp"}),
KEYS({"leech"}),
KEYS({"hush", "sneak"}),
KEYS({"counter"}),
KEYS({"boom"}),
KEYS({"charge"}),
KEYS({"cdr", "focus", "skl"}),
KEYS({"back", "fin"}),
KEYS({"heavy", "quick", "vital", "cruel", "tough", "thick", "light", "breath", "rummage", "lucky", "pack", "feast", "hush", "counter", "flame", "volt", "boom", "saver", "focus", "wide"}),
KEYS({"name", "color", "b", "w"}),
KEYS({"ward", "cut", "charge", "focus", "boom"}),
KEYS({"name", "from", "need", "desc", "icon"}),
KEYS({"inferno", "storm", "reaper", "ghost", "fortress", "jackpot", "quake", "vampire"}),
KEYS({"name", "desc", "cd", "kind", "dist", "mul"}),
KEYS({"name", "desc", "cd", "kind", "pct", "per", "push", "mul"}),
KEYS({"name", "desc", "cd", "kind", "r", "mul"}),
KEYS({"name", "desc", "cd", "kind", "dur"}),
KEYS({"name", "desc", "cd", "kind", "n", "mul"}),
KEYS({"aspd", "spd", "atk"}),
KEYS({"name", "desc", "cd", "kind", "dur", "st", "regen"}),
KEYS({"name", "desc", "cd", "kind", "r", "dur", "mul", "color"}),
KEYS({"name", "desc", "cd", "kind", "dist", "mul", "stun", "guard"}),
KEYS({"name", "desc", "cd", "kind", "r", "mul", "delay"}),
KEYS({"spd", "aspd", "shock"}),
KEYS({"name", "desc", "cd", "kind", "dur", "style", "trail", "trailR", "trailMul", "st"}),
KEYS({"name", "desc", "cd", "kind", "dur", "mul"}),
KEYS({"name", "desc", "cd", "kind", "n", "mul", "aim", "style", "safe"}),
KEYS({"name", "desc", "cd", "kind", "n", "mul", "leech"}),
KEYS({"name", "desc", "cd", "kind", "pct", "push", "mul", "guard", "style"}),
KEYS({"name", "desc", "cd", "kind", "r", "dur", "mul", "boss", "spread", "color"}),
KEYS({"name", "desc", "cd", "kind", "n", "dur", "durElite"}),
KEYS({"name", "desc", "cd", "kind", "dur", "mul", "r", "style"}),
KEYS({"name", "desc", "cd", "kind", "r", "mul", "style", "safe"}),
KEYS({"name", "desc", "cd", "kind", "n", "mul", "style", "safe"}),
KEYS({"name", "desc", "cd", "kind", "r", "dur", "mul", "boss", "fire", "color"}),
KEYS({"rush", "patch", "smash", "vanish", "snare", "stim", "flask", "bash", "charge", "phantom", "overdrive", "sentry", "bribe", "surgery", "halo", "plague", "tame", "bulwark", "warden", "demolish", "napalm"}),
KEYS({"spd", "sneak", "crit", "hpPct"}),
KEYS({"name", "tier", "color", "move", "desc", "skill", "st", "next"}),
KEYS({"luck", "bag", "search", "hpPct"}),
KEYS({"leech", "aspd"}),
KEYS({"cdr", "atk"}),
KEYS({"armor", "hpPct"}),
KEYS({"atk", "boom"}),
KEYS({"id", "delay", "m"}),
KEYS({"crit", "cdmg", "hpPct", "armor"}),
KEYS({"name", "tier", "color", "twist", "tip", "desc", "skill", "st"}),
KEYS({"id", "v", "max", "dur", "lunge"}),
KEYS({"spd", "aspd", "shock", "leech", "hpPct", "armor"}),
KEYS({"id", "m", "n", "r"}),
KEYS({"cdr", "gun", "hpPct", "armor"}),
KEYS({"id", "v"}),
KEYS({"luck", "boom", "hpPct", "armor"}),
KEYS({"id", "low"}),
KEYS({"aspd", "crit", "hpPct", "armor", "leech"}),
KEYS({"id", "max"}),
KEYS({"atk", "armor", "hpPct"}),
KEYS({"id", "need", "r", "n"}),
KEYS({"atk", "cdr", "hpPct", "armor"}),
KEYS({"id", "need", "cut", "boss"}),
KEYS({"hpPct", "atk"}),
KEYS({"id", "win", "r", "m"}),
KEYS({"id", "r", "slow"}),
KEYS({"atk", "reach", "hpPct", "armor"}),
KEYS({"id", "dx", "m"}),
KEYS({"atk", "boom", "hpPct", "armor"}),
KEYS({"id", "r", "t", "m"}),
KEYS({"burn", "atk", "hpPct", "armor"}),
KEYS({"runner", "scav", "medic", "toxic", "guard", "blaster", "phantomist", "racer", "tinker", "dealer", "surgeon", "savior", "plaguedoc", "immune", "castle", "jailer", "razer", "pyro"}),
KEYS({"name", "max", "up"}),
KEYS({"p", "c", "s", "fork"}),
KEYS({"id", "name", "max", "st", "desc"}),
KEYS({"id", "name", "max", "desc"}),
KEYS({"name", "icon", "nodes"}),
KEYS({"search"}),
KEYS({"fight", "live", "loot"}),
KEYS({"echo", "guard", "haste", "drain", "chain", "refund", "burn"}),
KEYS({"v"}),
KEYS({"refund"}),
KEYS({"echo", "refund"}),
KEYS({"v", "t"}),
KEYS({"burn", "haste"}),
KEYS({"t"}),
KEYS({"burn", "guard"}),
KEYS({"haste", "echo"}),
KEYS({"m", "t"}),
KEYS({"burn", "drain"}),
KEYS({"chain", "haste"}),
KEYS({"chain"}),
KEYS({"haste"}),
KEYS({"echo"}),
KEYS({"rush", "snare", "halo", "warden", "demolish", "napalm", "bribe", "surgery", "sentry", "tame", "overdrive", "smash"}),
KEYS({"skill", "body", "forks", "tune", "pick"}),
KEYS({"t", "m", "pose"}),
KEYS({"t", "m", "pose", "fin"}),
KEYS({"name", "tip", "steps"}),
KEYS({"t", "m", "pose", "fin", "pass", "behind", "dash", "kx", "ky"}),
KEYS({"name", "tip", "turn", "steps"}),
KEYS({"t", "m", "pose", "fin", "rng", "kx", "bag"}),
KEYS({"name", "tip", "matP", "steps"}),
KEYS({"t", "m", "pose", "lunge"}),
KEYS({"name", "tip", "proc", "heal", "steps"}),
KEYS({"max", "dur", "m"}),
KEYS({"name", "tip", "tox", "steps"}),
KEYS({"win", "cut", "up"}),
KEYS({"t", "m", "pose", "poise"}),
KEYS({"name", "tip", "block", "steps"}),
KEYS({"delay", "r", "m", "noise"}),
KEYS({"name", "tip", "blast", "steps"}),
KEYS({"base", "slip", "packswing", "jab", "coat", "parry", "nail"}),
KEYS({"hp", "atk", "spd", "crit", "bag", "luck"}),
KEYS({"coat", "coat2", "pants", "skin", "hair", "extra", "scarf"}),
KEYS({"name", "age", "role", "line", "base", "weapon", "skill", "jobs", "look", "trait"}),
KEYS({"hajun", "soyul", "taesik"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "lurk"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "ranged"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "burst"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "scream"}),
KEYS({"name", "hp", "dmg", "spd", "range", "wind", "rec", "xp", "poise", "h", "w", "front"}),
KEYS({"walker", "runner", "crawler", "spitter", "bloater", "screamer", "riot"}),
KEYS({"name", "title", "hp", "dmg", "spd", "xp", "h", "w", "moves", "look", "sig"}),
KEYS({"swipe", "slam"}),
KEYS({"name", "title", "hp", "dmg", "spd", "xp", "h", "w", "moves", "tune", "look", "sig"}),
KEYS({"swipe"}),
KEYS({"slam", "charge"}),
KEYS({"name", "title", "hp", "dmg", "rest", "spd", "xp", "h", "w", "moves", "look", "sig"}),
KEYS({"manager", "butcher", "driver", "nurse", "captain", "chorus"}),
KEYS({"wind", "max", "rec"}),
KEYS({"wind", "min", "rec"}),
KEYS({"wind", "rec"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "v", "w", "h", "foe", "lend"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "gap", "fall", "step", "r"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "len", "h", "max", "pull", "then", "lend"}),
KEYS({"name", "say", "wind", "next", "rec", "cd", "dmg", "n", "step", "w", "max"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "v", "w", "h", "self"}),
KEYS({"name", "say", "wind", "next", "rec", "cd", "dmg", "n", "v", "stuck"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "dark", "wait", "sting", "len", "sick", "lend"}),
KEYS({"name", "say", "wind", "rec", "cd", "gap", "heal", "dur", "cap", "uses", "stun"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "v", "dur", "front", "back", "shove", "len", "max", "lend"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "r", "dur", "gap"}),
KEYS({"name", "say", "wind", "rec", "cd", "dmg", "n", "step", "v", "swell"}),
KEYS({"name", "cd", "slow"}),
KEYS({"swipe", "slam", "charge", "volley", "summon", "leap", "till", "markdown", "hook", "chop", "train", "transfer", "lights", "drip", "wall", "gas", "voices", "borrow"}),
KEYS({"hp", "dmg", "max", "first"}),
KEYS({"swipe", "slam", "leap"}),
KEYS({"dmg", "hp", "rest"}),
KEYS({"at", "part", "max"}),
KEYS({"zone", "hp", "spd", "warn"}),
KEYS({"bossOpen", "bossGuard", "bossOver", "bossLv", "bossXp", "chain", "chainWind", "last", "cue", "gap", "gapV", "hurtCut", "lvHeal", "meal", "dusk", "nightGear", "nightTier", "nightXp", "nightSpawn", "nightMin", "nightStep", "nightDmg", "nightSpawnFirst", "elite", "petBoss", "wound", "chaser", "evoWeight"}),
KEYS({"walker", "crawler"}),
KEYS({"food", "water", "scrap", "cloth", "ammo"}),
KEYS({"id", "name", "tip", "on", "none", "n", "r", "dur"}),
KEYS({"id", "name", "lv", "chunks", "boss", "time", "hpK", "dmgK", "foes", "dens", "loot", "theme", "rule", "part"}),
KEYS({"walker", "runner", "crawler"}),
KEYS({"food", "water", "cloth", "scrap", "chem"}),
KEYS({"id", "name", "tip", "warnText", "on", "n", "reach", "mul", "stun", "boss", "delay"}),
KEYS({"walker", "runner", "spitter", "crawler"}),
KEYS({"scrap", "parts", "water", "ammo", "cloth"}),
KEYS({"id", "name", "tip", "every", "first", "warn", "v", "h", "w", "pl", "foe", "elite", "bossPct"}),
KEYS({"walker", "spitter", "screamer", "bloater", "runner"}),
KEYS({"meds", "chem", "cloth", "parts", "water"}),
KEYS({"id", "name", "tip", "every", "dur", "warn", "lose", "see"}),
KEYS({"riot", "runner", "walker", "screamer", "spitter"}),
KEYS({"ammo", "parts", "scrap", "meds", "food"}),
KEYS({"id", "name", "tip", "on", "n", "r"}),
KEYS({"riot", "bloater", "screamer", "runner", "spitter"}),
KEYS({"parts", "chem", "meds", "ammo", "food"}),
KEYS({"id", "name", "tip", "every", "warn", "dur", "with", "against", "drift", "push", "fall", "fallPct"}),
KEYS({"name", "time", "rolls", "gear", "tier"}),
KEYS({"name", "time", "rolls", "gear", "tier", "only"}),
KEYS({"name", "time", "rolls", "gear", "tier", "only", "slots"}),
KEYS({"name", "time", "rolls", "gear", "tier", "only", "item"}),
KEYS({"name", "time", "rolls", "gear", "tier", "min", "trap"}),
KEYS({"name", "time", "sp", "label", "tier"}),
KEYS({"name", "time", "sp", "label", "tier", "noise"}),
KEYS({"trash", "box", "car", "shelf", "vending", "locker", "medkit", "stash", "safe", "arms", "aidbox", "vault", "stashed", "note", "armory", "mailbox", "relay", "event"}),
KEYS({"p", "c"}),
KEYS({"zone", "line", "p", "c"}),
KEYS({"zone", "p", "c"}),
KEYS({"low", "steps", "high", "floor2", "open", "bridge", "roofs", "aisle", "platform", "ward", "cells", "climb"}),
KEYS({"name", "say", "desc", "short", "star", "need"}),
KEYS({"name", "say", "desc", "short", "star", "need", "needRare"}),
KEYS({"parcel", "stock", "relay", "bounty", "night"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower"}),
KEYS({"gear", "mw", "xp"}),
KEYS({"gear", "mw", "xp", "reroll"}),
KEYS({"gear", "mw", "xp", "reroll", "ammo"}),
KEYS({"label", "note"}),
KEYS({"parts"}),
KEYS({"label", "cost", "note"}),
KEYS({"name", "text", "a", "b"}),
KEYS({"scrap"}),
KEYS({"van", "vend", "pack"}),
KEYS({"v", "r", "m", "min", "rest", "cd"}),
KEYS({"v", "m", "stun"}),
KEYS({"hp", "p", "t", "r", "dur", "at", "heal"}),
KEYS({"max", "v"}),
KEYS({"n", "calm", "rush"}),
KEYS({"lift", "jug", "airV", "foeV", "airN", "apex", "hang", "dive", "bowl", "up", "exe", "lunge", "turn"}),
KEYS({"c", "p"}),
KEYS({"alley", "mart", "metro", "hospital", "police", "tower", "store", "home", "roof", "boiler", "office", "depot"}),
KEYS({"start", "main", "up", "down", "exit", "secret", "boss"}),
KEYS({"food", "water", "cloth", "meds", "chem", "parts", "scrap", "ammo"}),
KEYS({"name", "w", "art", "c"}),
KEYS({"name", "w", "art", "trap", "c"}),
KEYS({"cache", "arms", "aid", "trap", "trace"}),
KEYS({"food", "water"}),
KEYS({"name", "cost", "max", "heal", "desc"}),
KEYS({"cloth"}),
KEYS({"name", "cost", "item", "desc"}),
KEYS({"meds"}),
KEYS({"name", "cost", "max", "heal", "wound", "desc"}),
KEYS({"chem"}),
KEYS({"scrap", "parts"}),
KEYS({"name", "cost", "ammo", "desc"}),
KEYS({"eat", "wrap", "dose", "fuse", "load"}),
KEYS({"start", "fight", "ambush", "store", "elite", "exit", "boss", "secret"}),
KEYS({"id", "bt", "pri", "text", "key", "when", "done"}),
KEYS({"id", "boss", "pri", "text", "when", "done"}),
KEYS({"id", "boss", "pri", "bt", "text", "when", "done"}),
KEYS({"id", "boss", "pri", "bt", "text", "key", "when", "done"}),
KEYS({"id", "pri", "text", "key", "when", "done"}),
KEYS({"id", "pri", "bt", "text", "key", "when", "done"}),
KEYS({"id", "pri", "bt", "text", "key", "now", "when", "done"}),
KEYS({"id", "pri", "sec", "text", "when", "done"}),
KEYS({"id", "pri", "text", "when", "done"}),
KEYS({"id", "pri", "sec", "text", "key", "when", "done"}),
KEYS({"id", "pri", "bt", "text", "when", "done"}),
KEYS({"id"}),
KEYS({"name", "alley", "mart", "metro", "hospital", "police", "tower"}),
KEYS({"name", "color", "tip", "down", "hp"}),
KEYS({"name", "color", "tip", "v", "max", "wind"}),
KEYS({"name", "color", "tip", "front"}),
KEYS({"name", "color", "tip", "r", "t", "cd"}),
KEYS({"rise", "rage", "hard", "rot"}),
KEYS({"hpK", "dmgK", "hp", "dmg"}),
KEYS({"lv", "lvUp", "hp", "dmg", "bossHp", "bossUp", "time", "base", "tier", "tierUp", "legend"}),
KEYS({"name", "desc"}),
KEYS({"long", "angry", "thin", "guest", "empty"}),
KEYS({3, 6, 10}),
KEYS({"slot", "name", "desc"}),
KEYS({"carry", "lasttrain", "receipt", "laststock", "onemore", "fragile", "padded", "stopped", "stamp", "lamp", "grip", "stance", "heel", "ember"}),
KEYS({"name", "desc", "max", "cost"}),
KEYS({"cloth", "scrap"}),
KEYS({"cloth", "scrap", "parts"}),
KEYS({"scrap", "water"}),
KEYS({"scrap", "chem"}),
KEYS({"scrap", "cloth"}),
KEYS({"cloth", "meds"}),
KEYS({"cloth", "meds", "chem"}),
KEYS({"parts", "scrap"}),
KEYS({"bench", "bed", "farm", "rain", "clinic", "radio"}),
KEYS({"name", "cost", "max", "desc"}),
KEYS({"name", "cost", "max", "as", "desc"}),
KEYS({"cloth", "chem"}),
KEYS({"name", "cost", "desc"}),
KEYS({"bandage", "salve", "molotov", "ammo", "mind", "crate"}),
KEYS({"n", "foes", "say"}),
KEYS({"id", "name", "how", "tip", "dr"}),
KEYS({"id", "name", "how", "tip"}),
KEYS({"n", "foes", "hit", "say"}),
KEYS({"n", "foes", "line", "say"}),
KEYS({"n", "foes", "weak", "say"})
}
_M.D = OBJ({}, nil)
_M.D.VERSION = "3.0"
_M.D.RARITY = ARR({[0] = OBJ({name = "낡은", color = "#b9b4ae", mul = 1, aff = 0}, _K[1]), OBJ({name = "쓸만한", color = "#7fd08a", mul = 1.14, aff = 1}, _K[1]), OBJ({name = "희귀한", color = "#5fb4ff", mul = 1.3, aff = 2}, _K[1]), OBJ({name = "걸작", color = "#c98bff", mul = 1.5, aff = 3}, _K[1]), (OBJ({name = "전설의", color = "#ffb13d", mul = 1.8, aff = 4}, _K[1]))}, 5)
_M.D.MATS = OBJ({scrap = OBJ({name = "고철", color = "#a9b4bd", val = 1}, _K[2]), cloth = OBJ({name = "천", color = "#d9a7a0", val = 1}, _K[2]), parts = OBJ({name = "부품", color = "#7fd6e8", val = 2}, _K[2]), chem = OBJ({name = "화학물", color = "#b6e36a", val = 2}, _K[2]), food = OBJ({name = "식량", color = "#f0c36b", val = 2}, _K[2]), water = OBJ({name = "물", color = "#6fb6ff", val = 2}, _K[2]), meds = OBJ({name = "약품", color = "#ff8d8d", val = 3}, _K[2]), ammo = OBJ({name = "탄약", color = "#e8d27a", val = 2}, _K[2])}, _K[3])
_M.D.MELEE = OBJ({crowbar = OBJ({name = "쇠지렛대", dmg = 15, spd = 1, range = 52, poise = 10, wt = 1, cut = 0, kb = 0.95, look = "crowbar"}, _K[4]), bat = OBJ({name = "야구방망이", dmg = 14, spd = 0.92, range = 58, poise = 14, wt = 1.15, cut = 0, kb = 1.3, look = "bat"}, _K[4]), knife = OBJ({name = "식칼", dmg = 10.5, spd = 1.42, range = 42, poise = 5, crit = 0.08, wt = 0.6, cut = 1, kb = 0.45, look = "knife"}, _K[5]), axe = OBJ({name = "소방도끼", dmg = 20, spd = 0.72, range = 60, poise = 20, wt = 1.35, cut = 1, kb = 0.95, look = "axe"}, _K[4]), hammer = OBJ({name = "해머", dmg = 23, spd = 0.6, range = 56, poise = 30, wt = 1.6, cut = 0, kb = 1.55, look = "hammer"}, _K[4]), machete = OBJ({name = "정글도", dmg = 15, spd = 1.08, range = 56, poise = 9, wt = 0.95, cut = 1, kb = 0.65, look = "machete"}, _K[4])}, _K[6])
_M.D.GUN = OBJ({pistol = OBJ({name = "K5", cls = "권총", cal = "9mm", mode = "단발", tip = "반동이 작고 다루기 쉽다", dmg = 26, cd = 0.42, pellets = 1, spread = 0.02, noise = 420, look = "pistol", lv = 1, mz = 0.8, kick = 3}, _K[7]), glock = OBJ({name = "글록 17", cls = "권총", cal = "9mm", mode = "속사", tip = "누르는 만큼 빨리 나간다", dmg = 17, cd = 0.22, pellets = 1, spread = 0.04, noise = 380, ammoEvery = 2, look = "glock", lv = 1, mz = 0.7, kick = 2.4}, _K[8]), deagle = OBJ({name = "데저트 이글", cls = "권총", cal = ".50 AE", mode = "강한 단발", tip = "한 발이 무겁다. 맞은 적이 밀려난다", dmg = 62, cd = 0.74, pellets = 1, spread = 0.02, noise = 620, pierce = 1, kb = 3.2, poise = 30, look = "deagle", lv = 6, mz = 1.3, kick = 8}, _K[9]), mp5 = OBJ({name = "MP5", cls = "기관단총", cal = "9mm", mode = "연사", tip = "반동 없이 흩뿌린다. 가까울수록 좋다", dmg = 8.5, cd = 0.095, pellets = 1, spread = 0.05, heat = 0.05, noise = 300, ammoEvery = 4, auto = 1, reach = 420, look = "mp5", long = 1, lv = 2, mz = 0.6, kick = 1.2}, _K[10]), k1a = OBJ({name = "K1A", cls = "기관단총", cal = "5.56mm", mode = "연사", tip = "짧고 빠르다. 쏘면서 물러나기 좋다", dmg = 11, cd = 0.115, pellets = 1, spread = 0.06, heat = 0.07, noise = 420, ammoEvery = 3, auto = 1, look = "k1a", long = 1, lv = 4, mz = 0.85, kick = 1.8}, _K[11]), k2 = OBJ({name = "K2 소총", cls = "돌격소총", cal = "5.56mm", mode = "3점사", tip = "한 번에 세 발. 멀리서도 모인다", dmg = 18, cd = 0.56, pellets = 1, burst = 3, gap = 0.065, spread = 0.014, noise = 520, ammoEvery = 3, reach = 640, look = "k2", long = 1, lv = 5, mz = 1, kick = 2.6}, _K[12]), m4 = OBJ({name = "M4A1", cls = "돌격소총", cal = "5.56mm", mode = "연사", tip = "고르게 모여 맞는 연사", dmg = 12, cd = 0.125, pellets = 1, spread = 0.02, heat = 0.035, noise = 500, ammoEvery = 3, auto = 1, reach = 620, look = "m4", long = 1, lv = 8, mz = 0.9, kick = 1.7}, _K[10]), ak47 = OBJ({name = "AK-47", cls = "돌격소총", cal = "7.62mm", mode = "강한 연사", tip = "세지만 오래 쏘면 튄다. 끊어 쏘자", dmg = 19, cd = 0.16, pellets = 1, spread = 0.03, heat = 0.12, noise = 600, ammoEvery = 2, auto = 1, pierce = 1, kb = 1.6, look = "ak47", long = 1, lv = 9, mz = 1.15, kick = 3.4}, _K[13]), shotgun = OBJ({name = "레밍턴 870", cls = "산탄총", cal = "12게이지", mode = "펌프", tip = "가까이서 여섯 알을 한꺼번에", dmg = 15, cd = 0.95, pellets = 6, spread = 0.2, noise = 620, reach = 280, kb = 2.4, look = "shotgun", long = 1, lv = 1, mz = 1.35, kick = 9}, _K[14]), benelli = OBJ({name = "베넬리 M4", cls = "산탄총", cal = "12게이지", mode = "자동 산탄", tip = "펌프질 없이 연달아 쏜다", dmg = 10, cd = 0.54, pellets = 6, spread = 0.24, noise = 600, reach = 250, kb = 1.8, look = "benelli", long = 1, lv = 10, mz = 1.25, kick = 7}, _K[14]), k14 = OBJ({name = "K14", cls = "저격소총", cal = "7.62mm", mode = "저격", tip = "화면 끝까지 줄지은 적을 꿰뚫는다", dmg = 140, cd = 1.5, pellets = 1, spread = 0, pierce = 6, cost = 2, noise = 760, reach = 900, kb = 3, poise = 40, look = "k14", long = 1, lv = 11, mz = 1.5, kick = 11}, _K[15]), k3 = OBJ({name = "K3", cls = "경기관총", cal = "5.56mm", mode = "제압 사격", tip = "오래 쏠수록 빨라진다", dmg = 9.5, cd = 0.125, pellets = 1, spread = 0.055, heat = 0.02, spin = 0.45, noise = 640, ammoEvery = 4, auto = 1, reach = 600, look = "k3", long = 1, lv = 12, mz = 1.05, kick = 2}, _K[16]), m79 = OBJ({name = "M79", cls = "유탄발사기", cal = "40mm", mode = "폭발", tip = "포물선으로 날아가 터진다", dmg = 88, cd = 1.7, pellets = 1, spread = 0, boom = 92, cost = 3, noise = 800, reach = 460, look = "m79", long = 1, lv = 13, mz = 1, kick = 8}, _K[17]), crossbow = OBJ({name = "석궁", cls = "석궁", cal = "볼트", mode = "조용한 관통", tip = "소리가 거의 없다. 두 명을 꿰뚫는다", dmg = 52, cd = 1.05, pellets = 1, spread = 0, pierce = 2, noise = 60, look = "crossbow", long = 1, lv = 1, mz = 0, kick = 3}, _K[18]), nailgun = OBJ({name = "네일건", cls = "공구", cal = "못", mode = "연사", tip = "조용하고 못이 싸다", dmg = 11, cd = 0.14, pellets = 1, spread = 0.06, noise = 160, ammoEvery = 3, auto = 1, look = "nailgun", lv = 1, mz = 0.5, kick = 1.4}, _K[19])}, _K[20])
_M.D.gunHit = function(q)
return (((q.dmg * q.pellets) * OR(q.burst, 1)) * (T(q.boom) and 1.3 or 1))
end
_M.D.ARMOR = OBJ({jacket = OBJ({name = "작업 재킷", hp = 16, armor = 0.03}, _K[21]), vest = OBJ({name = "방검 조끼", hp = 8, armor = 0.08}, _K[21]), padding = OBJ({name = "오토바이 보호대", hp = 24, armor = 0.02}, _K[21]), raincoat = OBJ({name = "방호 우의", hp = 12, armor = 0.05}, _K[21])}, _K[22])
_M.D.CHARM = OBJ({watch = OBJ({name = "멈춘 손목시계", st = OBJ({cdr = 0.06}, _K[23])}, _K[24]), photo = OBJ({name = "가족사진", st = OBJ({hpPct = 0.06}, _K[25])}, _K[24]), lighter = OBJ({name = "지포 라이터", st = OBJ({burn = 0.1}, _K[26])}, _K[24]), coin = OBJ({name = "행운의 동전", st = OBJ({luck = 0.12}, _K[27])}, _K[24]), whistle = OBJ({name = "호루라기", st = OBJ({crit = 0.05}, _K[28])}, _K[24])}, _K[29])
_M.D.HEAD = OBJ({hardhat = OBJ({name = "안전모", st = OBJ({hp = 9, armor = 0.01}, _K[30])}, _K[24]), gasmask = OBJ({name = "방독면", st = OBJ({armor = 0.025}, _K[31])}, _K[24]), goggles = OBJ({name = "야간 고글", st = OBJ({luck = 0.07}, _K[27])}, _K[24]), beanie = OBJ({name = "털모자", st = OBJ({hp = 6, streg = 0.08}, _K[32])}, _K[24])}, _K[33])
_M.D.HANDS = OBJ({work = OBJ({name = "작업 장갑", st = OBJ({atk = 0.04}, _K[34])}, _K[24]), leather = OBJ({name = "가죽 장갑", st = OBJ({aspd = 0.035}, _K[35])}, _K[24]), tactical = OBJ({name = "전술 장갑", st = OBJ({crit = 0.03}, _K[28])}, _K[24]), rubber = OBJ({name = "고무장갑", st = OBJ({shock = 0.05}, _K[36])}, _K[24])}, _K[37])
_M.D.LEGS = OBJ({cargo = OBJ({name = "카고 바지", st = OBJ({bag = 2}, _K[38])}, _K[24]), knee = OBJ({name = "무릎 보호대", st = OBJ({armor = 0.02, hp = 4}, _K[39])}, _K[24]), denim = OBJ({name = "청바지", st = OBJ({hp = 11}, _K[40])}, _K[24])}, _K[41])
_M.D.FEET = OBJ({boots = OBJ({name = "안전화", st = OBJ({hp = 7, armor = 0.01}, _K[30])}, _K[24]), sneakers = OBJ({name = "운동화", st = OBJ({spd = 0.035}, _K[42])}, _K[24]), hiking = OBJ({name = "등산화", st = OBJ({stam = 9}, _K[43])}, _K[24]), soft = OBJ({name = "고무창 신발", st = OBJ({hush = 0.1}, _K[44])}, _K[24])}, _K[45])
_M.D.SLOT = OBJ({head = OBJ({name = "머리", w = 9}, _K[46]), armor = OBJ({name = "몸", w = 17}, _K[46]), hands = OBJ({name = "손", w = 9}, _K[46]), legs = OBJ({name = "다리", w = 9}, _K[46]), feet = OBJ({name = "발", w = 9}, _K[46]), charm = OBJ({name = "장신구", w = 12}, _K[46]), melee = OBJ({name = "근접", w = 24}, _K[46]), gun = OBJ({name = "총", w = 15}, _K[46])}, _K[47])
_M.D.PERK = OBJ({hardhat = "방에 들어와 처음 맞는 한 대는 피해가 절반", gasmask = "독과 가스에 다치지 않고, 붕대 회복 +20%", goggles = "완벽 회피 뒤 4초 동안 치명타 확률 +18%", beanie = "체력이 40% 아래면 받는 피해 -16%", work = "마무리 타격 피해 +12%", leather = "회피한 뒤 3초 동안 공격 속도 +15%", tactical = "빈틈이나 비틀거리는 적에게 피해 +12%", rubber = "맞으면 때린 적이 감전되어 멈칫한다", cargo = "바로 쓰기의 회복이 두 배, 한 번 더 쓸 수 있다", knee = "맞은 뒤 무적 시간 +0.25초", denim = "붕대를 절반 시간에 감고, 감는 동안 받는 피해 -40%", boots = "회피로 스치는 적을 밀쳐 비틀거리게 한다", sneakers = "회피에 드는 기력 -30%, 회피 직후 첫 타 피해 +20%", hiking = "회피한 뒤 2.5초 동안 받는 피해 -15%", soft = "적이 알아채기 전 첫 타 피해 +60%, 소리로 덜 깨운다"}, _K[48])
_M.D.STAT = OBJ({hp = "체력", armor = "피해 감소", luck = "행운", streg = "기력 회복", atk = "공격력", aspd = "공격 속도", crit = "치명타", shock = "감전", bag = "가방", spd = "이동", stam = "기력", hush = "소음 감소", cdr = "재사용 감소", hpPct = "최대 체력", burn = "발화"}, _K[49])
_M.D.AFFIX = ARR({[0] = OBJ({id = "atk", name = "공격력", lo = 0.05, hi = 0.13, pct = 1}, _K[50]), OBJ({id = "aspd", name = "공격 속도", lo = 0.04, hi = 0.09, pct = 1}, _K[50]), OBJ({id = "crit", name = "치명타", lo = 0.03, hi = 0.07, pct = 1}, _K[50]), OBJ({id = "cdmg", name = "치명 피해", lo = 0.1, hi = 0.28, pct = 1}, _K[50]), OBJ({id = "hp", name = "체력", lo = 6, hi = 18, pct = 0}, _K[50]), OBJ({id = "armor", name = "피해 감소", lo = 0.02, hi = 0.05, pct = 1}, _K[50]), OBJ({id = "spd", name = "이동 속도", lo = 0.02, hi = 0.06, pct = 1}, _K[50]), OBJ({id = "luck", name = "행운", lo = 0.05, hi = 0.13, pct = 1}, _K[50]), OBJ({id = "burn", name = "발화 확률", lo = 0.05, hi = 0.12, pct = 1}, _K[50]), OBJ({id = "shock", name = "감전 확률", lo = 0.05, hi = 0.11, pct = 1}, _K[50]), OBJ({id = "cdr", name = "재사용 감소", lo = 0.03, hi = 0.08, pct = 1}, _K[50]), (OBJ({id = "leech", name = "처치 회복", lo = 1, hi = 3, pct = 0}, _K[50]))}, 12)
_M.D.CARDS = OBJ({heavy = OBJ({name = "묵직한 손", desc = "근접·총기 피해 +12%", max = 5, st = OBJ({atk = 0.12}, _K[34]), icon = "fist"}, _K[51]), quick = OBJ({name = "빠른 손놀림", desc = "공격 속도 +8%", max = 5, st = OBJ({aspd = 0.08}, _K[35]), icon = "swift"}, _K[51]), vital = OBJ({name = "급소 찌르기", desc = "치명타 확률 +6%", max = 5, st = OBJ({crit = 0.06}, _K[28]), icon = "eye"}, _K[51]), cruel = OBJ({name = "무자비", desc = "치명타 피해 +25%", max = 4, st = OBJ({cdmg = 0.25}, _K[52]), icon = "skull"}, _K[51]), tough = OBJ({name = "맷집", desc = "최대 체력 +18", max = 5, st = OBJ({hp = 18}, _K[40]), icon = "heart"}, _K[51]), thick = OBJ({name = "겹쳐 입기", desc = "6초 동안 안 맞으면 보호막이 생긴다. 최대 체력의 {w}%. 받는 피해 -2%", max = 4, st = OBJ({armor = 0.02, ward = 1}, _K[53]), icon = "shield"}, _K[51]), light = OBJ({name = "잽싼 발", desc = "회피하면서 공격하면 달려가며 벤다. 피해 {c}%. 이동 속도 +2%", max = 4, st = OBJ({spd = 0.02, cut = 1}, _K[54]), icon = "boot"}, _K[51]), breath = OBJ({name = "깊은 호흡", desc = "기력 회복 +25%, 최대 기력 +10", max = 3, st = OBJ({streg = 0.25, stam = 10}, _K[55]), icon = "lung"}, _K[51]), rummage = OBJ({name = "뒤지기 고수", desc = "수색 속도 +30%, 수색 경험치 +20%", max = 3, st = OBJ({search = 0.3, sxp = 0.2}, _K[56]), icon = "box"}, _K[51]), lucky = OBJ({name = "매의 눈", desc = "행운 +12% (좋은 물건이 더 잘 나온다)", max = 4, st = OBJ({luck = 0.12}, _K[27]), icon = "clover"}, _K[51]), pack = OBJ({name = "큰 배낭", desc = "가방 칸 +5, 최대 체력 +10", max = 3, st = OBJ({bag = 5, hp = 10}, _K[57]), icon = "bag"}, _K[51]), feast = OBJ({name = "악착같이", desc = "처치할 때마다 체력 +3", max = 4, st = OBJ({leech = 3}, _K[58]), icon = "drop"}, _K[51]), hush = OBJ({name = "발소리 죽이기", desc = "소음 -25%, 기습 피해 +35%", max = 3, st = OBJ({hush = 0.25, sneak = 0.35}, _K[59]), icon = "moon"}, _K[51]), counter = OBJ({name = "되받아치기", desc = "회피 직후 첫 타격 피해 +45%", max = 4, st = OBJ({counter = 0.45}, _K[60]), icon = "swap"}, _K[51]), flame = OBJ({name = "기름 묻은 날", desc = "타격 시 15% 확률로 불을 붙인다", max = 4, st = OBJ({burn = 0.15}, _K[26]), icon = "fire"}, _K[51]), volt = OBJ({name = "전기 충격", desc = "타격 시 13% 확률로 번개가 옮겨 간다. 옮겨 갈 적이 없으면 그 적을 다시 때린다", max = 4, st = OBJ({shock = 0.13}, _K[36]), icon = "bolt"}, _K[51]), boom = OBJ({name = "터지는 시체", desc = "쓰러뜨리면 {b}% 확률로 시체가 터진다. 우두머리와 정예는 마무리 타격이 터질 수 있다", max = 4, st = OBJ({boom = 0.25}, _K[61]), icon = "bomb"}, _K[51]), saver = OBJ({name = "아껴 쏘기", desc = "세 번 때리면 다음 한 발은 공짜, 피해 +{s}%", max = 3, st = OBJ({charge = 1}, _K[62]), icon = "gun"}, _K[51]), focus = OBJ({name = "침착함", desc = "스킬로 처치하거나 빈틈을 맞히면 모든 스킬 {f}초 단축. 재사용 -8%, 스킬 피해 +15%", max = 4, st = OBJ({cdr = 0.08, focus = 1, skl = 0.15}, _K[63]), icon = "clock"}, _K[51]), wide = OBJ({name = "크게 휘두르기", desc = "세 번째 타격이 등 뒤까지 벤다. 마무리 타격 피해 +20%", max = 4, st = OBJ({back = 1, fin = 0.2}, _K[64]), icon = "arc"}, _K[51])}, _K[65])
_M.D.GRADE = ARR({[0] = OBJ({name = "일반", color = "#c9c2d2", b = 0, w = 58}, _K[66]), OBJ({name = "희귀", color = "#5fb4ff", b = 0.5, w = 27}, _K[66]), OBJ({name = "영웅", color = "#c98bff", b = 1, w = 11}, _K[66]), (OBJ({name = "전설", color = "#ffb13d", b = 2, w = 4}, _K[66]))}, 4)
_M.D.CARDK = OBJ({heavy = ARR({[0] = "공격"}, 1), quick = ARR({[0] = "공격"}, 1), vital = ARR({[0] = "공격"}, 1), cruel = ARR({[0] = "공격"}, 1), tough = ARR({[0] = "생존"}, 1), thick = ARR({[0] = "방어", ("6초 동안 안 맞으면 보호막이 생긴다")}, 2), light = ARR({[0] = "기동", ("회피하면서 공격하면 달려가며 벤다")}, 2), breath = ARR({[0] = "기동"}, 1), rummage = ARR({[0] = "탐색"}, 1), lucky = ARR({[0] = "탐색", ("좋은 물건이 더 잘 나온다")}, 2), pack = ARR({[0] = "탐색"}, 1), feast = ARR({[0] = "생존", ("쓰러뜨릴 때마다 회복한다")}, 2), hush = ARR({[0] = "기동", ("발소리가 작아지고 기습이 세진다")}, 2), counter = ARR({[0] = "공격", ("회피 직후 첫 타격이 세진다")}, 2), flame = ARR({[0] = "원소", ("때리면 불이 붙는다")}, 2), volt = ARR({[0] = "원소", ("때리면 번개가 옮겨 간다")}, 2), boom = ARR({[0] = "원소", ("쓰러진 적이 터진다")}, 2), saver = ARR({[0] = "사격", ("세 번 때리면 다음 한 발은 공짜로 세게 나간다")}, 2), focus = ARR({[0] = "기술", ("스킬로 처치하거나 빈틈을 맞히면 스킬이 빨리 돌아온다")}, 2), wide = ARR({[0] = "공격", ("세 번째 타격이 등 뒤까지 벤다")}, 2)}, _K[65])
_M.D.CARD_VAL = OBJ({ward = function(n)
return (2 + n)
end, cut = function(n)
return (70 + (40 * n))
end, charge = function(n)
return (60 + (70 * n))
end, focus = function(n)
return (1 + n)
end, boom = function(n)
return (25 * n)
end}, _K[67])
_M.D.cardDesc = function(c, n)
return replace(replace(replace(replace(replace(_M.D.CARDS[c].desc, "{w}", _M.D.CARD_VAL.ward(n)), "{c}", _M.D.CARD_VAL.cut(n)), "{s}", _M.D.CARD_VAL.charge(n)), "{f}", _M.D.CARD_VAL.focus(n)), "{b}", _M.D.CARD_VAL.boom(n))
end
_M.D.EVOS = OBJ({inferno = OBJ({name = "업화", from = ARR({[0] = "flame", ("boom")}, 2), need = 2, desc = "불타는 적을 처치하면 반드시 폭발하고 불이 번진다", icon = "fire"}, _K[68]), storm = OBJ({name = "뇌우", from = ARR({[0] = "volt", ("quick")}, 2), need = 2, desc = "번개가 4명까지 튀고 매 10번째 타격은 벼락", icon = "bolt"}, _K[68]), reaper = OBJ({name = "사신", from = ARR({[0] = "vital", ("cruel")}, 2), need = 2, desc = "체력 25% 이하의 적은 치명타로 즉사(보스 제외)", icon = "skull"}, _K[68]), ghost = OBJ({name = "그림자 걸음", from = ARR({[0] = "counter", ("light")}, 2), need = 2, desc = "회피가 적을 베고 지나가며 기력 소모 절반", icon = "moon"}, _K[68]), fortress = OBJ({name = "강철 피부", from = ARR({[0] = "tough", ("thick")}, 2), need = 2, desc = "20초마다 피해 1회를 완전히 막는다", icon = "shield"}, _K[68]), jackpot = OBJ({name = "대박 체질", from = ARR({[0] = "lucky", ("rummage")}, 2), need = 2, desc = "수색할 때 20% 확률로 물건이 두 배", icon = "clover"}, _K[68]), quake = OBJ({name = "땅울림", from = ARR({[0] = "wide", ("heavy")}, 2), need = 3, desc = "마무리 타격이 충격파를 내보낸다", icon = "arc"}, _K[68]), vampire = OBJ({name = "생존 본능", from = ARR({[0] = "feast", ("tough")}, 2), need = 2, desc = "체력 40% 이하일 때 피해 +30%, 처치 회복 두 배", icon = "drop"}, _K[68])}, _K[69])
_M.D.SKILLS = OBJ({rush = OBJ({name = "총알 배송", desc = "앞으로 돌진하며 지나친 적을 벤다", cd = 6, kind = "dash", dist = 210, mul = 1.7}, _K[70]), patch = OBJ({name = "응급 처치", desc = "충격기로 주변 적을 때려 밀어내고 체력 7%를 회복한다. 맞은 적마다 3%씩 더(셋까지)", cd = 7, kind = "heal", pct = 0.07, per = 0.03, push = 270, mul = 1.75}, _K[71]), smash = OBJ({name = "철거 망치", desc = "땅을 내리쳐 주변을 모두 때린다", cd = 7, kind = "slam", r = 130, mul = 2.1}, _K[72]), vanish = OBJ({name = "잠적", desc = "3초간 적이 나를 놓친다. 첫 타격은 치명타", cd = 13, kind = "stealth", dur = 3}, _K[73]), snare = OBJ({name = "올가미 덫", desc = "덫 3개를 뿌려 적을 묶고 때린다", cd = 9, kind = "trap", n = 3, mul = 1.5}, _K[74]), stim = OBJ({name = "각성 주사", desc = "6초간 공격 속도·이동 속도 증가, 초당 체력 회복", cd = 15, kind = "buff", dur = 6, st = OBJ({aspd = 0.35, spd = 0.2, atk = 0.15}, _K[75]), regen = 2}, _K[76]), flask = OBJ({name = "독성 플라스크", desc = "독 웅덩이를 만드는 병을 던진다", cd = 7, kind = "cloud", r = 85, dur = 5, mul = 0.55, color = "#a4e05a"}, _K[77]), bash = OBJ({name = "방패 돌격", desc = "방패로 밀고 나가며 피해를 막는다", cd = 8, kind = "dash", dist = 170, mul = 1.5, stun = 1.4, guard = 1.5}, _K[78]), charge = OBJ({name = "발파 장약", desc = "잠시 뒤 터지는 폭탄을 붙인다", cd = 7, kind = "bomb", r = 120, mul = 2.8, delay = 0.9}, _K[79]), phantom = OBJ({name = "유령 난무", desc = "화면 안의 적을 차례로 벤다", cd = 26, kind = "blink", n = 7, mul = 3}, _K[74]), overdrive = OBJ({name = "초과 근무", desc = "8초간 폭주. 달리는 동안 가까운 적에게 번개가 친다", cd = 28, kind = "buff", dur = 8, style = "clock", trail = 70, trailR = 160, trailMul = 0.75, st = OBJ({spd = 0.45, aspd = 0.4, shock = 0.5}, _K[80])}, _K[81]), sentry = OBJ({name = "고물 포탑", desc = "12초간 자동으로 쏘는 포탑을 세운다", cd = 20, kind = "turret", dur = 12, mul = 0.95}, _K[82]), bribe = OBJ({name = "물량 공세", desc = "하늘에서 택배 상자가 쏟아져 터진다. 절반은 가까운 적에게", cd = 24, kind = "barrage", n = 9, mul = 2.15, aim = 5, style = "parcel", safe = 0.4}, _K[83]), surgery = OBJ({name = "정밀 절개", desc = "전방을 7번 베고 입힌 피해의 일부를 회복", cd = 18, kind = "flurry", n = 7, mul = 1.15, leech = 0.11}, _K[84]), halo = OBJ({name = "구원의 빛", desc = "체력 24% 회복, 큰 충격파, 3초간 무적에 가까운 보호", cd = 30, kind = "heal", pct = 0.24, push = 460, mul = 5, guard = 3, style = "halo"}, _K[85]), plague = OBJ({name = "역병", desc = "넓은 독안개. 안에서 죽은 적은 다시 독을 퍼뜨린다", cd = 22, kind = "cloud", r = 190, dur = 8, mul = 0.95, boss = 1.25, spread = true, color = "#8fdc4a"}, _K[86]), tame = OBJ({name = "면역 반응", desc = "가까운 감염자 둘을 15초간 아군으로 만든다. 강한 감염자는 6초", cd = 24, kind = "charm", n = 2, dur = 15, durElite = 6}, _K[87]), bulwark = OBJ({name = "철옹성", desc = "5초간 피해 80% 감소, 끝나면 모은 충격을 터뜨린다", cd = 24, kind = "bulwark", dur = 5, mul = 3.5, r = 200, style = "steel"}, _K[88]), warden = OBJ({name = "일망타진", desc = "사슬로 주변 적을 끌어모아 내리친다. 우두머리는 느려진다", cd = 20, kind = "pull", r = 300, mul = 3.6, style = "chain", safe = 0.4}, _K[89]), demolish = OBJ({name = "구역 철거", desc = "땅에서 콘크리트가 줄지어 솟는다. 강한 적에게는 뒤쪽이 모인다", cd = 24, kind = "line", n = 6, mul = 3.4, style = "rubble", safe = 0.4}, _K[90]), napalm = OBJ({name = "불바다", desc = "바닥을 불길로 뒤덮는다", cd = 22, kind = "cloud", r = 200, dur = 7, mul = 1.6, boss = 1.25, fire = true, color = "#ff8a3a"}, _K[91])}, _K[92])
_M.D.JOBS = OBJ({runner = OBJ({name = "그림자 배달부", tier = 1, color = "#3fe0d0", move = "slip", desc = "소음과 거리를 지배한다. 회피와 기습 특화", skill = "vanish", st = OBJ({spd = 0.08, sneak = 0.4, crit = 0.06, hpPct = 0.06}, _K[93]), next = ARR({[0] = "phantomist", ("racer")}, 2)}, _K[94]), scav = OBJ({name = "수집가", tier = 1, color = "#c98a4b", move = "packswing", desc = "덫과 배낭. 누구보다 많이 들고 나온다", skill = "snare", st = OBJ({luck = 0.15, bag = 8, search = 0.3, hpPct = 0.06}, _K[95]), next = ARR({[0] = "tinker", ("dealer")}, 2)}, _K[94]), medic = OBJ({name = "전투 의무병", tier = 1, color = "#ff5a5a", move = "jab", desc = "스스로를 강화하며 끝까지 버틴다", skill = "stim", st = OBJ({leech = 1, aspd = 0.05}, _K[96]), next = ARR({[0] = "surgeon", ("savior")}, 2)}, _K[94]), toxic = OBJ({name = "독성 연구원", tier = 1, color = "#a4e05a", move = "coat", desc = "독으로 넓은 자리를 잠식한다", skill = "flask", st = OBJ({cdr = 0.1, atk = 0.06}, _K[97]), next = ARR({[0] = "plaguedoc", ("immune")}, 2)}, _K[94]), guard = OBJ({name = "방패꾼", tier = 1, color = "#9fc4e0", move = "parry", desc = "막고 밀어붙인다. 단단한 최전선", skill = "bash", st = OBJ({armor = 0.08, hpPct = 0.12}, _K[98]), next = ARR({[0] = "castle", ("jailer")}, 2)}, _K[94]), blaster = OBJ({name = "폭파 전문가", tier = 1, color = "#ff9a3c", move = "nail", desc = "한 방의 폭발에 모든 것을 건다", skill = "charge", st = OBJ({atk = 0.1, boom = 0.12}, _K[99]), next = ARR({[0] = "razer", ("pyro")}, 2)}, _K[94]), phantomist = OBJ({name = "유령", tier = 2, color = "#b58cff", twist = OBJ({id = "after", delay = 0.25, m = 0.22}, _K[100]), tip = "마지막 공격을 그림자가 한 번 더 벤다", desc = "보이지 않는 사이에 끝낸다", skill = "phantom", st = OBJ({crit = 0.1, cdmg = 0.4, hpPct = 0.2, armor = 0.06}, _K[101])}, _K[102]), racer = OBJ({name = "질주자", tier = 2, color = "#ffe14d", twist = OBJ({id = "accel", v = 0.02, max = 5, dur = 1.8, lunge = 200}, _K[103]), tip = "맞힐수록 손이 빨라진다", desc = "멈추지 않는 번개", skill = "overdrive", st = OBJ({spd = 0.08, aspd = 0.12, shock = 0.12, leech = 2, hpPct = 0.24, armor = 0.07}, _K[104])}, _K[102]), tinker = OBJ({name = "고물 기술자", tier = 2, color = "#d9a441", twist = OBJ({id = "cog", m = 0.3, n = 2, r = 260}, _K[105]), tip = "마지막 공격에서 톱니가 튀어 나간다", desc = "포탑이 대신 싸운다", skill = "sentry", st = OBJ({cdr = 0.12, gun = 0.25, hpPct = 0.26, armor = 0.08}, _K[106])}, _K[102]), dealer = OBJ({name = "암거래상", tier = 2, color = "#ffcf5a", twist = OBJ({id = "haggle", v = ARR({[0] = 0.9, 1, 1.1, 1.45, (2)}, 5)}, _K[107]), tip = "마지막 공격의 피해를 흥정한다. 대박이면 두 배", desc = "운과 물량으로 밀어붙인다", skill = "bribe", st = OBJ({luck = 0.25, boom = 0.15, hpPct = 0.37, armor = 0.1}, _K[108])}, _K[102]), surgeon = OBJ({name = "야전 외과의", tier = 2, color = "#ff4a6a", twist = OBJ({id = "suture", low = 0.4}, _K[109]), tip = "약해진 적에게 마지막 공격은 반드시 치명타", desc = "베면서 살아난다", skill = "surgery", st = OBJ({aspd = 0.05, crit = 0.04, hpPct = 0.18, armor = 0.04, leech = 2}, _K[110])}, _K[102]), savior = OBJ({name = "구원자", tier = 2, color = "#ffe08a", twist = OBJ({id = "warmth", max = 0.05}, _K[111]), tip = "넘친 회복이 보호막이 된다", desc = "쓰러지지 않는 빛", skill = "halo", st = OBJ({atk = 0.27, armor = 0.03, hpPct = 0.13}, _K[112])}, _K[102]), plaguedoc = OBJ({name = "역병 의사", tier = 2, color = "#7fd02f", twist = OBJ({id = "spread", need = 3, r = 120, n = 2}, _K[113]), tip = "독이 밴 적이 죽으면 옆으로 옮는다", desc = "죽음이 죽음을 부른다", skill = "plague", st = OBJ({atk = 0.2, cdr = 0.08, hpPct = 0.18, armor = 0.07}, _K[114])}, _K[102]), immune = OBJ({name = "면역자", tier = 2, color = "#5fe0a0", twist = OBJ({id = "train", need = 3, cut = 0.25, boss = 0.1}, _K[115]), tip = "독이 밴 적은 나를 약하게 때린다", desc = "감염자를 부린다", skill = "tame", st = OBJ({hpPct = 0.14, atk = 0.09}, _K[116])}, _K[102]), castle = OBJ({name = "요새", tier = 2, color = "#c6d6e4", twist = OBJ({id = "ring", win = 0.22, r = 90, m = 0.8}, _K[117]), tip = "막는 시간이 길고, 막으면 충격이 되돌아간다", desc = "걸어 다니는 벽", skill = "bulwark", st = OBJ({armor = 0.02}, _K[31])}, _K[102]), jailer = OBJ({name = "교도관", tier = 2, color = "#8f9fd0", twist = OBJ({id = "drag", r = 150, slow = 0.6}, _K[118]), tip = "마지막 공격이 앞의 적을 끌어온다", desc = "모아서 한 번에", skill = "warden", st = OBJ({atk = 0.21, reach = 0.12, hpPct = 0.12, armor = 0.02}, _K[119])}, _K[102]), razer = OBJ({name = "해체왕", tier = 2, color = "#c4b8a8", twist = OBJ({id = "crack", dx = 70, m = 0.35}, _K[120]), tip = "폭발이 앞에서 한 번 더 터진다", desc = "구역째로 날려 버린다", skill = "demolish", st = OBJ({atk = 0.12, boom = 0.2, hpPct = 0.28, armor = 0.04}, _K[121])}, _K[102]), pyro = OBJ({name = "방화광", tier = 2, color = "#ff6a2a", twist = OBJ({id = "ember", r = 45, t = 1.5, m = 0.2}, _K[122]), tip = "폭발한 자리에 불이 남는다", desc = "모두 태운다", skill = "napalm", st = OBJ({burn = 0.25, atk = 0.1, hpPct = 0.24, armor = 0.07}, _K[123])}, _K[102])}, _K[124])
_M.D.TREE = OBJ({skill = OBJ({p = OBJ({name = "위력", max = 3, up = 0.12}, _K[125]), c = OBJ({name = "숙련", max = 2, up = 0.08}, _K[125]), s = OBJ({name = "범위", max = 2, up = 0.14}, _K[125]), fork = 4}, _K[126]), body = OBJ({fight = OBJ({name = "전투", icon = "fist", nodes = ARR({[0] = OBJ({id = "f1", name = "단련", max = 3, st = OBJ({atk = 0.03}, _K[34]), desc = "공격력 +3%"}, _K[127]), OBJ({id = "f2", name = "급소 공부", max = 2, st = OBJ({crit = 0.02}, _K[28]), desc = "치명타 +2%"}, _K[127]), (OBJ({id = "f3", name = "숨통 끊기", max = 1, desc = "체력 30% 아래인 적에게 피해 +20%"}, _K[128]))}, 3)}, _K[129]), live = OBJ({name = "생존", icon = "heart", nodes = ARR({[0] = OBJ({id = "s1", name = "체력 단련", max = 3, st = OBJ({hp = 8}, _K[40]), desc = "체력 +8"}, _K[127]), OBJ({id = "s2", name = "굳은살", max = 2, st = OBJ({armor = 0.015}, _K[31]), desc = "피해 감소 +1.5%"}, _K[127]), (OBJ({id = "s3", name = "두 번째 숨", max = 1, desc = "판마다 한 번, 쓰러질 때 체력 25%로 일어난다"}, _K[128]))}, 3)}, _K[129]), loot = OBJ({name = "수색", icon = "bag", nodes = ARR({[0] = OBJ({id = "l1", name = "짐 꾸리기", max = 3, st = OBJ({bag = 2}, _K[38]), desc = "가방 +2칸"}, _K[127]), OBJ({id = "l2", name = "빠른 손", max = 2, st = OBJ({search = 0.12}, _K[130]), desc = "수색 속도 +12%"}, _K[127]), (OBJ({id = "l3", name = "길눈", max = 1, desc = "지도에 모든 방과 비밀 방이 처음부터 보인다"}, _K[128]))}, 3)}, _K[129])}, _K[131]), forks = OBJ({echo = "조금 뒤 가장 가까운 적 발밑이 한 번 더 터진다. 피해 {v}%", guard = "쓴 뒤 {t}초 동안 피해를 {c}% 막고, 때린 적에게 {v}%로 되돌린다", haste = "쓴 뒤 {t}초 동안 이동 +20%, 공격 속도 +{v}%", drain = "쓴 뒤 {t}초 동안 때릴 때마다 회복하고, 넘친 만큼 보호막이 된다", chain = "쓴 뒤 때리는 {n}번에 번개가 함께 친다. 피해 {v}%", refund = "쓴 뒤 {t}초 동안 처치하거나 우두머리를 때리면 재사용이 {v}%씩 줄어든다(두 번까지)", burn = "쓴 뒤 {t}초 동안 때리면 불이 붙고, 불길이 피해 {v}%를 더한다"}, _K[132]), tune = OBJ({rush = OBJ({refund = OBJ({v = 35}, _K[133])}, _K[134]), snare = OBJ({echo = OBJ({v = 260}, _K[133]), refund = OBJ({v = 35}, _K[133])}, _K[135]), halo = OBJ({burn = OBJ({v = 45, t = 10}, _K[136]), haste = OBJ({v = 50, t = 10}, _K[136])}, _K[137]), warden = OBJ({echo = OBJ({v = 640}, _K[133]), refund = OBJ({v = 35}, _K[133])}, _K[135]), demolish = OBJ({burn = OBJ({v = 38}, _K[133]), guard = OBJ({t = 6}, _K[138])}, _K[139]), napalm = OBJ({haste = OBJ({v = 50}, _K[133]), echo = OBJ({v = 620}, _K[133])}, _K[140]), bribe = OBJ({burn = OBJ({v = 55}, _K[133]), drain = OBJ({m = 0.34, t = 9}, _K[141])}, _K[142]), surgery = OBJ({chain = OBJ({v = 110}, _K[133]), haste = OBJ({v = 45}, _K[133])}, _K[143]), sentry = OBJ({chain = OBJ({v = 130}, _K[133])}, _K[144]), tame = OBJ({haste = OBJ({v = 50}, _K[133])}, _K[145]), overdrive = OBJ({chain = OBJ({v = 110}, _K[133])}, _K[144]), smash = OBJ({echo = OBJ({v = 180}, _K[133])}, _K[146])}, _K[147]), pick = OBJ({rush = ARR({[0] = ARR({[0] = "refund", ("당일 배송")}, 2), (ARR({[0] = "chain", ("착불")}, 2))}, 2), patch = ARR({[0] = ARR({[0] = "haste", ("다시 현장으로")}, 2), (ARR({[0] = "guard", ("감싸 안기")}, 2))}, 2), smash = ARR({[0] = ARR({[0] = "echo", ("여진")}, 2), (ARR({[0] = "drain", ("흔들림 없이")}, 2))}, 2), vanish = ARR({[0] = ARR({[0] = "haste", ("빈 골목")}, 2), (ARR({[0] = "burn", ("불씨 남기기")}, 2))}, 2), snare = ARR({[0] = ARR({[0] = "echo", ("이중 덫")}, 2), (ARR({[0] = "refund", ("덫 회수")}, 2))}, 2), stim = ARR({[0] = ARR({[0] = "chain", ("과각성")}, 2), (ARR({[0] = "drain", ("안정제")}, 2))}, 2), flask = ARR({[0] = ARR({[0] = "echo", ("깨진 유리")}, 2), (ARR({[0] = "refund", ("연속 투약")}, 2))}, 2), bash = ARR({[0] = ARR({[0] = "guard", ("버티기")}, 2), (ARR({[0] = "echo", ("벽 허물기")}, 2))}, 2), charge = ARR({[0] = ARR({[0] = "burn", ("백린")}, 2), (ARR({[0] = "echo", ("이중 장약")}, 2))}, 2), phantom = ARR({[0] = ARR({[0] = "drain", ("산 자의 숨")}, 2), (ARR({[0] = "refund", ("다음 사람")}, 2))}, 2), overdrive = ARR({[0] = ARR({[0] = "chain", ("정전기")}, 2), (ARR({[0] = "guard", ("잔상")}, 2))}, 2), sentry = ARR({[0] = ARR({[0] = "guard", ("엄폐물")}, 2), (ARR({[0] = "chain", ("방전 코일")}, 2))}, 2), bribe = ARR({[0] = ARR({[0] = "burn", ("유류 할증")}, 2), (ARR({[0] = "drain", ("뒷돈")}, 2))}, 2), surgery = ARR({[0] = ARR({[0] = "haste", ("수술 리듬")}, 2), (ARR({[0] = "chain", ("제세동")}, 2))}, 2), halo = ARR({[0] = ARR({[0] = "haste", ("빛을 따라")}, 2), (ARR({[0] = "burn", ("타는 빛")}, 2))}, 2), plague = ARR({[0] = ARR({[0] = "drain", ("항체")}, 2), (ARR({[0] = "refund", ("전염")}, 2))}, 2), tame = ARR({[0] = ARR({[0] = "guard", ("인간 방패")}, 2), (ARR({[0] = "haste", ("무리의 피")}, 2))}, 2), bulwark = ARR({[0] = ARR({[0] = "drain", ("재정비")}, 2), (ARR({[0] = "burn", ("달군 철판")}, 2))}, 2), warden = ARR({[0] = ARR({[0] = "echo", ("추가 형량")}, 2), (ARR({[0] = "refund", ("다음 수감자")}, 2))}, 2), demolish = ARR({[0] = ARR({[0] = "guard", ("방폭벽")}, 2), (ARR({[0] = "burn", ("잔불")}, 2))}, 2), napalm = ARR({[0] = ARR({[0] = "haste", ("열기")}, 2), (ARR({[0] = "echo", ("유폭")}, 2))}, 2)}, _K[92])}, _K[148])
_M.D.JOB_LV = ARR({[0] = 5, (12)}, 2)
_M.D.MOVES = OBJ({base = OBJ({name = "세 번 치기", tip = "세 번째가 세다", steps = ARR({[0] = OBJ({t = 0.34, m = 1, pose = 1}, _K[149]), OBJ({t = 0.34, m = 1.08, pose = 2}, _K[149]), (OBJ({t = 0.46, m = 1.55, pose = 3, fin = 1}, _K[150]))}, 3)}, _K[151]), slip = OBJ({name = "스쳐 베기", tip = "세 번째 공격이 적을 지나쳐 등 뒤로 간다", turn = 0.15, steps = ARR({[0] = OBJ({t = 0.28, m = 0.8, pose = 1}, _K[149]), OBJ({t = 0.28, m = 0.85, pose = 2}, _K[149]), (OBJ({t = 0.42, m = 1.5, pose = 3, fin = 1, pass = 110, behind = 40, dash = 60, kx = 0, ky = 0}, _K[152]))}, 3)}, _K[153]), packswing = OBJ({name = "배낭 후리기", tip = "세 번째는 배낭으로 멀리 날린다", matP = 0.6, steps = ARR({[0] = OBJ({t = 0.32, m = 0.95, pose = 1}, _K[149]), OBJ({t = 0.32, m = 1, pose = 2}, _K[149]), (OBJ({t = 0.5, m = 1.65, pose = 6, fin = 1, rng = 1.35, kx = 380, bag = 1}, _K[154]))}, 3)}, _K[155]), jab = OBJ({name = "잰걸음 찌르기", tip = "네 번 찌르고 조금 회복한다", proc = 0.72, heal = 0.008, steps = ARR({[0] = OBJ({t = 0.24, m = 0.66, pose = 4, lunge = 90}, _K[156]), OBJ({t = 0.24, m = 0.66, pose = 4, lunge = 90}, _K[156]), OBJ({t = 0.24, m = 0.7, pose = 4, lunge = 90}, _K[156]), (OBJ({t = 0.4, m = 1.5, pose = 5, fin = 1}, _K[150]))}, 4)}, _K[157]), coat = OBJ({name = "바른 날", tip = "때릴수록 독이 쌓인다", tox = OBJ({max = 5, dur = 3, m = 0.05}, _K[158]), steps = ARR({[0] = OBJ({t = 0.3, m = 0.85, pose = 1}, _K[149]), OBJ({t = 0.3, m = 0.9, pose = 2}, _K[149]), (OBJ({t = 0.44, m = 1.35, pose = 3, fin = 1}, _K[150]))}, 3)}, _K[159]), parry = OBJ({name = "막고 치기", tip = "때리는 순간 맞으면 막아 낸다", block = OBJ({win = 0.18, cut = 0.7, up = 0.4}, _K[160]), steps = ARR({[0] = OBJ({t = 0.36, m = 0.9, pose = 7, poise = 1.8}, _K[161]), OBJ({t = 0.34, m = 1.1, pose = 2}, _K[149]), (OBJ({t = 0.5, m = 1.75, pose = 3, fin = 1}, _K[150]))}, 3)}, _K[162]), nail = OBJ({name = "못 박고 터뜨리기", tip = "세 번째 공격이 터진다", blast = OBJ({delay = 0.12, r = 60, m = 0.45, noise = 160}, _K[163]), steps = ARR({[0] = OBJ({t = 0.34, m = 0.95, pose = 1}, _K[149]), OBJ({t = 0.34, m = 1, pose = 2}, _K[149]), (OBJ({t = 0.46, m = 1.3, pose = 3, fin = 1}, _K[150]))}, 3)}, _K[164])}, _K[165])
_M.D.CHARS = OBJ({hajun = OBJ({name = "서하준", age = 27, role = "택배 기사", line = "배달지는 전부 외웠다. 이제 남은 건 물건을 되찾아 오는 일.", base = OBJ({hp = 100, atk = 1, spd = 1.12, crit = 0.08, bag = 28, luck = 0.05}, _K[166]), weapon = "crowbar", skill = "rush", jobs = ARR({[0] = "runner", ("scav")}, 2), look = OBJ({coat = "#2fb7a0", coat2 = "#1d7f72", pants = "#3a3550", skin = "#f0c3a0", hair = "#241a26", extra = "cap", scarf = "#ff4d36"}, _K[167]), trait = "빠른 발, 넓은 가방"}, _K[168]), soyul = OBJ({name = "한소율", age = 31, role = "응급구조사", line = "마지막 출동은 아직 끝나지 않았다.", base = OBJ({hp = 100, atk = 1, spd = 1.04, crit = 0.12, bag = 24, luck = 0}, _K[166]), weapon = "knife", skill = "patch", jobs = ARR({[0] = "medic", ("toxic")}, 2), look = OBJ({coat = "#f2f0ea", coat2 = "#e4483f", pants = "#2c3b58", skin = "#f5cfb4", hair = "#4a2320", extra = "pony", scarf = "#2fcfae"}, _K[167]), trait = "때리며 회복, 높은 치명타"}, _K[168]), taesik = OBJ({name = "마태식", age = 46, role = "철거 기사", line = "부수는 건 평생 해 온 일이다. 이번엔 길을 내려고 부순다.", base = OBJ({hp = 118, atk = 1.1, spd = 0.93, crit = 0.05, bag = 24, luck = 0}, _K[166]), weapon = "hammer", skill = "smash", jobs = ARR({[0] = "guard", ("blaster")}, 2), look = OBJ({coat = "#f08a24", coat2 = "#b55b12", pants = "#4a4038", skin = "#d9a27c", hair = "#6b645f", extra = "helmet", scarf = "#c9302c"}, _K[167]), trait = "강한 한 방, 튼튼한 몸"}, _K[168])}, _K[169])
_M.D.ENEMIES = OBJ({walker = OBJ({name = "걷는 자", hp = 42, dmg = 11, spd = 46, range = 38, wind = 0.55, rec = 0.7, xp = 9, poise = 12, h = 62, w = 24}, _K[170]), runner = OBJ({name = "뛰는 자", hp = 30, dmg = 9, spd = 138, range = 36, wind = 0.46, rec = 0.5, xp = 12, poise = 8, h = 60, w = 22}, _K[170]), crawler = OBJ({name = "기는 자", hp = 26, dmg = 10, spd = 72, range = 40, wind = 0.48, rec = 0.64, xp = 10, poise = 8, h = 26, w = 40, lurk = true}, _K[171]), spitter = OBJ({name = "뱉는 자", hp = 34, dmg = 10, spd = 40, range = 270, wind = 0.75, rec = 1.3, xp = 14, poise = 8, h = 64, w = 24, ranged = "acid"}, _K[172]), bloater = OBJ({name = "부푼 자", hp = 78, dmg = 24, spd = 34, range = 46, wind = 0.95, rec = 0.9, xp = 18, poise = 30, h = 70, w = 44, burst = 100}, _K[173]), screamer = OBJ({name = "비명꾼", hp = 32, dmg = 4, spd = 60, range = 210, wind = 0.9, rec = 3.2, xp = 18, poise = 6, h = 64, w = 22, scream = true}, _K[174]), riot = OBJ({name = "진압복", hp = 95, dmg = 16, spd = 52, range = 42, wind = 0.6, rec = 0.8, xp = 24, poise = 36, h = 66, w = 28, front = 0.7}, _K[175])}, _K[176])
_M.D.BOSSES = OBJ({manager = OBJ({name = "점장", title = "24시간 영업 중", hp = 1650, dmg = 28, spd = 74, xp = 90, h = 92, w = 46, moves = ARR({[0] = "swipe", "charge", ("volley")}, 3), look = "manager", sig = ARR({[0] = "till", ("markdown")}, 2)}, _K[177]), butcher = OBJ({name = "정육 담당", title = "오늘의 특가", hp = 3685, dmg = 37.3, spd = 66, xp = 140, h = 104, w = 58, moves = ARR({[0] = "swipe", "slam", ("charge")}, 3), tune = OBJ({swipe = 1.15, slam = 1.1}, _K[178]), look = "butcher", sig = ARR({[0] = "hook", ("chop")}, 2)}, _K[179]), driver = OBJ({name = "막차 기관사", title = "종착역입니다", hp = 8700, dmg = 60, spd = 96, xp = 190, h = 96, w = 44, moves = ARR({[0] = "charge", "swipe", "summon", ("leap")}, 4), look = "driver", sig = ARR({[0] = "train", ("transfer")}, 2)}, _K[177]), nurse = OBJ({name = "수간호사", title = "면회 사절", hp = 15200, dmg = 72, spd = 80, xp = 240, h = 98, w = 42, moves = ARR({[0] = "volley", "swipe", "leap", ("summon")}, 4), tune = OBJ({swipe = 0.9}, _K[180]), look = "nurse", sig = ARR({[0] = "lights", ("drip")}, 2)}, _K[179]), captain = OBJ({name = "진압대장", title = "해산하라", hp = 33858, dmg = 98.8, spd = 78, xp = 300, h = 106, w = 60, moves = ARR({[0] = "charge", "slam", "swipe", ("volley")}, 4), tune = OBJ({slam = 1.1, charge = 0.95}, _K[181]), look = "captain", sig = ARR({[0] = "wall", ("gas")}, 2)}, _K[179]), chorus = OBJ({name = "합창", title = "모든 주파수의 목소리", hp = 64000, dmg = 158, rest = 0.88, spd = 84, xp = 600, h = 128, w = 72, moves = ARR({[0] = "slam", "volley", "summon", "leap", ("charge")}, 5), look = "chorus", sig = ARR({[0] = "voices", ("borrow")}, 2)}, _K[182])}, _K[183])
_M.D.BOSS_MOVES = OBJ({swipe = OBJ({wind = 0.5, max = 100, rec = 0.5}, _K[184]), slam = OBJ({wind = 0.8, max = 220, rec = 0.85}, _K[184]), charge = OBJ({wind = 0.75, min = 130, rec = 0.8}, _K[185]), volley = OBJ({wind = 0.65, rec = 0.5}, _K[186]), summon = OBJ({wind = 0.8, rec = 0.5}, _K[186]), leap = OBJ({wind = 0.55, rec = 0.5}, _K[186]), till = OBJ({name = "계산대 밀기", say = "계산은 하고 가셔야죠.", wind = 0.9, rec = 1.2, cd = 9, dmg = 0.9, v = 380, w = 70, h = 44, foe = 0.3, lend = 1}, _K[187]), markdown = OBJ({name = "마감 떨이", say = "마감합니다. 전부 떨이.", wind = 0.7, rec = 0.9, cd = 11, dmg = 0.7, gap = 110, fall = 0.9, step = 0.3, r = 42}, _K[188]), hook = OBJ({name = "갈고리", say = "이리 와. 달아 줄게.", wind = 0.95, rec = 1.5, cd = 10, dmg = 0.5, len = 330, h = 34, max = 330, pull = 60, ["then"] = 0.55, lend = 1}, _K[189]), chop = OBJ({name = "토막 내기", say = "한 근만 더.", wind = 0.7, next = 0.42, rec = 1.8, cd = 12, dmg = 0.8, n = 3, step = 70, w = 90, max = 260}, _K[190]), train = OBJ({name = "임시 열차", say = "열차가 들어옵니다. 물러서 주십시오.", wind = 1.6, rec = 0.6, cd = 13, dmg = 0.8, v = 1050, w = 330, h = 48, self = 1.1}, _K[191]), transfer = OBJ({name = "환승 돌진", say = "갈아타실 분은, 지금.", wind = 0.8, next = 0.6, rec = 0.5, cd = 15, dmg = 0.8, n = 3, v = 540, stuck = 1.9}, _K[192]), lights = OBJ({name = "소등", say = "소등 시간입니다.", wind = 0.7, rec = 1.1, cd = 13, dmg = 0.9, dark = 4, wait = 0.8, sting = 0.9, len = 170, sick = 4, lend = 1}, _K[193]), drip = OBJ({name = "수액 걸기", say = "움직이면 바늘이 부러져요.", wind = 0.7, rec = 0.7, cd = 14, gap = 180, heal = 0.005, dur = 8, cap = 0.05, uses = 2, stun = 1.4}, _K[194]), wall = OBJ({name = "방패 벽", say = "밀어.", wind = 0.7, rec = 1.2, cd = 13, dmg = 0.9, v = 60, dur = 3, front = 0.2, back = 1.25, shove = 0.6, len = 105, max = 330, lend = 1}, _K[195]), gas = OBJ({name = "최루탄", say = "해산하라. 마지막 경고다.", wind = 0.8, rec = 0.9, cd = 14, dmg = 0.2, r = 70, dur = 4, gap = 310}, _K[196]), voices = OBJ({name = "두 성부", say = "따라 불러.", wind = 1, rec = 1.3, cd = 14, dmg = 0.5, n = 4, step = 0.75, v = 330, swell = 0.35}, _K[197]), borrow = OBJ({name = "빌려 온 목소리", cd = 12, slow = 1.15}, _K[198])}, _K[199])
_M.D.RULES = OBJ({bossOpen = 1.75, bossGuard = 0.8, bossOver = OBJ({hp = 0, dmg = 0, max = 4, first = 0.68}, _K[200]), bossLv = 0.06, bossXp = 0.6, chain = 0.5, chainWind = OBJ({swipe = 0.44, slam = 0.55, leap = 0.45}, _K[201]), last = 0.22, cue = 0.38, gap = 25, gapV = 120, hurtCut = 0.9, lvHeal = 0.15, meal = 0.12, dusk = 15, nightGear = 1.6, nightTier = 1, nightXp = 1.4, nightSpawn = 4.4, nightMin = 2.4, nightStep = 0.35, nightDmg = 1.3, nightSpawnFirst = 12, elite = OBJ({dmg = 1.55, hp = 1.35, rest = 0.45}, _K[202]), petBoss = 0.45, wound = OBJ({at = 0.18, part = 0.4, max = 0.4}, _K[203]), chaser = OBJ({zone = 2, hp = 3, spd = 105, warn = 2}, _K[204]), evoWeight = 4}, _K[205])
_M.D.ZONES = ARR({[0] = OBJ({id = "alley", name = "편의점 골목", lv = 1, chunks = 7, boss = "manager", time = 94, hpK = 1.25, dmgK = 1.35, foes = OBJ({walker = 6, crawler = 2}, _K[206]), dens = 1, loot = OBJ({food = 4, water = 4, scrap = 3, cloth = 3, ammo = 1}, _K[207]), theme = "alley", rule = OBJ({id = "alarm", name = "경보기", tip = "차나 라디오를 때리면 적이 몰려간다", on = "감염자가 소리에 끌렸다", none = "소리가 울린다", n = 2, r = 520, dur = 6}, _K[208]), part = "안테나"}, _K[209]), OBJ({id = "mart", name = "대형마트", lv = 3, chunks = 8, boss = "butcher", time = 100, hpK = 1.25, dmgK = 3.39, foes = OBJ({walker = 5, runner = 3, crawler = 2}, _K[210]), dens = 1.15, loot = OBJ({food = 5, water = 4, cloth = 4, scrap = 3, chem = 2}, _K[211]), theme = "mart", rule = OBJ({id = "rack", name = "기우는 진열대", tip = "진열대는 두 번 치면 넘어간다", warnText = "기운다", on = "와르르", n = 3, reach = 130, mul = 3, stun = 1.6, boss = 1.1, delay = 0.5}, _K[212]), part = "배터리"}, _K[209]), OBJ({id = "metro", name = "지하철 환승역", lv = 6, chunks = 8, boss = "driver", time = 106, hpK = 1.45, dmgK = 5.1, foes = OBJ({walker = 4, runner = 4, spitter = 2, crawler = 2}, _K[213]), dens = 1.3, loot = OBJ({scrap = 5, parts = 4, water = 2, ammo = 3, cloth = 2}, _K[214]), theme = "metro", rule = OBJ({id = "cart", name = "무인 정비차", tip = "불이 들어오면 발판 위로", every = 22, first = 15, warn = 2.5, v = 1500, h = 48, w = 420, pl = 0.28, foe = 0.6, elite = 0.35, bossPct = 0.05}, _K[215]), part = "진공관"}, _K[209]), OBJ({id = "hospital", name = "종합병원", lv = 9, chunks = 9, boss = "nurse", time = 109, hpK = 1.52, dmgK = 5.1, foes = OBJ({walker = 3, spitter = 3, screamer = 2, bloater = 2, runner = 2}, _K[216]), dens = 1.35, loot = OBJ({meds = 5, chem = 4, cloth = 3, parts = 2, water = 2}, _K[217]), theme = "hospital", rule = OBJ({id = "dark", name = "정전", tip = "어두우면 서로 안 보인다", every = 14, dur = 7, warn = 2, lose = 110, see = 170}, _K[218]), part = "증폭기"}, _K[209]), OBJ({id = "police", name = "경찰서", lv = 12, chunks = 9, boss = "captain", time = 111, hpK = 1.63, dmgK = 4.6, foes = OBJ({riot = 4, runner = 3, walker = 2, screamer = 1, spitter = 2}, _K[219]), dens = 1.4, loot = OBJ({ammo = 6, parts = 4, scrap = 4, meds = 2, food = 2}, _K[220]), theme = "police", rule = OBJ({id = "wire", name = "경보선", tip = "붉은 선을 건드리지 않으면 무기고가 열린다", on = "경보. 무기고가 잠겼다", n = 3, r = 600}, _K[221]), part = "암호표"}, _K[209]), (OBJ({id = "tower", name = "송신탑", lv = 15, chunks = 9, boss = "chorus", time = 112, hpK = 1.78, dmgK = 8.2, foes = OBJ({riot = 3, bloater = 2, screamer = 2, runner = 4, spitter = 3}, _K[222]), dens = 1.5, loot = OBJ({parts = 6, chem = 4, meds = 3, ammo = 3, food = 2}, _K[223]), theme = "tower", rule = OBJ({id = "gust", name = "돌풍", tip = "바람을 등지고 싸운다", every = 16, warn = 1.5, dur = 4, with = 1.4, against = 0.7, drift = 26, push = 2, fall = 90, fallPct = 0.3}, _K[224]), part = nil}, _K[209]))}, 6)
_M.D.TOWER = 5
_M.D.CONTAINERS = OBJ({trash = OBJ({name = "쓰레기통", time = 0.7, rolls = ARR({[0] = 1, (2)}, 2), gear = 0.03, tier = 0}, _K[225]), box = OBJ({name = "택배 상자", time = 0.8, rolls = ARR({[0] = 1, (2)}, 2), gear = 0.08, tier = 0}, _K[225]), car = OBJ({name = "버려진 차", time = 1.2, rolls = ARR({[0] = 2, (3)}, 2), gear = 0.1, tier = 0}, _K[225]), shelf = OBJ({name = "진열대", time = 1, rolls = ARR({[0] = 1, (3)}, 2), gear = 0.05, tier = 0}, _K[225]), vending = OBJ({name = "자판기", time = 1.3, rolls = ARR({[0] = 1, (3)}, 2), gear = 0.02, tier = 0, only = ARR({[0] = "food", ("water")}, 2)}, _K[226]), locker = OBJ({name = "사물함", time = 1.3, rolls = ARR({[0] = 1, (2)}, 2), gear = 0.2, tier = 1}, _K[225]), medkit = OBJ({name = "구급함", time = 1, rolls = ARR({[0] = 1, (3)}, 2), gear = 0.04, tier = 0, only = ARR({[0] = "meds", "cloth", ("chem")}, 3)}, _K[226]), stash = OBJ({name = "숨긴 상자", time = 0.9, rolls = ARR({[0] = 2, (3)}, 2), gear = 0.4, tier = 1}, _K[225]), safe = OBJ({name = "금고", time = 2.4, rolls = ARR({[0] = 2, (3)}, 2), gear = 0.9, tier = 2}, _K[225]), arms = OBJ({name = "무기 상자", time = 1.8, rolls = ARR({[0] = 2, (3)}, 2), gear = 1, tier = 1.4, only = ARR({[0] = "ammo", ("scrap")}, 2), slots = ARR({[0] = "melee", ("gun")}, 2)}, _K[227]), aidbox = OBJ({name = "진료 가방", time = 1.4, rolls = ARR({[0] = 3, (4)}, 2), gear = 0.1, tier = 1, only = ARR({[0] = "meds", ("cloth")}, 2), item = "bandage"}, _K[228]), vault = OBJ({name = "함정 금고", time = 2.6, rolls = ARR({[0] = 3, (4)}, 2), gear = 1, tier = 2.6, min = 2, trap = 1}, _K[229]), stashed = OBJ({name = "남긴 가방", time = 1, rolls = ARR({[0] = 3, (5)}, 2), gear = 0.35, tier = 1, only = ARR({[0] = "food", "water", ("cloth")}, 3)}, _K[226]), note = OBJ({name = "쪽지", time = 0.3, sp = "note", label = "읽기", tier = 0}, _K[230]), armory = OBJ({name = "무기고", time = 1.6, sp = "armory", label = "무기고 열기", tier = 2}, _K[230]), mailbox = OBJ({name = "배달함", time = 0.6, sp = "order", label = "배달하기", tier = 0}, _K[230]), relay = OBJ({name = "중계기", time = 2.5, sp = "order", label = "고치기", tier = 0, noise = 280}, _K[231]), event = OBJ({name = "무언가", time = 0.25, sp = "event", label = "살펴보기", tier = 2}, _K[230])}, _K[232])
_M.D.SHAPES = OBJ({low = OBJ({p = ARR({[0] = ARR({[0] = 120, (-58), 120, (0)}, 4)}, 1), c = ARR({[0] = ARR({[0] = 330, 0, ("a")}, 3), (ARR({[0] = 180, (-58), "box", (0.6)}, 4))}, 2)}, _K[233]), steps = OBJ({p = ARR({[0] = ARR({[0] = 60, (-60), 110, (3)}, 4), (ARR({[0] = 200, (-152), 190, (2)}, 4))}, 2), c = ARR({[0] = ARR({[0] = 320, (-152), "a", 1, "locker", (0.35)}, 6), (ARR({[0] = 380, 0, ("a")}, 3))}, 2)}, _K[233]), high = OBJ({p = ARR({[0] = ARR({[0] = 40, (-62), 100, (0)}, 4), ARR({[0] = 170, (-150), 130, (1)}, 4), (ARR({[0] = 320, (-240), 150, (2)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 410, (-240), "locker", 1, "safe", (0.5)}, 6), (ARR({[0] = 250, 0, ("a")}, 3))}, 2)}, _K[233]), floor2 = OBJ({p = ARR({[0] = ARR({[0] = 130, (-98), 240, (2)}, 4)}, 1), c = ARR({[0] = ARR({[0] = 190, (-98), ("a")}, 3), ARR({[0] = 320, (-98), ("a")}, 3), (ARR({[0] = 260, 0, ("a")}, 3))}, 3)}, _K[233]), open = OBJ({p = ARR({[0] = ARR({[0] = 200, (-58), 130, (0)}, 4)}, 1), c = ARR({[0] = ARR({[0] = 90, 0, ("a")}, 3), (ARR({[0] = 420, 0, ("a")}, 3))}, 2)}, _K[233]), bridge = OBJ({p = ARR({[0] = ARR({[0] = 20, (-58), 80, (3)}, 4), ARR({[0] = 130, (-130), 110, (2)}, 4), (ARR({[0] = 320, (-130), 110, (2)}, 4))}, 3), c = ARR({[0] = ARR({[0] = 375, (-130), ("a")}, 3), ARR({[0] = 185, (-130), "locker", (0.4)}, 4), (ARR({[0] = 280, 0, ("a")}, 3))}, 3)}, _K[233]), roofs = OBJ({zone = "alley", line = 1, p = ARR({[0] = ARR({[0] = 10, (-58), 90, (3)}, 4), ARR({[0] = 120, (-130), 110, (2)}, 4), ARR({[0] = 260, (-190), 90, (2)}, 4), (ARR({[0] = 380, (-130), 90, (2)}, 4))}, 4), c = ARR({[0] = ARR({[0] = 305, (-190), ("locker")}, 3), ARR({[0] = 425, (-130), ("a")}, 3), (ARR({[0] = 200, 0, ("a")}, 3))}, 3)}, _K[234]), aisle = OBJ({zone = "mart", p = ARR({[0] = ARR({[0] = 30, (-76), 180, (0)}, 4), (ARR({[0] = 260, (-76), 180, (0)}, 4))}, 2), c = ARR({[0] = ARR({[0] = 120, (-76), ("a")}, 3), ARR({[0] = 350, (-76), ("a")}, 3), (ARR({[0] = 235, 0, ("a")}, 3))}, 3)}, _K[235]), platform = OBJ({zone = "metro", p = ARR({[0] = ARR({[0] = 20, (-58), 430, (1)}, 4)}, 1), c = ARR({[0] = ARR({[0] = 110, (-58), ("a")}, 3), ARR({[0] = 350, (-58), ("a")}, 3), (ARR({[0] = 230, 0, ("a")}, 3))}, 3)}, _K[235]), ward = OBJ({zone = "hospital", p = ARR({[0] = ARR({[0] = 20, (-42), 100, (0)}, 4), ARR({[0] = 180, (-42), 100, (0)}, 4), ARR({[0] = 340, (-42), 100, (0)}, 4), (ARR({[0] = 120, (-128), 220, (2)}, 4))}, 4), c = ARR({[0] = ARR({[0] = 230, (-128), ("medkit")}, 3), (ARR({[0] = 150, 0, ("a")}, 3))}, 2)}, _K[235]), cells = OBJ({zone = "police", p = ARR({[0] = ARR({[0] = 60, (-92), 360, (2)}, 4), (ARR({[0] = 180, (-180), 150, (2)}, 4))}, 2), c = ARR({[0] = ARR({[0] = 255, (-180), ("locker")}, 3), ARR({[0] = 110, (-92), ("a")}, 3), (ARR({[0] = 370, 0, ("a")}, 3))}, 3)}, _K[235]), climb = OBJ({zone = "tower", p = ARR({[0] = ARR({[0] = 20, (-70), 110, (1)}, 4), ARR({[0] = 180, (-150), 100, (2)}, 4), ARR({[0] = 330, (-230), 120, (2)}, 4), (ARR({[0] = 170, (-310), 110, (2)}, 4))}, 4), c = ARR({[0] = ARR({[0] = 225, (-310), ("safe")}, 3), ARR({[0] = 390, (-230), ("a")}, 3), (ARR({[0] = 420, 0, ("a")}, 3))}, 3)}, _K[235])}, _K[236])
_M.D.ORDERS = OBJ({parcel = OBJ({name = "문 앞에 두고 가세요", say = "초인종은 누르지 마세요. 제발요.", desc = "배달함 2곳에 소포를 넣는다. 3번 맞으면 찌그러진다", short = "배달", star = 1, need = 2}, _K[237]), stock = OBJ({name = "재고 확보", say = "{mat} {n}개. 유통기한은 안 따진다.", desc = "{mat} {n}개를 챙겨 나온다", short = "{mat}", star = 1, need = 7, needRare = 5}, _K[238]), relay = OBJ({name = "끊긴 중계기", say = "세 군데만 살리면 옆 동네 목소리가 들린다.", desc = "중계기 3곳을 고친다. 다 고치면 소리가 난다", short = "중계기", star = 2, need = 3}, _K[237]), bounty = OBJ({name = "반품 대상", say = "그 사람, 우리 직원이었어요. 이제 보내 주세요.", desc = "구역 안쪽에서 ‘{who}’라 불리는 정예를 쓰러뜨린다", short = "반품 대상", star = 2, need = 1}, _K[237]), night = OBJ({name = "야간 근무", say = "해 지고 30초. 시급은 확실히 쳐준다.", desc = "해가 진 뒤 30초를 버티고 나온다. 적이 바로 알아챈다", short = "야간 근무", star = 3, need = 30}, _K[237])}, _K[239])
_M.D.BOUNTY = OBJ({alley = "마지막 손님", mart = "1+1 손님", metro = "막차 놓친 사람", hospital = "퇴원 거부자", police = "근무 이탈자", tower = "잡음"}, _K[240])
_M.D.ORDER_REWARD = ARR({[0] = OBJ({gear = 0, mw = 0, xp = 0.05}, _K[241]), OBJ({gear = 1, mw = 0, xp = 0.16}, _K[241]), OBJ({gear = 2, mw = 0, xp = 0.26, reroll = 1}, _K[242]), OBJ({gear = 2, mw = 0.25, xp = 0.4, reroll = 1, ammo = 6}, _K[243]), (OBJ({gear = 2, mw = 0.5, xp = 0.4, reroll = 1, ammo = 6}, _K[243]))}, 5)
_M.D.ORDER_FEE = ARR({[0] = 4, 4, 6, 6, 8, (8)}, 6)
_M.D.EVENTS = OBJ({van = OBJ({name = "서 있는 배달차", text = "짐칸이 잠겨 있다. 안에서 뭔가 굴러다닌다.", a = OBJ({label = "문을 부순다", note = "장비 1개. 큰 소리가 난다"}, _K[244]), b = OBJ({label = "조용히 딴다", cost = OBJ({parts = 3}, _K[245]), note = "더 좋은 장비 1개"}, _K[246])}, _K[247]), vend = OBJ({name = "아직 켜진 자판기", text = "단추 하나만 불이 들어와 있다.", a = OBJ({label = "고철을 넣는다", cost = OBJ({scrap = 3}, _K[248]), note = "무엇이 나올지는 모른다"}, _K[246]), b = OBJ({label = "발로 찬다", note = "공짜로 나오거나, 경보가 울리거나"}, _K[244])}, _K[247]), pack = OBJ({name = "주인 없는 배낭", text = "이름표에 ‘금방 올게’라고 적혀 있다.", a = OBJ({label = "통째로 멘다", note = "재료 8개. 이번 판은 발이 느려진다"}, _K[244]), b = OBJ({label = "가벼운 것만", note = "부품 2, 약품 1"}, _K[244])}, _K[247])}, _K[249])
_M.D.EVENT_RATE = 0.7
_M.D.ACT = OBJ({lift = 430, jug = 3, airV = (-200), foeV = (-235), airN = 4, apex = 0.5, hang = 0.32, dive = OBJ({v = 880, r = 98, m = 1.35, min = 38, rest = 0.2, cd = 0.45}, _K[250]), bowl = OBJ({v = 125, m = 0.4, stun = 0.6}, _K[251]), up = 0.5, exe = OBJ({hp = 0.36, p = 0.7, t = 1.7, r = 125, dur = 0.46, at = 0.24, heal = 0.05}, _K[252]), lunge = OBJ({max = 110, v = 640}, _K[253]), turn = OBJ({n = ARR({[0] = 1, 2, (3)}, 3), calm = ARR({[0] = 1.4, 0.7, (0.4)}, 3), rush = 1.7}, _K[254])}, _K[255])
_M.D.TRAVEL = 2
_M.D.WALL = OBJ({v = 170, m = 0.5, stun = 0.6}, _K[251])
_M.D.AMBUSH = 0.95
_M.D.CLEAR_XP = 7
_M.D.CLEAR_HEAL = 0
_M.D.PALETTE = OBJ({alley = OBJ({c = ARR({[0] = "trash", "box", "vending", ("car")}, 4), p = ARR({[0] = "car", "awning", "balcony", ("dumpster")}, 4)}, _K[256]), mart = OBJ({c = ARR({[0] = "shelf", "shelf", "box", ("vending")}, 4), p = ARR({[0] = "shelf", "shelf", "balcony", ("crate")}, 4)}, _K[256]), metro = OBJ({c = ARR({[0] = "locker", "vending", "trash", ("box")}, 4), p = ARR({[0] = "bench", "train", "balcony", ("crate")}, 4)}, _K[256]), hospital = OBJ({c = ARR({[0] = "medkit", "locker", "box", ("trash")}, 4), p = ARR({[0] = "bed", "scaffold", "balcony", ("crate")}, 4)}, _K[256]), police = OBJ({c = ARR({[0] = "locker", "locker", "box", ("trash")}, 4), p = ARR({[0] = "desk", "crate", "balcony", ("scaffold")}, 4)}, _K[256]), tower = OBJ({c = ARR({[0] = "locker", "box", "medkit", ("box")}, 4), p = ARR({[0] = "crate", "scaffold", "balcony", ("scaffold")}, 4)}, _K[256]), store = OBJ({c = ARR({[0] = "shelf", "vending", "box", ("shelf")}, 4), p = ARR({[0] = "shelf", "balcony", "balcony", ("crate")}, 4)}, _K[256]), home = OBJ({c = ARR({[0] = "box", "locker", "trash", ("box")}, 4), p = ARR({[0] = "sofa", "balcony", "balcony", ("desk")}, 4)}, _K[256]), roof = OBJ({c = ARR({[0] = "box", "trash", "locker", ("box")}, 4), p = ARR({[0] = "tank", "scaffold", "scaffold", ("crate")}, 4)}, _K[256]), boiler = OBJ({c = ARR({[0] = "box", "locker", "trash", ("box")}, 4), p = ARR({[0] = "crate", "pipe", "pipe", ("scaffold")}, 4)}, _K[256]), office = OBJ({c = ARR({[0] = "locker", "box", "trash", ("locker")}, 4), p = ARR({[0] = "desk", "balcony", "balcony", ("crate")}, 4)}, _K[256]), depot = OBJ({c = ARR({[0] = "box", "box", "shelf", ("locker")}, 4), p = ARR({[0] = "crate", "scaffold", "scaffold", ("crate")}, 4)}, _K[256])}, _K[257])
_M.D.ROOMS = OBJ({alley = OBJ({start = ARR({[0] = ARR({[0] = "골목 어귀", ("alley")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "뒷골목", "alley", ("scrap,cloth")}, 3), ARR({[0] = "편의점", "store", "food,water", "counter", ("24시")}, 5), ARR({[0] = "분식집 골목", "alley", "food,water", 0, ("분식|떡볶이|김밥")}, 5), (ARR({[0] = "세탁소", "store", "cloth,chem", "washers", ("빨래방")}, 5))}, 4), up = ARR({[0] = ARR({[0] = "302호", "home", "cloth,food", ("hanger")}, 4), ARR({[0] = "옥상", "roof", "water,food", ("jars")}, 4), (ARR({[0] = "옥탑방", "home", "food,cloth", ("guitar")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "지하 창고", "depot", "scrap,chem", ("coal")}, 4), ARR({[0] = "보일러실", "boiler", "scrap,parts", ("furnace")}, 4), (ARR({[0] = "반지하방", "home", "cloth,water", ("bucket")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "버스 정류장", ("alley")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "점장의 비밀 창고", ("depot")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "편의점 앞", "alley", "", 0, ("24시 편의점")}, 5)}, 1)}, _K[258]), mart = OBJ({start = ARR({[0] = ARR({[0] = "정문", ("mart")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "식품 매장", "mart", "food,water", 0, ("채소|1+1")}, 5), ARR({[0] = "계산대", "mart", "scrap,food", 0, ("계산대")}, 5), ARR({[0] = "생활용품", "mart", "cloth,chem", 0, ("생활용품|반값")}, 5), (ARR({[0] = "푸드코트", "store", "food,water", "tables", ("국수·덮밥")}, 5))}, 4), up = ARR({[0] = ARR({[0] = "직원 휴게실", "home", "cloth,food", ("uniforms")}, 4), ARR({[0] = "옥상 주차장", "roof", "parts,scrap", ("carts")}, 4), (ARR({[0] = "관리 사무실", "office", "parts,meds", ("monitors")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "물류 창고", "depot", "food,cloth", ("forklift")}, 4), ARR({[0] = "냉동 창고", "depot", "food,water", ("meat")}, 4), (ARR({[0] = "기계실", "boiler", "parts,scrap", ("fan")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "비상계단", ("depot")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "압수품 보관실", ("depot")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "정육 코너", "mart", "", 0, ("정육")}, 5)}, 1)}, _K[258]), metro = OBJ({start = ARR({[0] = ARR({[0] = "3번 출구", "metro", "", 0, ("나가는 곳 3")}, 5)}, 1), main = ARR({[0] = ARR({[0] = "대합실", "metro", "water,food", 0, ("표 사는 곳")}, 5), ARR({[0] = "환승 통로", "metro", "scrap,cloth", 0, ("갈아타는 곳")}, 5), ARR({[0] = "지하상가", "store", "cloth,food", "mannequins", ("옷·신발")}, 5), (ARR({[0] = "승강장", "metro", "scrap,ammo", 0, ("2호선|열차 운행 중단")}, 5))}, 4), up = ARR({[0] = ARR({[0] = "역무실", "office", "ammo,parts", ("routemap")}, 4), ARR({[0] = "분실물 센터", "depot", "cloth,scrap", "umbrellas", ("분실물")}, 5), (ARR({[0] = "숙직실", "home", "cloth,water", ("bunk")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "선로 아래", "boiler", "scrap,ammo", ("tunnel")}, 4), ARR({[0] = "변전실", "boiler", "parts,chem", ("transformer")}, 4), (ARR({[0] = "정비고", "depot", "parts,scrap", ("wheels")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "환기구 앞", ("metro")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "닫힌 승강장", ("metro")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "종착 승강장", "metro", "", 0, ("종착역")}, 5)}, 1)}, _K[258]), hospital = OBJ({start = ARR({[0] = ARR({[0] = "응급실 입구", "hospital", "", 0, ("응급의료센터")}, 5)}, 1), main = ARR({[0] = ARR({[0] = "접수처", "hospital", "water,cloth", 0, ("접수·수납")}, 5), ARR({[0] = "병동 복도", "hospital", "cloth,water", 0, ("격리 구역")}, 5), ARR({[0] = "약국", "store", "meds,cloth", "drawers", ("약")}, 5), (ARR({[0] = "수술실", "hospital", "meds,chem", 0, ("수술실")}, 5))}, 4), up = ARR({[0] = ARR({[0] = "원장실", "office", "meds,parts", ("skeleton")}, 4), ARR({[0] = "당직실", "home", "cloth,food", ("gowns")}, 4), (ARR({[0] = "헬기장", "roof", "meds,parts", ("helipad")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "보일러실", "boiler", "chem,parts", ("oxygen")}, 4), ARR({[0] = "세탁실", "depot", "cloth,water", ("linen")}, 4), (ARR({[0] = "약품 창고", "depot", "chem,meds", ("vials")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "구급차 통로", ("hospital")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "잠긴 약제실", "store", "", 0, ("약")}, 5)}, 1), boss = ARR({[0] = ARR({[0] = "격리 병동", "hospital", "", 0, ("격리 구역")}, 5)}, 1)}, _K[258]), police = OBJ({start = ARR({[0] = ARR({[0] = "정문 로비", "police", "", 0, ("민원실")}, 5)}, 1), main = ARR({[0] = ARR({[0] = "민원실", "police", "water,cloth", 0, ("민원실")}, 5), ARR({[0] = "형사과", "office", "food,ammo", ("caseboard")}, 4), ARR({[0] = "유치장", "police", "cloth,scrap", 0, ("유치장")}, 5), (ARR({[0] = "상황실", "police", "parts,ammo", 0, ("상황실")}, 5))}, 4), up = ARR({[0] = ARR({[0] = "서장실", "office", "ammo,meds", ("trophies")}, 4), ARR({[0] = "당직실", "home", "cloth,food", ("helmets")}, 4), (ARR({[0] = "옥상", "roof", "scrap,ammo", ("searchlight")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "증거 보관실", "depot", "parts,meds", ("evidence")}, 4), ARR({[0] = "사격장", "boiler", "ammo,scrap", ("targets")}, 4), (ARR({[0] = "취조실", "police", "food,water", "mirror", ("출입 통제")}, 5))}, 3), exit = ARR({[0] = ARR({[0] = "주차장 문", ("depot")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "뒷돈 금고", ("office")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "무기고 앞", "police", "", 0, ("무기고")}, 5)}, 1)}, _K[258]), tower = OBJ({start = ARR({[0] = ARR({[0] = "철문", ("tower")}, 2)}, 1), main = ARR({[0] = ARR({[0] = "철골 계단", "tower", ("scrap,cloth")}, 3), ARR({[0] = "장비층", "boiler", "parts,chem", ("servers")}, 4), ARR({[0] = "송출실", "office", "ammo,parts", ("onair")}, 4), (ARR({[0] = "난간", "tower", ("cloth,scrap")}, 3))}, 4), up = ARR({[0] = ARR({[0] = "정비 난간", "roof", "parts,scrap", ("dish")}, 4), ARR({[0] = "관측실", "office", "water,meds", ("telescope")}, 4), (ARR({[0] = "숙직실", "home", "food,cloth", ("cans")}, 4))}, 3), down = ARR({[0] = ARR({[0] = "발전기실", "boiler", "chem,scrap", ("generator")}, 4), ARR({[0] = "자재 창고", "depot", "cloth,scrap", ("drums")}, 4), (ARR({[0] = "배선실", "boiler", "parts,ammo", ("cables")}, 4))}, 3), exit = ARR({[0] = ARR({[0] = "승강기", ("tower")}, 2)}, 1), secret = ARR({[0] = ARR({[0] = "지우 아빠의 방", ("home")}, 2)}, 1), boss = ARR({[0] = ARR({[0] = "꼭대기", ("tower")}, 2)}, 1)}, _K[258])}, _K[240])
_M.D.GOODS_BOX = OBJ({food = ARR({[0] = "shelf", ("vending")}, 2), water = ARR({[0] = "vending", ("shelf")}, 2), cloth = ARR({[0] = "locker", ("box")}, 2), meds = ARR({[0] = "medkit", ("medkit")}, 2), chem = ARR({[0] = "medkit", ("box")}, 2), parts = ARR({[0] = "box", ("locker")}, 2), scrap = ARR({[0] = "box", ("trash")}, 2), ammo = ARR({[0] = "locker", ("box")}, 2)}, _K[259])
_M.D.STOCK = ARR({[0] = 0.8, (0.48)}, 2)
_M.D.GOODS = ARR({[0] = 0.55, (0.25)}, 2)
_M.D.MICON = OBJ({scrap = "M17 5h12l2 7 7 3v12l-7 4-2 9H17l-2-9-7-4V15l7-3zM23 16a7 7 0 1 0 .1 0z", cloth = "M6 10l12-5c2 5 8 5 10 0l12 5-4 11-5-2v22H15V19l-5 2z", parts = "M12 12h22v22H12zM17 3h3v8h-3zM26 3h3v8h-3zM17 35h3v8h-3zM26 35h3v8h-3zM3 17h8v3H3zM3 26h8v3H3zM35 17h8v3h-8zM35 26h8v3h-8zM18 18v10h10V18z", chem = "M17 4h12v4h-2v10l11 20c1 3-1 5-4 5H12c-3 0-5-2-4-5l11-20V8h-2zM17 28h12l-3-6h-6z", food = "M10 9c0-5 26-5 26 0v28c0 6-26 6-26 0zM14 18v13h18V18z", water = "M18 3h10v6l4 6v26H14V15l4-6zM18 22v12h10V22z", meds = "M6 15h34v26H6zM16 7h14v7h-4v-3h-6v3h-4zM20 19v5h-6v6h6v6h6v-6h6v-6h-6v-5z", ammo = "M8 18c0-8 4-13 5-13s5 5 5 13v22H8zM20 18c0-8 4-13 5-13s5 5 5 13v22H20zM32 18c0-8 3-13 4-13s5 5 5 13v22h-9z"}, _K[3])
_M.D.SECRETS = OBJ({cache = OBJ({name = "숨겨 둔 물자", w = 3, art = 0, c = ARR({[0] = ARR({[0] = "safe", (150)}, 2), ARR({[0] = "box", (235)}, 2), (ARR({[0] = "box", (320)}, 2))}, 3)}, _K[260]), arms = OBJ({name = "무기 보관", w = 2, art = "gunrack", c = ARR({[0] = ARR({[0] = "arms", (160)}, 2), (ARR({[0] = "locker", (290)}, 2))}, 2)}, _K[260]), aid = OBJ({name = "숨은 진료실", w = 2, art = "cot", c = ARR({[0] = ARR({[0] = "medkit", (150)}, 2), ARR({[0] = "aidbox", (235)}, 2), (ARR({[0] = "medkit", (320)}, 2))}, 3)}, _K[260]), trap = OBJ({name = "함정이 있는 금고", w = 2, art = "vault", trap = 2, c = ARR({[0] = ARR({[0] = "vault", (235)}, 2)}, 1)}, _K[261]), trace = OBJ({name = "누군가 살던 자리", w = 3, art = "camp", c = ARR({[0] = ARR({[0] = "note", (200)}, 2), (ARR({[0] = "stashed", (310)}, 2))}, 2)}, _K[260])}, _K[262])
_M.D.NOTES = OBJ({alley = ARR({[0] = "“새벽마다 배달 오토바이 소리가 난다. 아무도 안 타고 있다.”", "“옆집 애가 벽을 두드리면 나도 두드렸다. 어제부터 대답이 없다.”", ("“점장님은 마지막까지 불을 켜 놨다. 그게 문제였다.”")}, 3), mart = ARR({[0] = "“냉동 창고가 제일 안전하다. 추운 것만 빼면. 사흘째.”", "“방송이 계속 폐점 안내를 한다. 끌 줄 아는 사람이 물렸다.”", ("“계산은 했다. 돈은 서랍에 있다. 나는 도둑이 아니다.”")}, 3), metro = ARR({[0] = "“첫차를 기다린다. 전광판은 아직도 3분 뒤라고 한다.”", "“터널로 간 사람 여섯. 돌아온 발소리는 하나.”", ("“우산을 두고 갑니다. 밖에 비가 오면 쓰세요.”")}, 3), hospital = ARR({[0] = "“환자 명단에 내 이름을 적었다. 열이 38도를 넘었다.”", "“수간호사님이 매일 밤 순찰을 돈다. 이제 숨도 안 쉬면서.”", ("“약은 아이들 먼저. 남으면 그다음 사람.”")}, 3), police = ARR({[0] = "“열쇠는 내가 삼켰다. 안에 있는 것들은 못 나온다.”", "“대장이 문을 열라고 한다. 목소리는 대장이 맞다.”", ("“총알은 셌다. 우리 숫자보다 하나 적다.”")}, 3), tower = ARR({[0] = "“지우야, 아빠는 위에 있다. 노래가 들리면 귀를 막아라.”", "“주파수마다 같은 목소리다. 내 목소리도 있다.”", ("“여기서는 도시가 조용해 보인다. 불빛이 하나 늘었다. 너니?”")}, 3)}, _K[240])
_M.D.FIELD = OBJ({eat = OBJ({name = "한 끼 먹기", cost = OBJ({food = 1, water = 1}, _K[263]), max = 3, heal = 0.08, desc = "체력 8%"}, _K[264]), wrap = OBJ({name = "붕대 감아 두기", cost = OBJ({cloth = 3}, _K[265]), item = "bandage", desc = "붕대 +1"}, _K[266]), dose = OBJ({name = "약 챙겨 먹기", cost = OBJ({meds = 2}, _K[267]), max = 2, heal = 0.05, wound = 1, desc = "깊은 상처를 없애고 체력 5%"}, _K[268]), fuse = OBJ({name = "화염병 채우기", cost = OBJ({chem = 2}, _K[269]), item = "molotov", desc = "화염병 +1"}, _K[266]), load = OBJ({name = "탄약 만들기", cost = OBJ({scrap = 2, parts = 1}, _K[270]), ammo = 6, desc = "탄약 +6"}, _K[271])}, _K[272])
_M.D.TRADE = 3
_M.D.HINT = OBJ({start = "처음 온 곳", fight = "안에서 발소리", ambush = "안은 조용", store = "안은 조용", elite = "안은 위험", exit = "나가는 쪽", boss = "우두머리", secret = "?"}, _K[273])
_M.seeFoe = function(r, d, n)
return LE(OR(n, 1), LEN(filter(r.foes, function(e)
return ((((((not T(e.dead)) and (e.st ~= "lurk")) and (not LT(0, e.charm))) and (not (T(e.boss) and (not T(r.gate))))) and LT(Mabs((e.x - r.pl.x)), d)) and (Mabs((e.y - r.pl.y)) < 120))
end)))
end
_M.D.COACH = ARR({[0] = OBJ({id = "dodge", bt = "dodge", pri = 9, text = "하얗게 빛나면 회피!", key = "하얗게 빛나면 회피! K", when = function(r)
return some(r.foes, function(e)
local _t1 = e.now
if T(_t1) then
_t1 = (not T(e.dead))
end
local _t2 = _t1
if T(_t2) then
_t2 = (Mabs((e.x - r.pl.x)) < 150)
end
return _t2
end)
end, done = function(r, f)
return f.dodge
end}, _K[274]), OBJ({id = "boss", boss = 1, pri = 8, text = "피하고, 쉴 때 때린다", when = function(r)
return r.gate
end, done = function(r, f)
return f.open
end}, _K[275]), OBJ({id = "open", boss = 1, pri = 9, bt = "atk", text = "청록으로 빛날 때 더 아프다", when = function(r)
local _t4 = r.gate
if T(_t4) then
_t4 = some(r.foes, function(e)
local _t3 = e.boss
if T(_t3) then
_t3 = e.open
end
return _t3
end)
end
return _t4
end, done = function(r, f)
return f.openHit
end}, _K[276]), OBJ({id = "heal", boss = 1, pri = 7, bt = "heal", text = "떨어져서 붕대를 감자", key = "떨어져서 붕대를 감자 Q", when = function(r)
return (LT(r.pl.hp, (r.st.hp * 0.45)) and LT(0, r.p.items.bandage))
end, done = function(r, f)
return f.useStart
end}, _K[277]), OBJ({id = "move", pri = 6, text = "왼쪽을 끌어 움직인다", key = "방향키로 움직인다", when = function(r)
return (LT(1.5, r.t) and LT(r.pl.walkT, 20))
end, done = function(r)
return LT(60, r.pl.walkT)
end}, _K[278]), OBJ({id = "atk", pri = 5, bt = "atk", text = "공격을 이어 누르면 마지막이 세다", key = "J를 이어 누르면 마지막이 세다", when = function(r)
return _M.seeFoe(r, 160)
end, done = function(r, f)
return LE(3, f.swing)
end}, _K[279]), OBJ({id = "skill", pri = 4, bt = "q", text = "청록 테두리 단추가 스킬이다", key = "U가 스킬이다", now = function(r)
local _t5 = r.first
if T(_t5) then
_t5 = (r.room.kind == "exit")
end
return _t5
end, when = function(r)
local _t11 = LE(r.pl.cds[0], 0)
if _t11 then
local _t6 = r.first
if T(_t6) then
_t6 = (r.room.kind == "exit")
end
local _t7 = _t6
if not T(_t7) then
_t7 = _M.seeFoe(r, 200, 2)
end
local _t10 = _t7
if not T(_t10) then
_t10 = some(r.foes, function(e)
local _t8 = e.elite
if T(_t8) then
_t8 = (not T(e.dead))
end
local _t9 = _t8
if T(_t9) then
_t9 = (Mabs((e.x - r.pl.x)) < 200)
end
return _t9
end)
end
_t11 = _t10
end
return _t11
end, done = function(r, f)
return f.skill
end}, _K[280]), OBJ({id = "search", pri = 3, bt = "use", text = "뒤지기를 누르면 물건을 챙긴다", key = "E로 뒤지면 물건을 챙긴다", when = function(r)
return r.near
end, done = function(r, f)
return f.search
end}, _K[279]), OBJ({id = "alarm", pri = 3, sec = 6, text = "차를 때리면 적이 소리로 몰린다. 뒤를 치자", when = function(r)
return some(r.props, function(q)
return (((q.k == "car") and (not T(q.used))) and (Mabs((q.x - r.pl.x)) < 200))
end)
end, done = function(r, f)
return f.carAlarm
end}, _K[281]), OBJ({id = "radio", pri = 3, sec = 6, text = "라디오를 때리면 적이 소리로 몰린다. 뒤를 치자", when = function(r)
return some(r.props, function(q)
return (((q.k == "radio") and (not T(q.used))) and (Mabs((q.x - r.pl.x)) < 200))
end)
end, done = function(r, f)
return f.carAlarm
end}, _K[281]), OBJ({id = "drop", pri = 2, bt = "jump", text = "아래로 끌고 점프하면 내려온다", key = "아래 방향키와 점프로 내려온다", when = function(r)
return LT(4, r.platT)
end, done = function(r)
return ((not T(r.pl.plat)) or LT((-20), r.pl.y))
end}, _K[279]), OBJ({id = "jump", pri = 1, bt = "jump", text = "점프로 올라간다. 위에 좋은 게 있다", key = "Space로 올라간다. 위에 좋은 게 있다", when = function(r)
return ((LT(6, r.t) and LT((-10), r.pl.y)) and some(r.plats, function(q)
return ((LT(r.pl.x, q.x) and ((q.x - r.pl.x) < 120)) and LT((-112), q.y))
end))
end, done = function(r)
local _t12 = r.pl.ground
if T(_t12) then
_t12 = LT(r.pl.y, (-30))
end
return _t12
end}, _K[279]), OBJ({id = "locked", pri = 5, text = "감염자를 모두 잡으면 문이 열린다", when = function(r)
local _t13 = r.room.hot
if T(_t13) then
_t13 = LT(1.2, r.room.t)
end
return _t13
end, done = function(r)
return (not T(r.room.hot))
end}, _K[282]), OBJ({id = "door", pri = 2, text = "문으로 걸어가면 다음 방이다", when = function(r)
return (((LT(8, r.t) and (not T(r.room.hot))) and (not T(r.near))) and (r.room.id == 0))
end, done = function(r)
return (r.room.id ~= 0)
end}, _K[282]), OBJ({id = "map", pri = 2, sec = 6, text = "왼쪽 위 지도를 누르면 아는 방으로 바로 간다", key = "M을 누르면 지도에서 아는 방으로 바로 간다", when = function(r)
return ((LE(4, OR(r.log.rooms, 1)) and (not T(r.room.hot))) and LT(1.5, r.room.t))
end, done = function()
return false
end}, _K[283]), OBJ({id = "crack", pri = 4, bt = "atk", text = "벽에 금이 갔다. 세 번 치자", when = function(r)
return ((not T(r.room.hot)) and some(r.props, function(q)
return (((q.k == "crack") and (not T(q.used))) and (Mabs((q.x - r.pl.x)) < 150))
end))
end, done = function(r, f)
return f.secret
end}, _K[284]), OBJ({id = "stash", pri = 4, text = "반짝이는 곳에 상자가 숨어 있다. 다가가 보자", when = function(r)
return ((not T(r.room.hot)) and some(r.conts, function(c)
local _t14 = c.hid
if T(_t14) then
_t14 = (Mabs((c.x - r.pl.x)) < 170)
end
local _t15 = _t14
if T(_t15) then
_t15 = (Mabs((c.y - r.pl.y)) < 130)
end
return _t15
end))
end, done = function(r, f)
return f.found
end}, _K[282]), OBJ({id = "goods", pri = 2, sec = 6, text = "문에 그려진 것이 그 방에서 잘 나온다", when = function(r)
return (((LT(7, r.t) and (not T(r.room.hot))) and (r.room.id == 0)) and some(r.exits, function(x)
local _t16 = ((x.kind == "door") and r.rooms[x.to].goods)
if T(_t16) then
_t16 = (Mabs((x.x - r.pl.x)) < 260)
end
return _t16
end))
end, done = function()
return false
end}, _K[281]), OBJ({id = "field", pri = 3, sec = 6, text = "가방이 찼다. 가방을 눌러 먹거나 만들어 비우자", key = "가방이 찼다. B를 눌러 먹거나 만들어 비우자", when = function(r)
return ((LE(r.st.bag, r.bagN) and (not T(r.room.hot))) and some(r:fieldList(), function(q)
return q.ok
end))
end, done = function(r, f)
return f.field
end}, _K[283]), OBJ({id = "exit", pri = 2, text = "나가면 물건은 모두 내 것", when = function(r)
local _t17 = r.view
if T(_t17) then
_t17 = LT(6, r.t)
end
local _t18 = _t17
if T(_t18) then
_t18 = some(r.exits, function(x)
return ((((x.kind ~= "start") and (x.kind ~= "door")) and LT(r.view[0], x.x)) and LT(x.x, r.view[1]))
end)
end
return _t18
end, done = function()
return false
end}, _K[282]), OBJ({id = "goal"}, _K[285]), OBJ({id = "evo"}, _K[285]), OBJ({id = "order"}, _K[285]), (OBJ({id = "gear"}, _K[285]))}, 24)
_M.D.INTRO = OBJ({hajun = "도시가 멈춘 날, 내 트럭에서 상자 하나가 사라졌다. 무전기를 고치면 받을 사람을 부를 수 있다. 부품은 세 개.", soyul = "도시가 멈춘 날, 나는 신고자에게 7분이면 간다고 했다. 무전기를 고치면 늦었다는 말이라도 할 수 있다. 부품은 세 개.", taesik = "도시가 멈춘 날, 북쪽 다리를 끊은 건 나였다. 무전기를 고치면 건너편에 물을 수 있다. 부품은 세 개."}, _K[169])
_M.D.STORY = OBJ({hajun = OBJ({name = "미배송 1건", alley = "계산대 밑에서 내 단말기를 찾았다. 그날 배송 완료 211건, 미배송 1건. 받는 사람, 오지우.", mart = "“택배 아저씨예요? 저 지우예요. 아빠가 생일 선물 보냈다고 했어요.” 생일은 도시가 멈춘 그날이었다.", metro = "분실물 보관함에 상자가 있었다. 한쪽이 찌그러졌지만 테이프는 그대로다. 보낸 곳은 송신탑 야간 근무실.", hospital = "“아저씨가 먼저 열어 봐도 돼요.” 손바닥만 한 라디오와 쪽지가 들어 있었다. ‘아빠 목소리 듣고 싶을 때 켜.’", police = "실종자 명단에서 지우 아빠를 찾았다. 마지막 신고 내용은 이랬다. ‘저는 안 나갑니다. 딸이 라디오를 켤 때까지 방송을 켜 둘 겁니다.’", tower = "방송실 의자에 작업복이 걸려 있었다. 옆에는 녹음테이프 하나, 이름표에 ‘지우에게’. 나는 테이프를 걸고 라디오 주파수를 맞췄다."}, _K[286]), soyul = OBJ({name = "7분", alley = "구급차 무전기에 그날 기록이 남아 있었다. 신고자 윤서, 만삭. 도착 예정 7분. 나는 아직 도착하지 못했다.", mart = "유아용품 진열대에 글씨가 있었다. ‘구급차 기다리다 먼저 가요. 지하철로. 윤서.’ 글씨가 반듯해서 조금 마음이 놓였다.", metro = "“소율아, 재현이다. 여기 산모 한 명 있어. 네가 안 온 게 아니라 길이 없었던 거야.” 선배 목소리는 거기서 끊겼다.", hospital = "분만실에 차트가 남아 있었다. 여자아이, 3.1킬로그램, 둘 다 건강. 보호자 칸에는 ‘구급대원 한소율, 오는 중’이라고 적혀 있었다.", police = "잠긴 유치장 문에 쪽지가 붙어 있었다. ‘산모랑 아기는 북쪽으로 보냈다. 문은 내가 안에서 잠갔다. 재현.’ 나는 문 앞에 붕대 하나를 두고 왔다.", tower = "“구급대원님 맞죠? 저 윤서예요. 아기 이름, 소율이라고 지어도 돼요?” 뒤에서 아기가 울었다. 아주 크게."}, _K[286]), taesik = OBJ({name = "끊은 다리", alley = "“북쪽 다리 누가 끊었는지 아는 사람 있습니까.” 무전 속 누군가가 물었다. 나는 안다. 단추를 누른 게 나니까.", mart = "물류 창고에 그날 지시서가 있었다. ‘다리 위 인원 없음.’ 확인란에 내 이름이 적혀 있다. 나는 눈으로 보지 않았다.", metro = "역무실 일지에 버스 한 대가 적혀 있었다. 다리 앞에서 멈춤, 승객 스물셋, 전원 걸어서 돌아감. 그날 밤 처음으로 잠을 잤다.", hospital = "“그 버스 내가 몰았소. 당신이 끊어서 놈들도 못 건너왔지. 이제 우리가 건너야 하는데, 길 낼 줄 아시오?”", police = "증거 보관실에서 오래된 도면을 찾았다. 강 밑으로 공동구가 지나간다. 막힌 벽은 하나. 하나쯤은 내가 제일 잘 부순다.", tower = "꼭대기에서 강 건너가 보였다. 불빛이 세 번 깜박였다. 나도 손전등을 세 번 깜박였다."}, _K[286])}, _K[169])
_M.D.ENDING = OBJ({hajun = "“지우야, 라디오 켜 봐. …배송 완료.”", soyul = "“늦어서 미안합니다. 이제 제가 갈게요. 7분이면 됩니다.”", taesik = "“벽 하나 텄습니다. 길 났어요. 천천히들 건너오세요.”"}, _K[169])
_M.D.REPLY = OBJ({hajun = "“거기 상자 필요한 사람 있어요?”", soyul = "“다친 사람 있으면 말해 주세요.”", taesik = "“길은 이쪽이오.”"}, _K[169])
_M.D.TRAITS = OBJ({rise = OBJ({name = "끈질긴", color = "#c3c7cf", tip = "한 번 다시 일어난다. 누워 있을 때 때리면 끝", down = 1.2, hp = 0.35}, _K[287]), rage = OBJ({name = "성난", color = "#ff5b4a", tip = "맞을수록 빨라진다. 한 번에 몰아친다", v = 0.06, max = 5, wind = 0.4}, _K[288]), hard = OBJ({name = "질긴", color = "#9fc4e0", tip = "앞이 단단하다. 뒤로 돌아 친다", front = 0.5}, _K[289]), rot = OBJ({name = "썩은", color = "#b9e04a", tip = "맞으면 독이 고인다. 치고 빠진다", r = 40, t = 1.2, cd = 1}, _K[290])}, _K[291])
_M.D.DEEP = OBJ({lv = 17, lvUp = 1.5, hp = 1.15, dmg = 1.165, bossHp = 0.95, bossUp = 1.28, time = 45, base = OBJ({hpK = 1.63, dmgK = 4.03, hp = 48657, dmg = 120.4}, _K[292]), tier = 1.6, tierUp = 0.2, legend = ARR({[0] = 3, 6, (9)}, 3)}, _K[293])
_M.D.DEEP_MODS = OBJ({long = OBJ({name = "긴 밤", desc = "처음부터 밤이다. 상자에는 좋은 물건"}, _K[294]), angry = OBJ({name = "성난 도시", desc = "정예의 성질이 둘이다"}, _K[294]), thin = OBJ({name = "얇은 붕대", desc = "붕대 회복 절반. 완벽하게 피하면 체력 3% 회복"}, _K[294]), guest = OBJ({name = "낯선 손님", desc = "다른 구역의 우두머리가 기다린다"}, _K[294]), empty = OBJ({name = "재고 없음", desc = "상자가 절반. 나오는 장비는 희귀 이상"}, _K[294])}, _K[295])
_M.D.DEEP_SAY = OBJ({[3] = "“거기도 아직 불이 켜져 있군요.”", [6] = "“북쪽입니다. 당신 방송, 매일 듣고 있어요.”", [10] = "“교대합시다. 오늘은 우리가 지킬게요.”"}, _K[296])
_M.D.UNIQUES = OBJ({carry = OBJ({slot = "melee", name = "반품 불가", desc = "쓰러뜨리고 넘친 피해의 70%가 가까운 적에게 옮겨 간다"}, _K[297]), lasttrain = OBJ({slot = "melee", name = "막차 시간", desc = "완벽하게 피한 뒤 2초 동안 모든 공격이 마무리 타격"}, _K[297]), receipt = OBJ({slot = "melee", name = "두 번째 영수증", desc = "스킬을 쓰면 다음 세 번의 공격이 한 번 더 맞는다(50%)"}, _K[297]), laststock = OBJ({slot = "gun", name = "마지막 재고", desc = "탄약이 5발 아래면 총 피해 +80%"}, _K[297]), onemore = OBJ({slot = "gun", name = "한 발 더", desc = "빈틈을 맞힌 총알은 탄약을 쓰지 않는다"}, _K[297]), fragile = OBJ({slot = "armor", name = "파손 주의", desc = "판마다 한 번, 쓰러질 피해를 체력 1로 버틴다"}, _K[297]), padded = OBJ({slot = "armor", name = "두꺼운 완충재", desc = "깊은 상처가 생기지 않는다"}, _K[297]), stopped = OBJ({slot = "charm", name = "멈춘 초침", desc = "완벽하게 피하면 모든 스킬이 1.5초 빨리 돌아온다"}, _K[297]), stamp = OBJ({slot = "charm", name = "단골 도장", desc = "상자 8개를 뒤질 때마다 장비 1개"}, _K[297]), lamp = OBJ({slot = "head", name = "막차 전등", desc = "밤에는 모든 피해 +15%"}, _K[297]), grip = OBJ({slot = "hands", name = "놓지 않는 손", desc = "마무리 타격의 치명타 확률 +30%"}, _K[297]), stance = OBJ({slot = "legs", name = "버티는 다리", desc = "맞아도 공격이 끊기거나 밀리지 않는다"}, _K[297]), heel = OBJ({slot = "feet", name = "재빠른 뒷굽", desc = "완벽하게 피하면 기력이 모두 찬다"}, _K[297]), ember = OBJ({slot = "charm", name = "꺼지지 않는 불", desc = "불붙은 적이 죽으면 불이 둘에게 옮겨 간다"}, _K[297])}, _K[298])
_M.D.FACILITIES = OBJ({bench = OBJ({name = "작업대", desc = ARR({[0] = "장비 강화 +2까지", "장비 강화 +5까지", "장비 강화 +8까지", ("장비 강화 +12까지")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 10, parts = 2}, _K[270]), OBJ({scrap = 22, parts = 7}, _K[270]), (OBJ({scrap = 40, parts = 16}, _K[270]))}, 3)}, _K[299]), bed = OBJ({name = "침상", desc = ARR({[0] = "효과 없음", "최대 체력 +12", "최대 체력 +26", ("최대 체력 +45")}, 4), max = 3, cost = ARR({[0] = OBJ({cloth = 8, scrap = 4}, _K[300]), OBJ({cloth = 18, scrap = 10}, _K[300]), (OBJ({cloth = 32, scrap = 20, parts = 4}, _K[301]))}, 3)}, _K[299]), farm = OBJ({name = "옥상 텃밭", desc = ARR({[0] = "효과 없음", "매일 식량 +1", "매일 식량 +2", ("매일 식량 +3")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 6, water = 4}, _K[302]), OBJ({scrap = 14, chem = 4}, _K[303]), (OBJ({scrap = 26, chem = 10}, _K[303]))}, 3)}, _K[299]), rain = OBJ({name = "빗물받이", desc = ARR({[0] = "효과 없음", "매일 물 +1", "매일 물 +2", ("매일 물 +3")}, 4), max = 3, cost = ARR({[0] = OBJ({scrap = 8, cloth = 3}, _K[304]), OBJ({scrap = 16, parts = 3}, _K[270]), (OBJ({scrap = 28, parts = 8}, _K[270]))}, 3)}, _K[299]), clinic = OBJ({name = "의무실", desc = ARR({[0] = "붕대 회복 35", "붕대 회복 50", "붕대 회복 70", ("붕대 회복 95, 소지 +2")}, 4), max = 3, cost = ARR({[0] = OBJ({cloth = 6, meds = 3}, _K[305]), OBJ({cloth = 12, meds = 8}, _K[305]), (OBJ({cloth = 20, meds = 16, chem = 6}, _K[306]))}, 3)}, _K[299]), radio = OBJ({name = "감청기", desc = ARR({[0] = "효과 없음", "행운 +8%", "행운 +16%", ("행운 +26%, 우두머리 보상 추가")}, 4), max = 3, cost = ARR({[0] = OBJ({parts = 4, scrap = 6}, _K[307]), OBJ({parts = 10, scrap = 14}, _K[307]), (OBJ({parts = 22, scrap = 26}, _K[307]))}, 3)}, _K[299])}, _K[308])
_M.D.CRAFTS = OBJ({bandage = OBJ({name = "붕대", cost = OBJ({cloth = 2}, _K[265]), max = 4, desc = "체력을 회복한다"}, _K[309]), salve = OBJ({name = "소독 붕대", cost = OBJ({meds = 4}, _K[267]), max = 4, as = "bandage", desc = "천이 없을 때 약품으로 만드는 붕대"}, _K[310]), molotov = OBJ({name = "화염병", cost = OBJ({cloth = 1, chem = 1}, _K[311]), max = 4, desc = "던진 자리에 불길이 남는다"}, _K[309]), ammo = OBJ({name = "탄약 6발", cost = OBJ({scrap = 2, chem = 1}, _K[303]), desc = "총을 쏠 때 쓴다"}, _K[312]), mind = OBJ({name = "맑은 정신", cost = OBJ({meds = 5}, _K[267]), max = 5, desc = "능력 카드 다시 뽑기 +1"}, _K[309]), crate = OBJ({name = "수상한 상자", cost = OBJ({scrap = 6, parts = 2}, _K[270]), desc = "무작위 장비 1개. 7번 안에 걸작 이상이 반드시 나온다"}, _K[312])}, _K[313])
_M.D.TECH = ARR({[0] = OBJ({id = "combo", name = "이어치기", how = "{atk} 연달아 누르기", tip = "마지막 타가 가장 세다. 가벼운 적은 이 한 방에 떠오르거나 날아간다. 중간에 멈추면 처음부터 다시 친다.", dr = OBJ({n = 2, foes = 1, say = "{atk} 끝까지 이어 눌러 마지막 타를 맞힌다"}, _K[314])}, _K[315]), OBJ({id = "lunge", name = "파고들기", how = "적이 조금 떨어져 있을 때 적 쪽으로 움직이며 {atk}", tip = "한 걸음쯤 떨어진 적에게는 저절로 파고들며 친다. 헛치는 일이 줄지만 무리 속으로 들어갈 수 있으니 조심하자."}, _K[316]), OBJ({id = "dodge", name = "완벽 회피와 반격", how = "적이 때리기 직전에 {dodge}", tip = "늦게 피할수록 좋다. 아슬아슬하게 피하면 시간이 느려지고 기력이 돌아온다. 바로 이어지는 첫 타는 반격이라 더 아프다.", dr = OBJ({n = 1, foes = 1, hit = 1, say = "적이 팔을 휘두르기 직전에 {dodge}"}, _K[317])}, _K[315]), OBJ({id = "upper", name = "띄우기", how = "{dodge} 직후 {atk}", tip = "회피하고 곧바로 치면 적을 올려 친다. 이어치기의 마지막 타로도 뜬다. 우두머리와 몸집이 큰 적은 뜨지 않는다.", dr = OBJ({n = 2, foes = 1, say = "{dodge} 누르고 곧바로 {atk}"}, _K[314])}, _K[315]), OBJ({id = "air", name = "공중 연속 공격", how = "적을 띄우고 {jump}, 공중에서 {atk} 연달아", tip = "공중에서 맞히는 동안 나도 적도 떠 있다. 마지막 타는 적을 바닥에 내리꽂는다.", dr = OBJ({n = 4, foes = 1, say = "띄운 다음 {jump}, 공중에서 {atk} 이어 누르기"}, _K[314])}, _K[315]), OBJ({id = "dive", name = "내려찍기", how = "공중에서 {down} 누른 채 {atk}", tip = "떨어지며 둘레의 적을 한꺼번에 때린다. 둘러싸였을 때 좋다. 내린 뒤에는 잠깐 굳는다.", dr = OBJ({n = 2, foes = 3, say = "{jump} 누르고, 공중에서 {down} + {atk}"}, _K[314])}, _K[315]), OBJ({id = "bowl", name = "부딪히기", how = "적이 늘어선 쪽이나 벽 쪽으로 이어치기 마지막 타", tip = "날아간 적은 다른 적이나 벽에 부딪혀 한 번 더 다친다. 부딪힌 적도 비틀거린다. 무거운 무기일수록 멀리 날아간다.", dr = OBJ({n = 2, foes = 3, line = 1, say = "적을 한쪽에 모으고 마지막 타로 날려 부딪힌다"}, _K[318])}, _K[315]), OBJ({id = "exe", name = "처형", how = "머리 위에 ‘처형’이 뜬 적에게 {atk}", tip = "많이 다친 적은 비틀거릴 때가 있다. 이때 치면 바로 끝난다. 다쳤으면 체력이 돌아오고, 멀쩡하면 탄약을 얻는다. 처형하는 동안에는 다치지 않는다.", dr = OBJ({n = 2, foes = 1, weak = 1, say = "때려서 ‘처형’이 뜨면 가까이서 {atk}"}, _K[319])}, _K[315]), OBJ({id = "sneak", name = "기습", how = "나를 못 본 적에게 먼저 {atk}", tip = "아직 눈치채지 못한 적은 첫 타가 훨씬 아프다. 총소리나 경보는 멀리 있는 적까지 깨운다."}, _K[316]), (OBJ({id = "open", name = "우두머리의 빈틈", how = "큰 공격을 피한 뒤 우두머리가 멈췄을 때 {atk}", tip = "우두머리는 평소에는 단단하다. 공격이 끝난 직후 푸른 숫자가 뜰 때 몰아쳐야 한다. 방에 있는 옛 물건을 쳐서 멈추게 할 수도 있다."}, _K[316]))}, 10)
if ((TYPEOF(G_module) ~= "undefined") and T(G_module.exports)) then
G_module.exports = _M.D
G_require("./grow.js")
else
root.GD = _M.D
end
return _M
