-- Addon/EncounterJournal/abilities_seed.lua - hand-seeded boss ability sections for every encounter the
-- retail DB2 extract carries none for, all three tiers in ONE overlay with ONE apply pass:
--   VANILLA  Classic dungeons + raids   (was the AbilitiesEra part of vanilla_data.lua)
--   TBC      the 8 Burning Crusade raids (was tbc_abilities.lua)
--   WOTLK    the WotLK raids + Pit of Saron (was wotlk_abilities.lua; FORCE replaces the DB2 Pit of Saron entries)
-- Merged into EJ.ej.DATA at load, only into encounters that still have no sections (plus the WotLK
-- FORCE set), so a future DB2 regen that ships real sections wins automatically. Must load AFTER
-- every *_data.lua. Schema per entry: TIER[encounterID] = { {title=, body=, flags=, spell=}, ... };
-- section ids are synthesised as encID*1000 + index (unique within the boss). The three seed
-- tables share no encounter id (Classic ids are cmangos npc ids, BC/WotLK ids are JournalEncounter ids).

local EJ = _G.EJ
EJ.ej = EJ.ej or {}

-- ===== VANILLA (was the AbilitiesEra part of vanilla_data.lua) =====

-- Hand-seeded VANILLA (Era 1.15) boss ability
-- sections for the instances retail's modern Encounter Journal never authored for the
-- Classic tier (every empty-section boss in Data.lua). Merged into EJ.ej.DATA at load by
-- encounter id WITHOUT editing the auto-generated Data.lua — same overlay mechanism as
-- PortraitOverrides.lua, so it survives a Data.lua re-gen. Must load AFTER Data.lua.
--
-- Why this exists (and why NOT from retail DB2): nearly every classic dungeon/raid that
-- lacks sections was REVAMPED in Cataclysm/MoP, so retail's modern EJ describes a different
-- roster (e.g. modern Shadowfang Keep = Ashbury/Godfrey/Walden, not Rethilgore/Arugal). The
-- raids (MC/BWL/AQ/Naxx/Onyxia) have no modern sections at all. Era versioning therefore
-- requires the VANILLA ability set, sourced from the live 1.15 data:
--   * which spells each boss casts  -> cmangos EventAI (creature_ai_scripts) / boss scripts
--   * each spell's school/dispel/mechanic/cast -> cmangos spell_template (== the 1.15 DBC)
--   * resolved tooltip values/durations -> Classic-Era Wowhead spell pages
-- Flag badges are DERIVED, not guessed: Magic(128)=dispel Magic, Curse(256)=dispel Curse,
-- Poison(512)=dispel Poison, Disease(1024)=dispel Disease, Enrage(2048)=self damage frenzy,
-- Interrupt(64)=has a real cast time and is silence-preventable, Healer(4)=heal, Tank(1),
-- Important(32)=summons/major mechanic. (Bit order per EncounterPage FLAG_ATLAS.)
--
-- Schema per entry: ABIL[encounterID] = { {title=, body=, flags=, spell=}, ... } — a flat
-- sibling list (top-level abilities). `spell` is the real vanilla spellID; the renderer
-- resolves its icon via GetSpellTexture at runtime (no baked FDID). Section ids are
-- synthesised as encID*1000 + index, unique within the boss.

local VANILLA = {
  -- Shadowfang Keep (instance 64) — vanilla roster
  -- Rethilgore
  [3914] = {
    { title = "Soul Drain", flags = 192, spell = 7295,
      body = "Rethilgore drains the soul from his current target, sapping their life and rooting them in place for 10 sec." },
  },
  -- Razorclaw the Butcher
  [3886] = {
    { title = "Butcher Drain", flags = 0, spell = 7486,
      body = "Razorclaw butchers his foes with savage strokes, draining their vitality to heal himself for a portion of the damage he deals." },
  },
  -- Baron Silverlaine
  [3887] = {
    { title = "Veil of Shadow", flags = 320, spell = 7068,
      body = "Baron Silverlaine shrouds a player in a veil of shadow, reducing all healing they receive by 75% for 15 sec." },
  },
  -- Commander Springvale
  [4278] = {
    { title = "Holy Light", flags = 68, spell = 1026,
      body = "Commander Springvale channels the Light to heal himself or a wounded ally for a large amount." },
    { title = "Hammer of Justice", flags = 128, spell = 5588,
      body = "Commander Springvale hammers his current target with the weight of justice, stunning them for 4 sec." },
  },
  -- Odo the Blindwatcher
  [4279] = {
    { title = "Howling Rage", flags = 2048, spell = 7481,
      body = "As Odo is wounded — at 75%, 50%, and 25% health — he flies into a howling rage, growing in size and increasing the damage he deals. The frenzy intensifies at each threshold." },
  },
  -- Fenrus the Devourer
  [4274] = {
    { title = "Toxic Saliva", flags = 512, spell = 7125,
      body = "Fenrus coats a player in toxic saliva, inflicting Nature damage every 6 sec for 2 min." },
  },
  -- Wolf Master Nandos
  [3927] = {
    { title = "Call of the Pack", flags = 32, spell = 7487,
      body = "Wolf Master Nandos summons his pack to his aid, calling forth Bleak Worgs, Slavering Worgs, and finally a Lupine Horror to overwhelm intruders." },
  },
  -- Archmage Arugal
  [4275] = {
    { title = "Void Bolt", flags = 64, spell = 7588,
      body = "Arugal hurls a bolt of void energy at his target, inflicting heavy Shadow damage." },
    { title = "Arugal's Curse", flags = 256, spell = 7621,
      body = "Arugal curses a player, transforming them into a Shadowfang Glutton under his control for 10 sec." },
    { title = "Thundershock", flags = 32, spell = 7803,
      body = "Arugal unleashes a shock of nature energy around himself, inflicting Nature damage, knocking back nearby players, and stunning them for 5 sec." },
    { title = "Shadow Port", flags = 0, spell = 0,
      body = "Throughout the encounter Arugal vanishes in a swirl of shadow and reappears at another vantage point in the chamber, repositioning before resuming his assault." },
  },

  -- Ragefire Chasm (instance 226)
  [11517] = { -- Oggleflint
    { title = "Cleave", flags = 0, spell = 15584,
      body = "Oggleflint swings his weapon in a wide arc, striking all enemies in front of him for additional Physical damage." },
  },
  [11520] = { -- Taragaman the Hungerer
    { title = "Fire Nova", flags = 0, spell = 11970,
      body = "Taragaman erupts in a nova of flame, inflicting Fire damage to all nearby enemies." },
    { title = "Uppercut", flags = 0, spell = 18072,
      body = "Taragaman delivers a brutal uppercut, inflicting heavy Physical damage and knocking his target back." },
  },
  [11518] = { -- Jergosh the Invoker
    { title = "Immolate", flags = 192, spell = 20800,
      body = "Jergosh engulfs an enemy in flame, inflicting Fire damage instantly and additional Fire damage over time." },
    { title = "Curse of Weakness", flags = 256, spell = 18267,
      body = "Jergosh curses his target with weakness, reducing the Physical damage they deal." },
  },
  [11519] = { -- Bazzalan
    { title = "Sinister Strike", flags = 0, spell = 14873,
      body = "Bazzalan lashes out with a sinister strike, inflicting additional Physical damage." },
    { title = "Poison", flags = 512, spell = 3616,
      body = "Bazzalan's blades are coated in poison, inflicting Nature damage over time to those he strikes." },
  },

  -- Blackfathom Deeps (instance 227)
  [4887] = { -- Ghamoo-ra
    { title = "Trample", flags = 0, spell = 5568,
      body = "Ghamoo-ra tramples the enemies around it, inflicting Physical damage to all nearby." },
  },
  [4831] = { -- Lady Sarevess
    { title = "Forked Lightning", flags = 64, spell = 8435,
      body = "Lady Sarevess hurls forked lightning, inflicting Nature damage to enemies in a cone before her." },
    { title = "Frost Nova", flags = 128, spell = 865,
      body = "Lady Sarevess blasts nearby enemies with frost, freezing them in place for a short time." },
    { title = "Slow", flags = 128, spell = 246,
      body = "Lady Sarevess slows an enemy, reducing their attack and movement speed." },
  },
  [6243] = { -- Gelihast
    { title = "Net", flags = 0, spell = 6533,
      body = "Gelihast ensnares an enemy in a net, rooting them in place and preventing escape." },
  },
  [4832] = { -- Twilight Lord Kelris
    { title = "Sleep", flags = 192, spell = 8399,
      body = "Twilight Lord Kelris lulls nearby enemies into a deep sleep, incapacitating them until they are awakened by damage." },
    { title = "Mind Blast", flags = 64, spell = 15587,
      body = "Kelris assaults a player's mind, inflicting Shadow damage." },
  },
  [4830] = { -- Old Serra'kis
    { title = "Leech Pulse", flags = 0, spell = 8434,
      body = "Old Serra'kis pulses with leeching energy, draining life from nearby enemies to heal itself." },
  },
  [4829] = { -- Aku'mai
    { title = "Poison Cloud", flags = 512, spell = 3815,
      body = "Aku'mai belches a cloud of poison, inflicting Nature damage over time to all enemies caught within it." },
    { title = "Frenzied Rage", flags = 2048, spell = 3490,
      body = "Aku'mai works itself into a frenzied rage, increasing its attack speed and the damage it deals." },
  },

  -- The Stockade (instance 238)
  [1696] = { -- Targorr the Dread
    { title = "Thrash", flags = 0, spell = 3391,
      body = "Targorr thrashes wildly, gaining additional melee attacks." },
    { title = "Enrage", flags = 2048, spell = 8599,
      body = "Upon falling below 30% health, Targorr flies into an enrage, dramatically increasing the damage he deals." },
  },
  [1666] = { -- Kam Deepfury
    { title = "Shield Slam", flags = 0, spell = 8242,
      body = "Kam Deepfury slams his shield into his target, inflicting Physical damage and stunning them briefly." },
  },
  [1717] = { -- Hamhock
    { title = "Chain Lightning", flags = 64, spell = 421,
      body = "Hamhock unleashes a bolt of lightning that arcs between nearby enemies, inflicting Nature damage." },
    { title = "Bloodlust", flags = 128, spell = 6742,
      body = "Hamhock works himself into a bloodlust, increasing his attack speed." },
  },
  [1716] = { -- Bazil Thredd
    { title = "Smoke Bomb", flags = 128, spell = 7964,
      body = "Bazil Thredd hurls a smoke bomb, stunning nearby enemies in a cloud of choking smoke." },
    { title = "Battle Shout", flags = 0, spell = 9128,
      body = "Bazil Thredd lets out a battle shout, increasing the attack power of nearby allies." },
  },
  [1663] = { -- Dextren Ward
    { title = "Strike", flags = 0, spell = 11976,
      body = "Dextren Ward delivers a powerful strike for additional Physical damage." },
    { title = "Intimidating Shout", flags = 32, spell = 19134,
      body = "Dextren Ward looses an intimidating shout, causing nearby players to flee in fear." },
  },

  -- Razorfen Kraul (instance 234)
  [6168] = { -- Roogug
    { title = "Lightning Bolt", flags = 64, spell = 9532,
      body = "Roogug hurls a bolt of lightning at its target, inflicting Nature damage." },
    { title = "Summon Earth Rumbler", flags = 32, spell = 8270,
      body = "Roogug summons an Earth Rumbler to fight at its side." },
  },
  [4424] = { -- Aggem Thorncurse
    { title = "Chain Heal", flags = 68, spell = 14900,
      body = "Aggem Thorncurse calls upon nature to heal himself and nearby allies, the healing energy leaping between targets." },
    { title = "Summon Boar Spirit", flags = 32, spell = 8286,
      body = "Aggem Thorncurse summons a Boar Spirit to aid him in battle." },
    { title = "Battle Shout", flags = 0, spell = 6192,
      body = "Aggem Thorncurse bolsters his allies with a battle shout, increasing their attack power." },
  },
  [4428] = { -- Death Speaker Jargba
    { title = "Dominate Mind", flags = 224, spell = 14515,
      body = "Death Speaker Jargba dominates a player's mind, taking control of them and turning them against their allies." },
    { title = "Shadow Bolt", flags = 64, spell = 9613,
      body = "Death Speaker Jargba hurls a bolt of shadow, inflicting Shadow damage." },
  },
  [4420] = { -- Overlord Ramtusk
    { title = "Thunderclap", flags = 128, spell = 15548,
      body = "Overlord Ramtusk slams the ground, inflicting Nature damage to nearby enemies and slowing their attack speed." },
    { title = "Battle Shout", flags = 0, spell = 9128,
      body = "Overlord Ramtusk rallies his warband with a battle shout, increasing their attack power." },
  },
  [4422] = { -- Agathelos the Raging
    { title = "Rushing Charge", flags = 0, spell = 8260,
      body = "Agathelos rushes a distant enemy, charging into them for Physical damage." },
    { title = "Rampage", flags = 0, spell = 8285,
      body = "Agathelos rampages, battering its target with a flurry of heavy Physical blows." },
    { title = "Enrage", flags = 2048, spell = 8269,
      body = "Agathelos works itself into an enrage, increasing the damage it deals." },
  },
  [4421] = { -- Charlga Razorflank
    { title = "Chain Bolt", flags = 64, spell = 8292,
      body = "Charlga unleashes a bolt of lightning that arcs between nearby enemies, inflicting Nature damage." },
    { title = "Renew", flags = 4, spell = 6077,
      body = "Charlga renews herself or a wounded ally, restoring health over time." },
    { title = "Mana Spike", flags = 0, spell = 8358,
      body = "When her mana runs low, Charlga unleashes a spike of energy at a player, inflicting Holy damage." },
  },

  -- Scarlet Monastery (instance 316) — EventAI-backed bosses (the scripted ones follow)
  [3983] = { -- Interrogator Vishas
    { title = "Immolate", flags = 128, spell = 8981,
      body = "Interrogator Vishas sears his victims with Immolate, engulfing them in flames that burn for Fire damage over time." },
  },
  [3974] = { -- Houndmaster Loksey
    { title = "Bloodlust", flags = 128, spell = 6742,
      body = "Houndmaster Loksey incites bloodlust in his hounds, increasing their attack speed." },
    { title = "Battle Shout", flags = 0, spell = 6192,
      body = "Houndmaster Loksey urges on his pack with a battle shout, increasing their attack power." },
  },
  [4542] = { -- High Inquisitor Fairbanks
    { title = "Curse of Blood", flags = 320, spell = 8282,
      body = "Fairbanks curses a player's blood, increasing the Physical damage they take." },
    { title = "Sleep", flags = 192, spell = 8399,
      body = "Fairbanks lulls an enemy into a deep sleep, incapacitating them until they take damage." },
    { title = "Fear", flags = 192, spell = 12096,
      body = "Fairbanks strikes terror into nearby players, causing them to flee in fear." },
    { title = "Heal", flags = 68, spell = 12039,
      body = "Below 30% health, Fairbanks channels a powerful heal to restore his own health." },
    { title = "Power Word: Shield", flags = 0, spell = 11647,
      body = "Below 25% health, Fairbanks shields himself with the Light, absorbing a portion of incoming damage." },
  },
  [4543] = { -- Bloodmage Thalnos
    { title = "Shadow Bolt Volley", flags = 64, spell = 15245,
      body = "Bloodmage Thalnos unleashes a volley of shadow bolts, striking all nearby enemies for Shadow damage." },
    { title = "Flame Spike", flags = 64, spell = 8814,
      body = "Bloodmage Thalnos conjures a spike of flame, scorching all enemies caught in the area for Fire damage." },
  },
  [6487] = { -- Arcanist Doan
    { title = "Detonation", flags = 48, spell = 9435,
      body = "Surrounding himself with an arcane bubble, Arcanist Doan channels a massive detonation that erupts across the entire chamber, inflicting heavy Arcane damage to everyone. Take cover behind the pillars to survive it." },
    { title = "Polymorph", flags = 192, spell = 13323,
      body = "Arcanist Doan polymorphs a player into a harmless creature, removing them from the fight until the effect is broken." },
    { title = "Silence", flags = 192, spell = 8988,
      body = "Arcanist Doan silences nearby spellcasters, preventing them from casting for several seconds." },
    { title = "Arcane Explosion", flags = 128, spell = 9433,
      body = "Arcanist Doan releases a burst of arcane energy, inflicting Arcane damage to all nearby enemies." },
  },
  [3975] = { -- Herod
    { title = "Whirlwind", flags = 0, spell = 8989,
      body = "Herod spins in a deadly whirlwind, striking all nearby enemies for heavy Physical damage." },
    { title = "Rushing Charge", flags = 0, spell = 8260,
      body = "Herod charges a distant target, closing the gap and striking them for Physical damage." },
    { title = "Cleave", flags = 0, spell = 15496,
      body = "Herod cleaves all enemies in front of him for heavy Physical damage." },
    { title = "Frenzy", flags = 2048, spell = 8269,
      body = "Bloodied, Herod flies into a frenzy, dramatically increasing his attack speed." },
  },
  [3976] = { -- Scarlet Commander Mograine
    { title = "Crusader Strike", flags = 0, spell = 14518,
      body = "Mograine smites his target with a powerful Crusader Strike, inflicting heavy Holy and Physical damage." },
    { title = "Hammer of Justice", flags = 128, spell = 5589,
      body = "Mograine hammers his target with the weight of justice, stunning them for a short time." },
  },
  [3977] = { -- High Inquisitor Whitemane
    { title = "Scarlet Resurrection", flags = 32, spell = 9232,
      body = "When Scarlet Commander Mograine falls, Whitemane resurrects him, restoring her commander to the fight to renew his assault." },
    { title = "Deep Sleep", flags = 32, spell = 9256,
      body = "Whitemane casts the entire party into a deep sleep, incapacitating them while she revives her fallen commander." },
    { title = "Heal", flags = 68, spell = 12039,
      body = "Whitemane channels a powerful heal, restoring health to herself or to Mograine." },
    { title = "Holy Smite", flags = 64, spell = 9481,
      body = "Whitemane smites an enemy with the power of the Light, inflicting Holy damage." },
  },

  -- Razorfen Downs (instance 233)
  [7355] = { -- Tuten'kash
    { title = "Curse of Tuten'kash", flags = 256, spell = 12255,
      body = "Tuten'kash curses a player, reducing the healing they receive." },
    { title = "Web Spray", flags = 0, spell = 12252,
      body = "Tuten'kash sprays webbing over nearby enemies, rooting them in place." },
    { title = "Virulent Poison", flags = 512, spell = 12254,
      body = "Tuten'kash's bite carries a virulent poison, inflicting Nature damage over time." },
  },
  [7357] = { -- Mordresh Fire Eye
    { title = "Fireball", flags = 64, spell = 12466,
      body = "Mordresh hurls a fireball at his target, inflicting Fire damage." },
    { title = "Fire Nova", flags = 0, spell = 12470,
      body = "Mordresh erupts in a nova of fire, inflicting Fire damage to all nearby enemies." },
  },
  [8567] = { -- Glutton
    { title = "Disease Cloud", flags = 0, spell = 12627,
      body = "Glutton exudes a cloud of disease, inflicting Nature damage to nearby enemies over time." },
    { title = "Thrash", flags = 0, spell = 8876,
      body = "Glutton thrashes, gaining additional melee attacks." },
    { title = "Frenzy", flags = 2048, spell = 12795,
      body = "Below 15% health, Glutton flies into a frenzy, attacking with greatly increased speed." },
  },
  [7356] = { -- Plaguemaw the Rotting
    { title = "Putrid Stench", flags = 1024, spell = 12946,
      body = "Plaguemaw emits a putrid stench, weakening nearby enemies with rotting disease." },
    { title = "Withered Touch", flags = 0, spell = 12947,
      body = "Plaguemaw's touch withers its victims, draining their mana." },
  },
  [7354] = { -- Ragglesnout
    { title = "Dominate Mind", flags = 224, spell = 7645,
      body = "Ragglesnout dominates a player's mind, controlling them for a time." },
    { title = "Shadow Bolt", flags = 64, spell = 12471,
      body = "Ragglesnout hurls a bolt of shadow, inflicting Shadow damage." },
    { title = "Shadow Word: Pain", flags = 128, spell = 11639,
      body = "Ragglesnout afflicts a player with searing pain, inflicting Shadow damage over time." },
    { title = "Heal", flags = 68, spell = 12039,
      body = "Ragglesnout channels a heal to mend its own wounds or those of an ally." },
  },
  [7358] = { -- Amnennar the Coldbringer
    { title = "Amnennar's Wrath", flags = 0, spell = 13009,
      body = "Amnennar unleashes his wrath upon an enemy, inflicting Frost damage." },
    { title = "Summon Frost Spectres", flags = 32, spell = 12642,
      body = "At 66% health, Amnennar summons a pair of Frost Spectres to assail his foes." },
    { title = "Frost Armor", flags = 0, spell = 12556,
      body = "Amnennar wreathes himself in frost armor, chilling and slowing those who strike him in melee." },
  },

  -- Molten Core (instance 409) — raid
  [12118] = { -- Lucifron
    { title = "Impending Doom", flags = 128, spell = 19702,
      body = "Lucifron places a doom upon a player that erupts after a few seconds, inflicting heavy Shadow damage." },
    { title = "Lucifron's Curse", flags = 256, spell = 19703,
      body = "Lucifron curses the raid, greatly increasing the mana cost of their spells and abilities." },
    { title = "Shadow Shock", flags = 0, spell = 20603,
      body = "Lucifron blasts nearby enemies with shadow energy, inflicting Shadow damage." },
  },
  [11982] = { -- Magmadar
    { title = "Frenzy", flags = 2048, spell = 19451,
      body = "Magmadar works itself into a frenzy, greatly increasing its attack speed. The frenzy can be soothed by a hunter's Tranquilizing Shot." },
    { title = "Panic", flags = 128, spell = 19408,
      body = "Magmadar lets out a terrifying roar, causing nearby players to flee in fear across the molten floor." },
    { title = "Lava Bomb", flags = 32, spell = 19411,
      body = "Magmadar hurls a lava bomb at a distant player, creating a pool of fire that inflicts heavy Fire damage to any who stand in it." },
    { title = "Magma Spit", flags = 0, spell = 19449,
      body = "Magmadar spits molten rock at its enemies, inflicting Fire damage." },
  },
  [12259] = { -- Gehennas
    { title = "Gehennas' Curse", flags = 256, spell = 19716,
      body = "Gehennas curses the raid, reducing all healing they receive by 75%." },
    { title = "Rain of Fire", flags = 0, spell = 19717,
      body = "Gehennas calls down a rain of fire, inflicting Fire damage over time to all enemies in the area." },
    { title = "Shadow Bolt", flags = 64, spell = 19728,
      body = "Gehennas hurls a bolt of shadow at his target, inflicting heavy Shadow damage." },
  },
  [12057] = { -- Garr
    { title = "Antimagic Pulse", flags = 32, spell = 19492,
      body = "Garr emits an antimagic pulse, dispelling beneficial magic effects from nearby players." },
    { title = "Magma Shackles", flags = 128, spell = 19496,
      body = "Garr shackles nearby players with magma, sharply reducing their movement speed." },
  },
  [12264] = { -- Shazzrah
    { title = "Shazzrah's Curse", flags = 256, spell = 19713,
      body = "Shazzrah curses a player, increasing the magic damage they take." },
    { title = "Gate of Shazzrah", flags = 32, spell = 23138,
      body = "Shazzrah blinks to a random player, resetting his threat and teleporting into the midst of the raid." },
    { title = "Counterspell", flags = 32, spell = 2139,
      body = "Shazzrah counters an enemy's spell, locking that school of magic for several seconds." },
    { title = "Arcane Explosion", flags = 128, spell = 19712,
      body = "Shazzrah releases a burst of arcane energy, inflicting heavy Arcane damage to all nearby enemies." },
    { title = "Deaden Magic", flags = 0, spell = 19714,
      body = "Shazzrah shields himself, reducing the magic damage he takes." },
  },
  [12056] = { -- Baron Geddon
    { title = "Living Bomb", flags = 48, spell = 20475,
      body = "Baron Geddon turns a player into a living bomb. After several seconds they detonate, inflicting heavy Fire damage to everyone nearby and knocking them back. Move away from the raid before exploding." },
    { title = "Inferno", flags = 32, spell = 19695,
      body = "Baron Geddon erupts in an inferno, pulsing escalating Fire damage to all nearby players over several seconds." },
    { title = "Ignite Mana", flags = 128, spell = 19659,
      body = "Baron Geddon ignites a player's mana, draining it and inflicting Fire damage as it burns away." },
    { title = "Armageddon", flags = 16, spell = 20478,
      body = "Upon nearing death, Baron Geddon unleashes Armageddon, devastating the entire raid with catastrophic Fire damage." },
  },
  [12098] = { -- Sulfuron Harbinger
    { title = "Hand of Ragnaros", flags = 32, spell = 19780,
      body = "Sulfuron slams the ground with the Hand of Ragnaros, inflicting Fire damage to nearby players and knocking them back." },
    { title = "Inspire", flags = 32, spell = 19779,
      body = "Sulfuron inspires his Flamewaker Priests, increasing their attack and casting speed." },
    { title = "Demoralizing Shout", flags = 0, spell = 19778,
      body = "Sulfuron lets out a demoralizing shout, reducing the attack power of nearby enemies." },
    { title = "Knockdown", flags = 0, spell = 16790,
      body = "Sulfuron knocks down his target, stunning them briefly." },
  },
  [11988] = { -- Golemagg the Incinerator
    { title = "Magma Splash", flags = 1, spell = 13879,
      body = "Golemagg's blows splash molten rock on his target, a stacking debuff that increases the Fire damage they take." },
    { title = "Earthquake", flags = 32, spell = 19798,
      body = "Golemagg stomps the ground, inflicting Physical damage to all nearby players and briefly stunning them." },
    { title = "Pyroblast", flags = 0, spell = 20228,
      body = "Golemagg hurls a massive pyroblast at a distant enemy, inflicting heavy Fire damage." },
  },
  [12018] = { -- Majordomo Executus
    { title = "Magic Reflection", flags = 32, spell = 20619,
      body = "Majordomo Executus shields himself and his guards, reflecting harmful magic back at its caster. Stop casting until it fades." },
    { title = "Damage Shield", flags = 1, spell = 21075,
      body = "Majordomo Executus surrounds himself with a damage shield, reflecting a portion of melee damage back at attackers." },
    { title = "Blast Wave", flags = 0, spell = 20229,
      body = "Majordomo Executus unleashes a blast wave of fire, inflicting Fire damage to nearby players and slowing them." },
  },
  [11502] = { -- Ragnaros
    { title = "Wrath of Ragnaros", flags = 32, spell = 20566,
      body = "Ragnaros strikes a player with his wrath, inflicting Fire damage and hurling them back with tremendous force." },
    { title = "Hand of Ragnaros", flags = 32, spell = 19780,
      body = "Ragnaros slams the molten ground, inflicting Fire damage to all nearby players and knocking them back." },
    { title = "Lava Burst", flags = 32, spell = 21158,
      body = "Ragnaros causes bursts of lava to erupt from the Firelands, inflicting heavy Fire damage to any player caught above them." },
    { title = "Elemental Fire", flags = 0, spell = 20564,
      body = "Ragnaros sears his target with elemental fire, inflicting Fire damage over time." },
    { title = "Sons of Flame", flags = 32, spell = 21108,
      body = "At intervals Ragnaros submerges into the Firelands and summons his Sons of Flame to assail the raid before re-emerging." },
  },

  -- Blackwing Lair (instance 469) — raid
  [12435] = { -- Razorgore the Untamed
    { title = "Conflagration", flags = 32, spell = 23023,
      body = "Razorgore conflagrates a player, inflicting Fire damage over time and causing them to flee in confusion." },
    { title = "Fireball Volley", flags = 0, spell = 22425,
      body = "Razorgore unleashes a volley of fireballs, striking multiple enemies for Fire damage." },
    { title = "Intimidating Roar", flags = 32, spell = 16508,
      body = "Razorgore looses an intimidating roar, causing nearby players to flee in fear." },
    { title = "Cleave", flags = 0, spell = 22540,
      body = "Razorgore cleaves all enemies in front of him for heavy Physical damage." },
  },
  [13020] = { -- Vaelastrasz the Corrupt
    { title = "Essence of the Red", flags = 32, spell = 23513,
      body = "Vaelastrasz grants the raid the Essence of the Red, flooding them with mana, rage, and energy so they may burn him down before his Burning Adrenaline consumes everyone." },
    { title = "Burning Adrenaline", flags = 48, spell = 23620,
      body = "Vaelastrasz afflicts a player with burning adrenaline; their casts become instant, but they build toward a fatal explosion that inflicts massive Fire damage to all nearby. The current tank is afflicted periodically and cannot survive it." },
    { title = "Flame Breath", flags = 0, spell = 23461,
      body = "Vaelastrasz breathes a cone of fire, inflicting heavy Fire damage to all enemies in front of him." },
    { title = "Cleave", flags = 0, spell = 22540,
      body = "Vaelastrasz cleaves all enemies before him for heavy Physical damage." },
    { title = "Tail Sweep", flags = 0, spell = 15847,
      body = "Vaelastrasz sweeps his tail, inflicting Physical damage and knocking back enemies behind him." },
  },
  [12017] = { -- Broodlord Lashlayer
    { title = "Mortal Strike", flags = 1, spell = 24573,
      body = "Broodlord Lashlayer delivers a mortal strike, inflicting heavy Physical damage and reducing the healing his target receives." },
    { title = "Knock Away", flags = 1, spell = 25778,
      body = "Broodlord Lashlayer knocks his target away, inflicting Physical damage and sharply reducing their threat." },
    { title = "Blast Wave", flags = 0, spell = 23331,
      body = "Broodlord Lashlayer unleashes a blast wave of fire, inflicting Fire damage to nearby players and knocking them back." },
    { title = "Cleave", flags = 0, spell = 22540,
      body = "Broodlord Lashlayer cleaves all enemies in front of him for heavy Physical damage." },
  },
  [11983] = { -- Firemaw
    { title = "Shadow Flame", flags = 32, spell = 22539,
      body = "Firemaw breathes shadowflame in a wide cone, inflicting catastrophic Shadow damage and leaving victims vulnerable." },
    { title = "Flame Buffet", flags = 32, spell = 23341,
      body = "Firemaw buffets enemies in front of him with flame, a stacking debuff that increases the Fire damage they take until they break line of sight." },
    { title = "Wing Buffet", flags = 1, spell = 23339,
      body = "Firemaw buffets the area before him with his wings, inflicting Physical damage, knocking players back and reducing their threat." },
  },
  [14601] = { -- Ebonroc
    { title = "Shadow of Ebonroc", flags = 33, spell = 23340,
      body = "Ebonroc curses his target with his shadow, healing himself whenever he strikes them. The afflicted tank must be swapped out until the debuff fades." },
    { title = "Shadow Flame", flags = 32, spell = 22539,
      body = "Ebonroc breathes shadowflame in a wide cone, inflicting catastrophic Shadow damage and leaving victims vulnerable." },
    { title = "Wing Buffet", flags = 1, spell = 23339,
      body = "Ebonroc buffets the area before him with his wings, inflicting Physical damage, knocking players back and reducing their threat." },
  },
  [11981] = { -- Flamegor
    { title = "Frenzy", flags = 2048, spell = 23342,
      body = "Flamegor periodically enters a frenzy, increasing his attack speed. It can be soothed by a hunter's Tranquilizing Shot." },
    { title = "Shadow Flame", flags = 32, spell = 22539,
      body = "Flamegor breathes shadowflame in a wide cone, inflicting catastrophic Shadow damage and leaving victims vulnerable." },
    { title = "Wing Buffet", flags = 1, spell = 23339,
      body = "Flamegor buffets the area before him with his wings, inflicting Physical damage, knocking players back and reducing their threat." },
  },
  [14020] = { -- Chromaggus
    { title = "Brood Affliction", flags = 32, spell = 23153,
      body = "Chromaggus afflicts the raid with Brood Afflictions of five colors. A player carrying all five mutates into a Chromatic Drakonid, so afflictions must be grouped and cleansed carefully." },
    { title = "Time Lapse", flags = 32, spell = 23310,
      body = "Chromaggus's time-lapse breath inflicts Arcane damage and warps time around its victims, sharply reducing their threat." },
    { title = "Incinerate", flags = 0, spell = 23308,
      body = "Chromaggus exhales a torrent of fire, inflicting heavy Fire damage to all enemies before him." },
    { title = "Corrosive Acid", flags = 0, spell = 23313,
      body = "Chromaggus breathes corrosive acid, inflicting Nature damage over time and reducing the armor of those it strikes." },
    { title = "Frenzy", flags = 2048, spell = 23128,
      body = "Chromaggus flies into a frenzy, increasing his attack speed. It can be soothed by a hunter's Tranquilizing Shot." },
  },
  [11583] = { -- Nefarian
    { title = "Shadow Flame", flags = 32, spell = 22539,
      body = "Nefarian breathes shadowflame, inflicting catastrophic Shadow damage to all enemies in a wide arc before him." },
    { title = "Class Calls", flags = 32, spell = 0,
      body = "Throughout the final phase Nefarian shouts mocking commands at specific classes — turning warriors berserk, banishing hunters' ranged weapons, polymorphing the raid's mages, and more — each disrupting that class for several seconds." },
    { title = "Bellowing Roar", flags = 32, spell = 22686,
      body = "Nefarian lets out a bellowing roar, causing the entire raid to flee in fear." },
    { title = "Tail Lash", flags = 0, spell = 23364,
      body = "Nefarian lashes his tail, inflicting Physical damage and stunning enemies standing behind him." },
    { title = "Cleave", flags = 0, spell = 22540,
      body = "Nefarian cleaves all enemies in front of him for heavy Physical damage." },
  },

  -- Onyxia's Lair (instance 249) — raid
  [10184] = { -- Onyxia
    { title = "Deep Breath", flags = 16, spell = 17086,
      body = "Onyxia inhales deeply and exhales a wall of fire across the length of the cavern, inflicting catastrophic Fire damage to any caught in its path." },
    { title = "Flame Breath", flags = 0, spell = 18435,
      body = "Onyxia breathes a cone of fire before her, inflicting heavy Fire damage to all enemies caught in it." },
    { title = "Bellowing Roar", flags = 32, spell = 18431,
      body = "In her final phase, Onyxia repeatedly lets out a bellowing roar, causing the entire raid to flee in fear." },
    { title = "Fireball", flags = 0, spell = 18392,
      body = "While airborne, Onyxia hurls fireballs at random players, inflicting heavy Fire damage." },
    { title = "Wing Buffet", flags = 1, spell = 18500,
      body = "Onyxia buffets the area in front of her with her wings, inflicting Physical damage, knocking players back and reducing their threat." },
    { title = "Tail Sweep", flags = 0, spell = 0,
      body = "Onyxia sweeps her tail, hurling players standing behind her across the cavern." },
    { title = "Onyxian Whelps", flags = 32, spell = 0,
      body = "During her air phase, Onyxia summons waves of Onyxian Whelps from the eggs at the cavern's edges to swarm the raid." },
  },

  -- Ruins of Ahn'Qiraj (instance 509) — 20-player raid
  [15348] = { -- Kurinnaxx
    { title = "Mortal Wound", flags = 1, spell = 25646,
      body = "Kurinnaxx's strikes inflict Mortal Wounds, a stacking debuff that reduces the healing his target receives." },
    { title = "Sand Trap", flags = 32, spell = 25648,
      body = "Kurinnaxx conjures sand traps beneath the raid that erupt when disturbed, inflicting heavy Nature damage and hurling players into the air." },
    { title = "Enrage", flags = 2048, spell = 0,
      body = "Over the course of the fight Kurinnaxx steadily enrages, increasing the damage he deals — he must be slain before it becomes lethal." },
  },
  [15341] = { -- General Rajaxx
    { title = "Summon the Army", flags = 32, spell = 0,
      body = "Rajaxx commands wave after wave of the Qiraji army, each led by a captain, to assault the raid before he himself enters the fray." },
    { title = "Thundercrack", flags = 128, spell = 8150,
      body = "Rajaxx unleashes a thundercrack, inflicting Nature damage and stunning all nearby players." },
    { title = "Thunderclap", flags = 128, spell = 8078,
      body = "Rajaxx slams the ground, inflicting Nature damage to nearby players and slowing their attack speed." },
  },
  [15340] = { -- Moam
    { title = "Drain Mana", flags = 32, spell = 25671,
      body = "Moam drains the mana from the raid's casters, converting it into arcane energy that builds toward a devastating release." },
    { title = "Arcane Eruption", flags = 32, spell = 25672,
      body = "Once charged with stolen mana, Moam erupts with arcane energy, inflicting heavy Arcane damage to the entire raid." },
    { title = "Summon Mana Fiends", flags = 32, spell = 0,
      body = "Moam summons Mana Fiends to drain the raid and turns to stone to recharge once fully energized." },
  },
  [15370] = { -- Buru the Gorger
    { title = "Full Speed", flags = 32, spell = 1557,
      body = "Buru fixates on a single player and pursues them at full speed, ignoring all others. The raid must kite him among his eggs." },
    { title = "Egg Explosion", flags = 32, spell = 0,
      body = "Buru takes greatly reduced damage until his eggs are destroyed. Each egg explodes violently when broken, weakening Buru but harming the raid." },
    { title = "Creeping Plague", flags = 0, spell = 20512,
      body = "Once his eggs are gone, Buru afflicts the raid with a creeping plague, inflicting escalating Nature damage over time." },
  },
  [15369] = { -- Ayamiss the Hunter
    { title = "Paralyze", flags = 32, spell = 25725,
      body = "Ayamiss paralyzes a random player and levitates them to the sacrificial altar, where her swarmers feed on them unless the raid intervenes." },
    { title = "Stinger Spray", flags = 0, spell = 25749,
      body = "Ayamiss sprays a volley of stingers, inflicting Nature damage to players in front of her." },
    { title = "Poison Stinger", flags = 0, spell = 25748,
      body = "While airborne, Ayamiss looses a poison stinger at a distant player, inflicting heavy Nature damage." },
  },
  [15339] = { -- Ossirian the Unscarred
    { title = "Strength of Ossirian", flags = 2048, spell = 25176,
      body = "Ossirian gains a stacking buff that steadily increases his damage. It can only be stripped by luring him onto one of the Crystals scattered around the arena." },
    { title = "Sand Storm", flags = 32, spell = 10134,
      body = "Tornadoes of sand sweep across the arena, hurling any player they touch high into the air." },
    { title = "Supreme Mode", flags = 16, spell = 0,
      body = "If Ossirian is not weakened at a crystal in time, he enters Supreme Mode and devastates the raid with overwhelming force." },
  },

  -- Temple of Ahn'Qiraj (instance 531) — 40-player raid
  [15263] = { -- The Prophet Skeram
    { title = "True Fulfillment", flags = 32, spell = 785,
      body = "Skeram seizes control of a player's mind, turning them against the raid for a time." },
    { title = "Arcane Explosion", flags = 128, spell = 26192,
      body = "Skeram releases a burst of arcane energy, inflicting heavy Arcane damage to all nearby players." },
    { title = "Earth Shock", flags = 0, spell = 26194,
      body = "Skeram blasts a player with Earth Shock, inflicting Nature damage and interrupting their spellcasting." },
    { title = "Mirror Image", flags = 32, spell = 0,
      body = "At intervals Skeram splits into illusory copies of himself, each able to cast his spells. The images must be cut down to find the true Prophet." },
  },
  [15511] = { -- Silithid Royalty (Kri, Vem, Princess Yauj)
    { title = "Lord Kri: Toxic Volley", flags = 512, spell = 25812,
      body = "Lord Kri looses a volley of toxic spines, inflicting Nature damage and poisoning the raid." },
    { title = "Lord Kri: Poison Cloud", flags = 512, spell = 0,
      body = "When Lord Kri dies, his corpse bursts into a lingering cloud of poison that inflicts heavy Nature damage to any who linger in it." },
    { title = "Vem: Charge & Knock Away", flags = 0, spell = 25778,
      body = "Vem charges across the room and knocks his target away, constantly closing and resetting distance." },
    { title = "Vem's Fury", flags = 2048, spell = 0,
      body = "Should Vem fall before his siblings, Princess Yauj and Lord Kri fly into an enrage for the rest of the fight — Vem must be slain last." },
    { title = "Princess Yauj: Heal", flags = 68, spell = 0,
      body = "Princess Yauj channels powerful heals on her brothers, undoing the raid's progress unless interrupted." },
    { title = "Princess Yauj: Fear", flags = 128, spell = 0,
      body = "Princess Yauj terrifies nearby players, causing them to flee, and summons Yauj Brood on her death." },
  },
  [15516] = { -- Battleguard Sartura
    { title = "Whirlwind", flags = 0, spell = 26083,
      body = "Sartura spins in a relentless whirlwind, inflicting heavy Physical damage to all nearby players while moving unpredictably." },
    { title = "Sundering Cleave", flags = 0, spell = 25174,
      body = "Sartura cleaves all enemies before her, inflicting heavy Physical damage." },
    { title = "Enrage", flags = 2048, spell = 28747,
      body = "Sartura enrages, increasing her attack speed and the damage she deals." },
    { title = "Royal Guards", flags = 32, spell = 0,
      body = "Sartura fights alongside her Royal Guards, who also whirlwind and must be controlled by the raid." },
  },
  [15510] = { -- Fankriss the Unyielding
    { title = "Mortal Wound", flags = 1, spell = 28467,
      body = "Fankriss's strikes inflict Mortal Wounds, a stacking debuff that reduces the healing his target receives." },
    { title = "Entangle", flags = 32, spell = 720,
      body = "Fankriss entangles a random player in webbing, rooting them in place and spawning a Spawn of Fankriss to attack them." },
    { title = "Summon Spawns", flags = 32, spell = 0,
      body = "Fankriss teleports players into his brood and summons Spawns of Fankriss and Vekniss Hatchlings to overwhelm the raid." },
  },
  [15299] = { -- Viscidus
    { title = "Frost Vulnerability", flags = 32, spell = 0,
      body = "Viscidus is vulnerable to Frost. Enough Frost damage slows and then freezes him solid, after which a flurry of melee blows shatters him into Glob oozes." },
    { title = "Poison Bolt Volley", flags = 512, spell = 25991,
      body = "Viscidus hurls a volley of poison bolts, inflicting Nature damage to the raid." },
    { title = "Toxin", flags = 0, spell = 26575,
      body = "Viscidus poisons his attackers with a virulent toxin, inflicting Nature damage over time." },
  },
  [15509] = { -- Princess Huhuran
    { title = "Frenzy", flags = 2048, spell = 23128,
      body = "Huhuran periodically enters a frenzy, increasing her attack and casting speed. It can be soothed by a hunter's Tranquilizing Shot." },
    { title = "Berserk", flags = 2048, spell = 26068,
      body = "Below 30% health, Huhuran goes berserk, unleashing relentless torrents of poison on the entire raid until she falls." },
    { title = "Noxious Poison", flags = 512, spell = 26053,
      body = "Huhuran sprays a noxious poison, inflicting Nature damage over time to those it strikes." },
    { title = "Wyvern Sting", flags = 512, spell = 19386,
      body = "Huhuran stings a player, sending them into a poisoned slumber until the venom runs its course." },
  },
  [15276] = { -- The Twin Emperors (Vek'lor & Vek'nilash)
    { title = "Twin Teleport & Heal", flags = 32, spell = 0,
      body = "The emperors swap positions every thirty seconds and heal one another to full whenever they stand close together — they must be tanked far apart and brought low at the same time." },
    { title = "Vek'lor: Shadow Bolt", flags = 64, spell = 26006,
      body = "Emperor Vek'lor hurls heavy Shadow Bolts at the raid from range." },
    { title = "Vek'lor: Arcane Burst", flags = 128, spell = 568,
      body = "When struck in melee, Emperor Vek'lor releases an Arcane Burst, inflicting heavy Arcane damage and knocking nearby players back — he must be fought at range." },
    { title = "Vek'lor: Blizzard", flags = 0, spell = 26607,
      body = "Emperor Vek'lor conjures a blizzard, inflicting Frost damage over a wide area." },
    { title = "Vek'nilash: Unbalancing Strike", flags = 0, spell = 26613,
      body = "Emperor Vek'nilash delivers an unbalancing strike, inflicting heavy Physical damage and reducing his target's defense." },
    { title = "Vek'nilash: Uppercut", flags = 0, spell = 10966,
      body = "Emperor Vek'nilash launches his target into the air with a mighty uppercut." },
  },
  [15517] = { -- Ouro
    { title = "Sand Blast", flags = 32, spell = 26102,
      body = "Ouro unleashes a sand blast, inflicting massive Nature damage to players in front of him." },
    { title = "Ground Rupture", flags = 0, spell = 26100,
      body = "When Ouro erupts from the sand, the ground ruptures beneath the raid, inflicting Physical damage and knocking players back." },
    { title = "Submerge & Summon", flags = 32, spell = 0,
      body = "Ouro periodically burrows beneath the sand, summoning Dirt Mounds and Ouro Scarabs before erupting back to the surface." },
    { title = "Enrage", flags = 2048, spell = 0,
      body = "If the fight runs long, Ouro enrages, vastly increasing the damage he deals." },
  },
  [15727] = { -- C'Thun
    { title = "Dark Glare", flags = 16, spell = 26029,
      body = "In its eye phase, C'Thun's great eye unleashes a rotating Dark Glare — a sweeping beam that instantly kills anything it touches. Take cover behind the chamber's pillars." },
    { title = "Eye Beam", flags = 0, spell = 26134,
      body = "C'Thun's eye fires green beams that chain between nearby players, inflicting Nature damage." },
    { title = "Flesh Tentacles & Stomach", flags = 32, spell = 0,
      body = "In its body phase, C'Thun swallows players whole into its stomach, where two Flesh Tentacles must be destroyed to leave C'Thun vulnerable. Giant Claw and Eye Tentacles erupt from the body throughout." },
    { title = "Digestive Acid", flags = 0, spell = 26476,
      body = "Players swallowed into C'Thun's stomach are bathed in digestive acid, taking steady Nature damage until they escape." },
  },

  -- Zul'Gurub (instance 309) — 20-player raid
  [14507] = { -- High Priest Venoxis
    { title = "Holy Fire", flags = 192, spell = 15261,
      body = "Venoxis engulfs an enemy in holy fire, inflicting Holy damage instantly and additional Holy damage over time." },
    { title = "Holy Nova", flags = 0, spell = 15237,
      body = "Venoxis releases a burst of holy energy, inflicting Holy damage to all nearby enemies." },
    { title = "Renew", flags = 4, spell = 139,
      body = "Venoxis renews himself, restoring health over time." },
    { title = "Venom Spit", flags = 512, spell = 23849,
      body = "At low health Venoxis transforms into a great cobra, spitting venom that inflicts Nature damage over time and poisoning the raid." },
  },
  [14517] = { -- High Priestess Jeklik
    { title = "Sonic Burst", flags = 128, spell = 23918,
      body = "In bat form, Jeklik looses a sonic burst, inflicting heavy Physical damage and silencing those it strikes." },
    { title = "Charge", flags = 0, spell = 100,
      body = "Jeklik charges a distant player, closing the gap and stunning them briefly." },
    { title = "Psychic Scream", flags = 32, spell = 8122,
      body = "In troll form, Jeklik unleashes a psychic scream, causing nearby players to flee in fear." },
    { title = "Great Heal", flags = 68, spell = 23954,
      body = "Jeklik channels a powerful heal to restore her own health. Interrupt it to keep the pressure on." },
    { title = "Bat Swarm", flags = 32, spell = 0,
      body = "Jeklik summons swarms of Frenzied Bats to harry the raid throughout the fight." },
  },
  [14510] = { -- High Priestess Mar'li
    { title = "Poison Bolt Volley", flags = 512, spell = 24099,
      body = "Mar'li hurls a volley of poison bolts, inflicting Nature damage to the raid." },
    { title = "Spawn of Mar'li", flags = 32, spell = 0,
      body = "Mar'li transforms into a great spider and births swarms of Spawn of Mar'li that hatch and grow into deadly broodlings." },
    { title = "Charge", flags = 0, spell = 100,
      body = "Mar'li charges a distant player, closing the gap and stunning them." },
    { title = "Enrage", flags = 2048, spell = 0,
      body = "As she nears death Mar'li enrages, increasing her attack speed and the damage she deals." },
  },
  [11382] = { -- Bloodlord Mandokir
    { title = "Threatening Gaze", flags = 32, spell = 24314,
      body = "Mandokir fixes a player with a threatening gaze. If they move or act while watched, he charges and strikes them down — stand still until it passes." },
    { title = "Bloodlord's Rage", flags = 2048, spell = 0,
      body = "Each player Mandokir slays empowers him, increasing his size and the damage he deals for the rest of the fight." },
    { title = "Charge", flags = 0, spell = 100,
      body = "Mandokir charges a distant player, closing the gap and striking them for Physical damage." },
    { title = "Whirlwind", flags = 0, spell = 1680,
      body = "Mandokir spins in a whirlwind, inflicting Physical damage to all nearby players." },
    { title = "Ohgan", flags = 32, spell = 0,
      body = "Mandokir rides his devilsaur Ohgan into battle; once Ohgan is slain, the Bloodlord fights on foot." },
  },
  [15114] = { -- Gahz'ranka
    { title = "Massive Geyser", flags = 32, spell = 22421,
      body = "Gahz'ranka summons a massive geyser beneath a player, hurling them high into the air." },
    { title = "Frost Breath", flags = 0, spell = 3131,
      body = "Gahz'ranka breathes a cone of frost, inflicting Frost damage and slowing those it strikes." },
    { title = "Slam", flags = 0, spell = 0,
      body = "Gahz'ranka slams a nearby player, inflicting heavy Physical damage." },
  },
  [14509] = { -- High Priest Thekal
    { title = "Resurrection", flags = 32, spell = 0,
      body = "Thekal and his two High Zealots resurrect one another unless all three are brought to defeat within moments of each other." },
    { title = "Mortal Cleave", flags = 1, spell = 22859,
      body = "Thekal cleaves his target, inflicting heavy Physical damage and reducing the healing they receive." },
    { title = "Silence", flags = 192, spell = 8988,
      body = "Thekal silences nearby spellcasters, preventing them from casting for several seconds." },
    { title = "Blood Lust", flags = 128, spell = 379,
      body = "Thekal works himself into a blood lust, increasing his attack speed." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Revived in tiger form, Thekal enters a frenzy, savaging the raid with rapid, brutal strikes." },
  },
  [14515] = { -- High Priestess Arlokk
    { title = "Mark of Arlokk", flags = 32, spell = 0,
      body = "Arlokk marks a player and vanishes, summoning packs of panthers that fixate on and charge the marked target." },
    { title = "Gouge", flags = 0, spell = 1777,
      body = "Arlokk gouges her target, inflicting Physical damage and incapacitating them briefly." },
    { title = "Whirlwind", flags = 0, spell = 1680,
      body = "Arlokk spins in a whirlwind, inflicting Physical damage to all nearby players." },
    { title = "Shadow Word: Pain", flags = 128, spell = 11639,
      body = "Arlokk afflicts a player with searing pain, inflicting Shadow damage over time." },
  },
  [11380] = { -- Jin'do the Hexxer
    { title = "Brain Wash Totem", flags = 32, spell = 0,
      body = "Jin'do plants a Brain Wash Totem that seizes control of nearby players' minds. Destroy it quickly." },
    { title = "Powerful Hex", flags = 256, spell = 0,
      body = "Jin'do hexes a player, transforming them into a harmless frog and stripping their abilities until the curse is removed." },
    { title = "Shades of Jin'do", flags = 32, spell = 0,
      body = "Jin'do spawns shadowy Shades that pursue and drain the mana of the raid's casters." },
    { title = "Healing Ward", flags = 68, spell = 0,
      body = "Jin'do summons a Healing Ward that rapidly mends him; it must be destroyed to make progress." },
  },
  [14834] = { -- Hakkar
    { title = "Aspects of the Hakkari", flags = 32, spell = 0,
      body = "Until each High Priest is slain, Hakkar wields their aspect — Jeklik's bats, Venoxis' renew, Mar'li's poison, Thekal's frenzy, and Arlokk's gaze. Clearing the priests first strips these powers away." },
    { title = "Blood Siphon", flags = 32, spell = 24323,
      body = "Hakkar siphons the blood of the raid, draining their life to heal himself." },
    { title = "Corrupted Blood", flags = 0, spell = 24328,
      body = "Hakkar infects a player with Corrupted Blood, a virulent affliction that inflicts heavy Shadow damage and spreads to anyone standing nearby." },
    { title = "Cause Insanity", flags = 32, spell = 24327,
      body = "Hakkar drives a player insane, turning them against their allies for a time." },
  },
  [15082] = { -- Gri'lek (Edge of Madness)
    { title = "Charge", flags = 0, spell = 100,
      body = "Gri'lek charges a distant player, closing the gap and striking them for heavy Physical damage." },
    { title = "Ground Tremor", flags = 32, spell = 0,
      body = "Gri'lek smashes the ground, inflicting Physical damage to nearby players and interrupting their spellcasting." },
    { title = "Maul", flags = 0, spell = 0,
      body = "Gri'lek mauls his target with a savage two-handed blow for heavy Physical damage." },
  },
  [15083] = { -- Hazza'rah (Edge of Madness)
    { title = "Sleep", flags = 192, spell = 700,
      body = "Hazza'rah lulls a player into a deep sleep, incapacitating them until they take damage." },
    { title = "Mana Burn", flags = 32, spell = 0,
      body = "Hazza'rah burns away a player's mana, inflicting Shadow damage in proportion to the amount destroyed." },
    { title = "Nightmare Illusions", flags = 32, spell = 0,
      body = "Hazza'rah summons Nightmare Illusions to assail the raid while he hides among them." },
  },
  [15084] = { -- Renataki (Edge of Madness)
    { title = "Thousand Blades", flags = 0, spell = 24649,
      body = "Renataki assaults his target with a thousand blades, inflicting rapid bursts of heavy Physical damage." },
    { title = "Gouge", flags = 0, spell = 1777,
      body = "Renataki gouges his target, inflicting Physical damage and incapacitating them briefly." },
    { title = "Vanish & Ambush", flags = 32, spell = 0,
      body = "Renataki vanishes from sight and reappears behind a random player, ambushing them for massive Physical damage." },
  },
  [15085] = { -- Wushoolay (Edge of Madness)
    { title = "Lightning Cloud", flags = 0, spell = 8293,
      body = "Wushoolay conjures a lightning cloud over the ground, inflicting Nature damage to any player who stands beneath it." },
    { title = "Chain Lightning", flags = 64, spell = 421,
      body = "Wushoolay hurls a bolt of lightning that arcs between nearby players, inflicting Nature damage." },
    { title = "War Stomp", flags = 32, spell = 0,
      body = "Wushoolay stomps the ground, stunning all nearby players for a short time." },
  },

  -- Naxxramas (instance 533) — 40-player raid
  [15956] = { -- Anub'Rekhan
    { title = "Impale", flags = 32, spell = 28783,
      body = "Anub'Rekhan erupts a line of impaling spikes from the ground, inflicting heavy Physical damage and hurling players into the air." },
    { title = "Locust Swarm", flags = 32, spell = 28785,
      body = "Anub'Rekhan surrounds himself with a swarm of locusts, draining the life of nearby players and silencing them. The tank must kite him away until it ends." },
    { title = "Corpse Scarabs", flags = 32, spell = 0,
      body = "Slain Crypt Guards and the boss's own corpse erupt with Corpse Scarabs that swarm the raid." },
  },
  [15953] = { -- Grand Widow Faerlina
    { title = "Poison Bolt Volley", flags = 512, spell = 28796,
      body = "Faerlina looses a volley of poison bolts, inflicting heavy Nature damage to the raid." },
    { title = "Rain of Fire", flags = 0, spell = 28794,
      body = "Faerlina calls down a rain of fire, inflicting Fire damage to all players in the area." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Faerlina enrages, vastly increasing her damage. Mind-controlling one of her Worshippers and unleashing its Widow's Embrace removes the frenzy and silences her." },
  },
  [15952] = { -- Maexxna
    { title = "Web Wrap", flags = 32, spell = 28617,
      body = "Maexxna hurls players against the cavern walls, cocooning them in webbing until they are freed by their allies." },
    { title = "Web Spray", flags = 32, spell = 29484,
      body = "Maexxna sprays the raid with webbing, stunning everyone for several seconds." },
    { title = "Necrotic Poison", flags = 512, spell = 28776,
      body = "Maexxna's bite injects a necrotic poison, sharply reducing the healing her target receives." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Below 30% health, Maexxna enters a frenzy, attacking with greatly increased speed." },
  },
  [15954] = { -- Noth the Plaguebringer
    { title = "Curse of the Plaguebringer", flags = 256, spell = 29213,
      body = "Noth curses the raid; after a few seconds the curse erupts, inflicting heavy Shadow damage to anyone still afflicted." },
    { title = "Cripple", flags = 128, spell = 89,
      body = "Noth cripples a player, slowing their attack and movement speed and weakening their strength." },
    { title = "Blink & Raise Dead", flags = 32, spell = 0,
      body = "Noth blinks free of melee and raises Plagued Champions and Warriors, periodically teleporting to his balcony to send skeletons against the raid." },
  },
  [15936] = { -- Heigan the Unclean
    { title = "Eruption", flags = 16, spell = 17731,
      body = "Heigan channels eruptions of plague that sweep across the floor in sequence. Players must move through the safe zones in rhythm — the infamous Safety Dance — or be killed instantly." },
    { title = "Decrepit Fever", flags = 1024, spell = 29998,
      body = "Heigan afflicts the raid with Decrepit Fever, a disease that inflicts Nature damage over time and reduces maximum health." },
    { title = "Spell Disruption", flags = 32, spell = 0,
      body = "Heigan disrupts the magic around him, sharply increasing the mana cost of the raid's spells." },
  },
  [16011] = { -- Loatheb
    { title = "Necrotic Aura", flags = 32, spell = 0,
      body = "Loatheb radiates a Necrotic Aura that prevents nearly all healing. Healing lands only in brief windows between its pulses, demanding precise cooldown timing." },
    { title = "Inevitable Doom", flags = 16, spell = 29204,
      body = "As the fight wears on, Loatheb inflicts Inevitable Doom at ever-shorter intervals, dealing escalating Shadow damage the healers must survive between Necrotic Aura windows." },
    { title = "Spores", flags = 32, spell = 0,
      body = "Loatheb periodically releases Spores; players spread out to soak them and gain the Fungal Bloom buff needed to maximize their damage." },
  },
  [16061] = { -- Instructor Razuvious
    { title = "Understudies", flags = 32, spell = 0,
      body = "Razuvious can only be held by his Death Knight Understudies, which the raid must mind-control with Obedience Crystals and use to tank him." },
    { title = "Unbalancing Strike", flags = 0, spell = 26613,
      body = "Razuvious delivers an unbalancing strike, inflicting heavy Physical damage and reducing his target's defense." },
    { title = "Disrupting Shout", flags = 0, spell = 29107,
      body = "Razuvious lets out a disrupting shout, inflicting heavy damage to everyone near him." },
  },
  [16060] = { -- Gothik the Harvester
    { title = "Split Realm", flags = 32, spell = 0,
      body = "Gothik divides the raid across a gate into living and dead sides, sending waves of undead that cross over when slain. He cannot be reached until every add falls." },
    { title = "Shadow Bolt", flags = 64, spell = 29317,
      body = "Once he descends to fight, Gothik hurls Shadow Bolts at the raid, inflicting heavy Shadow damage." },
    { title = "Harvest Soul", flags = 0, spell = 28679,
      body = "Gothik harvests the souls of nearby players, inflicting Shadow damage." },
  },
  [16065] = { -- The Four Horsemen
    { title = "Mark of the Horsemen", flags = 32, spell = 0,
      body = "Each Horseman brands their target with a Mark that stacks ever higher and more painful. Tanks and raid must rotate around the four corners of the room to keep their stacks from turning lethal." },
    { title = "Meteor", flags = 32, spell = 0,
      body = "Thane Korth'azz hurls fiery Meteors that inflict massive Fire damage split among nearby players." },
    { title = "Void Zone", flags = 32, spell = 0,
      body = "Lady Blaumeux conjures Void Zones of shadow on the ground that inflict heavy damage to any who stand in them." },
    { title = "Holy Wrath", flags = 0, spell = 28883,
      body = "Sir Zeliek, fighting against his will, looses Holy Wrath and chains of holy lightning across the raid." },
    { title = "Death and Decay", flags = 0, spell = 0,
      body = "Baron Rivendare blankets areas of the floor in Death and Decay, inflicting Shadow damage over time to any who remain." },
  },
  [16028] = { -- Patchwerk
    { title = "Hateful Strike", flags = 33, spell = 28308,
      body = "Patchwerk pounds the highest-health player within melee range with a Hateful Strike for enormous Physical damage. Off-tanks must stack in close to absorb these blows." },
    { title = "Enrage", flags = 2048, spell = 28131,
      body = "Below 5% health, Patchwerk enrages, dramatically increasing his attack speed for a frantic final push." },
  },
  [15931] = { -- Grobbulus
    { title = "Mutating Injection", flags = 1056, spell = 28169,
      body = "Grobbulus injects a player with a mutating agent. When it expires or is dispelled it bursts into a lingering Poison Cloud, so the afflicted must carry it to the edge of the room." },
    { title = "Poison Cloud", flags = 32, spell = 0,
      body = "Grobbulus trails clouds of poison gas as he moves, which expand and inflict escalating Nature damage — the raid must keep the floor clear." },
    { title = "Slime Spray", flags = 0, spell = 28157,
      body = "Grobbulus sprays a cone of slime, inflicting Nature damage and spawning a Fallout Slime." },
  },
  [15932] = { -- Gluth
    { title = "Decimate", flags = 48, spell = 28374,
      body = "Gluth decimates the raid and his Zombie Chow, dropping everyone to a sliver of health. The zombies must be cut down before they reach and heal him." },
    { title = "Mortal Wound", flags = 1, spell = 25646,
      body = "Gluth's bite inflicts Mortal Wounds, a stacking debuff that reduces the healing his tank receives." },
    { title = "Terrifying Roar", flags = 32, spell = 14100,
      body = "Gluth lets out a terrifying roar, causing nearby players to flee in fear." },
    { title = "Zombie Chow", flags = 32, spell = 0,
      body = "A steady stream of Zombie Chow shambles toward Gluth; any that reach him heal him substantially." },
  },
  [15928] = { -- Thaddius
    { title = "Polarity Shift", flags = 32, spell = 28089,
      body = "Thaddius assigns every player a positive or negative charge. Like charges amplify one another; opposite charges are lethal on contact — the raid must split by polarity instantly." },
    { title = "Chain Lightning", flags = 0, spell = 421,
      body = "Thaddius unleashes chain lightning that arcs across the raid, inflicting Nature damage to all it strikes." },
    { title = "Stalagg & Feugen", flags = 32, spell = 0,
      body = "Thaddius is guarded by the constructs Stalagg and Feugen, who must be slain within seconds of each other; their Power Surge and Static Field punish the raid until both fall." },
  },
  [15989] = { -- Sapphiron
    { title = "Frost Aura", flags = 0, spell = 28529,
      body = "Sapphiron radiates a Frost Aura, inflicting constant Frost damage to the entire raid — frost resistance is essential." },
    { title = "Frost Breath", flags = 16, spell = 0,
      body = "From the air, Sapphiron exhales a catastrophic Frost Breath across the chamber. Only players sheltered behind a block of ice survive it." },
    { title = "Icebolt", flags = 32, spell = 28522,
      body = "During his flight phase, Sapphiron entombs players in blocks of ice, which then serve as cover against his Frost Breath." },
    { title = "Life Drain", flags = 256, spell = 28542,
      body = "Sapphiron drains the life of several players at once, healing himself for the damage dealt." },
    { title = "Blizzard", flags = 32, spell = 0,
      body = "Sapphiron conjures roaming blizzards that inflict heavy Frost damage to any caught within them." },
  },
  [15990] = { -- Kel'Thuzad
    { title = "Frostbolt", flags = 64, spell = 28478,
      body = "Kel'Thuzad hurls a massive Frostbolt at the raid, inflicting heavy Frost damage." },
    { title = "Frost Blast", flags = 16, spell = 27808,
      body = "Kel'Thuzad encases a player in frost, freezing them solid and spreading lethal cold to anyone standing near them." },
    { title = "Chains of Kel'Thuzad", flags = 32, spell = 28410,
      body = "Kel'Thuzad enslaves several players with shadowy chains, turning them against the raid until the chains are broken." },
    { title = "Shadow Fissure", flags = 32, spell = 27810,
      body = "Kel'Thuzad opens shadow fissures beneath the raid; any player still standing over one when it erupts is slain." },
    { title = "Frostbolt Volley", flags = 0, spell = 28479,
      body = "Kel'Thuzad looses a volley of frostbolts, inflicting Frost damage to all nearby players." },
    { title = "Mana Detonation", flags = 0, spell = 27820,
      body = "Kel'Thuzad detonates the mana of the raid's casters, inflicting Arcane damage based on the amount destroyed." },
  },

  -- Scholomance (instance 289)
  [10506] = { -- Kirtonos the Herald
    { title = "Curse of the Eye", flags = 256, spell = 3360,
      body = "Kirtonos curses a player with the eye, transforming them into a ghostly form and stripping their abilities for a time." },
    { title = "Wing Buffet", flags = 1, spell = 18500,
      body = "Kirtonos buffets the area before him with his wings, inflicting Physical damage and knocking players back." },
    { title = "Swoop", flags = 0, spell = 5708,
      body = "Kirtonos swoops at his target, inflicting Physical damage and stunning them briefly." },
  },
  [10503] = { -- Jandice Barov
    { title = "Illusions", flags = 32, spell = 0,
      body = "Jandice cloaks herself in invisibility and conjures a host of illusionary copies. The raid must find and strike the true Jandice among them." },
    { title = "Curse of Blood", flags = 256, spell = 8282,
      body = "Jandice curses a player's blood, increasing the Physical damage they take." },
    { title = "Banshee Wail", flags = 64, spell = 16565,
      body = "Jandice looses a banshee's wail at an enemy, inflicting heavy Shadow damage." },
  },
  [11622] = { -- Rattlegore
    { title = "Cleave", flags = 0, spell = 797,
      body = "Rattlegore's massive blade cleaves all enemies before him for tremendous Physical damage." },
    { title = "War Stomp", flags = 32, spell = 0,
      body = "Rattlegore stomps the ground with bone-crushing force, stunning all nearby players." },
  },
  [10433] = { -- Marduk Blackpool
    { title = "Whirlwind", flags = 0, spell = 1680,
      body = "The Black Guard Marduk spins in a whirlwind, inflicting Physical damage to all nearby players." },
    { title = "Cleave", flags = 0, spell = 797,
      body = "Marduk cleaves all enemies in front of him for heavy Physical damage." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Marduk works himself into a frenzy, increasing his attack speed and the damage he deals." },
  },
  [10432] = { -- Vectus
    { title = "Fire Shield", flags = 0, spell = 134,
      body = "Vectus surrounds himself with a shield of fire, inflicting Fire damage to any who strike him in melee." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Vectus flies into a frenzy, sharply increasing his attack speed." },
  },
  [10508] = { -- Ras Frostwhisper
    { title = "Frostbolt", flags = 64, spell = 116,
      body = "Ras Frostwhisper hurls a frostbolt at his target, inflicting Frost damage and slowing them." },
    { title = "Chill Nova", flags = 128, spell = 18099,
      body = "Ras Frostwhisper releases a nova of frost, inflicting Frost damage to nearby players and freezing them in place." },
    { title = "Fear", flags = 32, spell = 0,
      body = "Ras Frostwhisper strikes terror into the raid, causing nearby players to flee in fear." },
  },
  [10505] = { -- Instructor Malicia
    { title = "Flash Heal", flags = 68, spell = 2061,
      body = "Instructor Malicia channels a swift heal to restore her own health or that of an ally." },
    { title = "Curse of Agony", flags = 256, spell = 980,
      body = "Instructor Malicia curses a player with agony, inflicting escalating Shadow damage over time." },
    { title = "Mind Flay", flags = 64, spell = 15407,
      body = "Instructor Malicia flays a player's mind, inflicting Shadow damage and slowing them while channeled." },
    { title = "Renew", flags = 4, spell = 139,
      body = "Instructor Malicia renews herself or an ally, restoring health over time." },
  },
  [11261] = { -- Doctor Theolen Krastinov
    { title = "Rend", flags = 8192, spell = 772,
      body = "The Crimson Surgeon rends his target, inflicting Physical damage and causing them to bleed over time." },
    { title = "Backhand", flags = 0, spell = 6253,
      body = "Krastinov backhands his target, inflicting Physical damage and stunning them briefly." },
    { title = "Cleave", flags = 0, spell = 797,
      body = "Krastinov cleaves all enemies in front of him for heavy Physical damage." },
    { title = "Frenzy", flags = 2048, spell = 0,
      body = "Krastinov flies into a frenzy, butchering the raid with greatly increased attack speed." },
  },
  [10901] = { -- Lorekeeper Polkelt
    { title = "Volatile Infection", flags = 1024, spell = 3584,
      body = "Polkelt infects a player with a volatile disease, inflicting Nature damage over time." },
    { title = "Dark Plague", flags = 1024, spell = 12038,
      body = "Polkelt afflicts a player with a dark plague, a disease that festers and inflicts Nature damage over time." },
  },
  [10507] = { -- The Ravenian
    { title = "Trample", flags = 0, spell = 5568,
      body = "The Ravenian tramples the players around it, inflicting Physical damage to all nearby." },
    { title = "Cleave", flags = 0, spell = 797,
      body = "The Ravenian cleaves all enemies in front of it for heavy Physical damage." },
    { title = "Knockdown", flags = 0, spell = 5164,
      body = "The Ravenian knocks its target to the ground, stunning them briefly." },
  },
  [10504] = { -- Lord Alexei Barov
    { title = "Veil of Shadow", flags = 320, spell = 7068,
      body = "Lord Alexei Barov shrouds a player in a veil of shadow, sharply reducing the healing they receive." },
    { title = "Immolate", flags = 128, spell = 20800,
      body = "Lord Alexei Barov engulfs an enemy in flame, inflicting Fire damage instantly and additional Fire damage over time." },
    { title = "Shadow Shock", flags = 0, spell = 16583,
      body = "Lord Alexei Barov blasts nearby enemies with shadow energy, inflicting Shadow damage." },
  },
  [10502] = { -- Lady Illucia Barov
    { title = "Curse of Agony", flags = 256, spell = 980,
      body = "Lady Illucia Barov curses a player with agony, inflicting escalating Shadow damage over time." },
    { title = "Silence", flags = 128, spell = 6726,
      body = "Lady Illucia Barov silences nearby spellcasters, preventing them from casting for several seconds." },
    { title = "Fear", flags = 32, spell = 0,
      body = "Lady Illucia Barov strikes terror into the raid, causing nearby players to flee in fear." },
    { title = "Shadow Shock", flags = 0, spell = 16583,
      body = "Lady Illucia Barov blasts nearby enemies with shadow energy, inflicting Shadow damage." },
  },
  [1853] = { -- Darkmaster Gandling
    { title = "Shadow Portal", flags = 32, spell = 17863,
      body = "Darkmaster Gandling banishes a random player through a shadow portal into one of the side classrooms, sealing them in with a deadly summoned foe until it is slain." },
    { title = "Curse of the Darkmaster", flags = 256, spell = 0,
      body = "Gandling curses a player, weakening them with dark magic." },
    { title = "Arcane Missiles", flags = 0, spell = 5143,
      body = "Gandling channels a barrage of arcane missiles at his target, inflicting Arcane damage." },
    { title = "Shadow Shield", flags = 0, spell = 12040,
      body = "Gandling wraps himself in a shield of shadow, inflicting Shadow damage to any who strike him in melee." },
  },

  -- Upper Blackrock Spire (instance 242). Spells from the AzerothCore BlackrockSpire boss scripts
  -- (Emberseer/Solakar/Rend/Gyth/Beast/Valthalak/Drakkisath) and smart_scripts (Goraluk 10899,
  -- Jed 10509); all are 3.3.5 spellIDs, so GetSpellTexture resolves the icons on the client.
  [9816] = { -- Pyroguard Emberseer
    { title = "Blackhand Incarcerators", flags = 32, spell = 15282,
      body = "Emberseer starts the fight encaged. Using the Blackrock Altar releases the Blackhand Incarcerators guarding him; once they fall, Emberseer grows to full strength and breaks free." },
    { title = "Fire Nova", flags = 0, spell = 23462,
      body = "Emberseer erupts in a nova of flame, inflicting Fire damage to all nearby players." },
    { title = "Flame Buffet", flags = 0, spell = 23341,
      body = "Emberseer buffets nearby players with flame, inflicting Fire damage and increasing the Fire damage they take. Stacks." },
    { title = "Pyroblast", flags = 64, spell = 17274,
      body = "Hurls a fiery boulder at a player, inflicting heavy Fire damage and additional Fire damage over time." },
  },
  [10264] = { -- Solakar Flamewreath
    { title = "Rookery Eggs", flags = 32, spell = 15746,
      body = "Disturbing the eggs in the Hall of Binding summons waves of Rookery Guardians and Rookery Hatchers. Hatchers hatch nearby eggs into whelps. Solakar joins after the last wave." },
    { title = "War Stomp", flags = 0, spell = 16727,
      body = "Solakar stomps the ground, inflicting Physical damage and stunning nearby players." },
  },
  [10509] = { -- Jed Runewatcher
    { title = "Shield Charge", flags = 0, spell = 15749,
      body = "Jed charges a player, inflicting Physical damage and stunning them." },
    { title = "Shield Bash", flags = 0, spell = 11972,
      body = "Bashes the target with his shield, inflicting damage and interrupting spellcasting." },
    { title = "Strike", flags = 1, spell = 14516,
      body = "A powerful strike against his current target." },
  },
  [10899] = { -- Goraluk Anvilcrack
    { title = "Head Crack", flags = 1, spell = 16172,
      body = "Goraluk cracks his target over the head, inflicting Physical damage." },
    { title = "Backhand", flags = 0, spell = 6253,
      body = "Backhands the target, inflicting Physical damage and stunning them briefly." },
    { title = "Strike", flags = 1, spell = 15580,
      body = "A powerful strike against his current target." },
  },
  [10429] = { -- Warchief Rend Blackhand
    { title = "Arena Event", flags = 32, spell = 0,
      body = "Speaking to Lord Victor Nefarius starts the event in the Blackrock Stadium. Waves of Chromatic Whelps, Chromatic Dragonspawn and Blackhand Dragon Handlers attack, then Rend descends riding Gyth. Rend fights on foot once Gyth is badly wounded." },
    { title = "Whirlwind", flags = 0, spell = 13736,
      body = "Rend spins, inflicting Physical damage to all nearby players." },
    { title = "Cleave", flags = 1, spell = 15284,
      body = "Strikes the target and nearby enemies in front of Rend, inflicting Physical damage." },
    { title = "Mortal Strike", flags = 1, spell = 16856,
      body = "Inflicts Physical damage to the target and reduces healing received by 50%." },
  },
  [10339] = { -- Gyth
    { title = "Chromatic Protection", flags = 0, spell = 16373,
      body = "Gyth carries the chromatic blood of several dragonflights and is highly resistant to Fire, Frost and Nature damage." },
    { title = "Flame Breath", flags = 0, spell = 16390,
      body = "Breathes fire in a cone in front of Gyth, inflicting Fire damage." },
    { title = "Freeze", flags = 0, spell = 16350,
      body = "Breathes frost in a cone, inflicting Frost damage and freezing players in place." },
    { title = "Corrosive Acid", flags = 0, spell = 16359,
      body = "Sprays acid in a cone, inflicting Nature damage over time and reducing armor." },
    { title = "Knock Away", flags = 1, spell = 10101,
      body = "Knocks the target back and reduces threat." },
    { title = "Rend Dismounts", flags = 32, spell = 16328,
      body = "When Gyth is badly wounded, Warchief Rend Blackhand leaps from his back and joins the fight." },
  },
  [10430] = { -- The Beast
    { title = "Flamebreak", flags = 0, spell = 16785,
      body = "The Beast slams the ground, inflicting Fire damage and knocking back nearby players." },
    { title = "Berserker Charge", flags = 0, spell = 16636,
      body = "Charges a random player, inflicting Physical damage and knocking back players near the target." },
    { title = "Terrifying Roar", flags = 0, spell = 14100,
      body = "Roars, causing nearby players to flee in terror." },
    { title = "Immolate", flags = 128, spell = 15570,
      body = "Burns a player, inflicting Fire damage and additional Fire damage over time." },
    { title = "Fireball", flags = 64, spell = 16788,
      body = "Hurls a fireball at a player, inflicting Fire damage." },
    { title = "Fire Blast", flags = 0, spell = 16144,
      body = "Blasts a player with fire, inflicting Fire damage." },
  },
  [16042] = { -- Lord Valthalak
    { title = "Summoning", flags = 32, spell = 0,
      body = "Lord Valthalak only appears when summoned as part of the Dungeon Set 2 questline." },
    { title = "Summon Spectral Assassin", flags = 32, spell = 27249,
      body = "Valthalak calls Spectral Assassins to his side. Kill them quickly." },
    { title = "Shadow Bolt Volley", flags = 0, spell = 27382,
      body = "Fires shadow bolts at nearby players, inflicting Shadow damage." },
    { title = "Shadow Wrath", flags = 0, spell = 27286,
      body = "Below 40% health, Valthalak lashes the party with Shadow damage." },
    { title = "Frenzy", flags = 2048, spell = 8269,
      body = "At low health Valthalak frenzies, increasing his attack speed." },
  },
  [10363] = { -- General Drakkisath
    { title = "Chromatic Elite Guards", flags = 32, spell = 0,
      body = "Drakkisath is flanked by two Chromatic Elite Guards. Pull or control them separately if you can." },
    { title = "Conflagration", flags = 1, spell = 16805,
      body = "Engulfs the target in flame, inflicting Fire damage over time and making them wander uncontrollably. Players standing near the target take damage too." },
    { title = "Flamestrike", flags = 0, spell = 16419,
      body = "Calls down a pillar of flame, inflicting Fire damage to players in the area and additional Fire damage over time." },
    { title = "Cleave", flags = 1, spell = 15284,
      body = "Strikes the target and nearby enemies in front of Drakkisath, inflicting Physical damage." },
    { title = "Thunderclap", flags = 0, spell = 15548,
      body = "Inflicts Physical damage to nearby players and slows their attack speed." },
    { title = "Pierce Armor", flags = 1, spell = 12097,
      body = "Reduces the target's armor by 75%." },
    { title = "Rage", flags = 2048, spell = 16789,
      body = "Drakkisath enrages, increasing the damage he deals." },
  },
}

-- ===== BURNING CRUSADE (was tbc_abilities.lua) =====

-- Ability sections for the 8 Burning Crusade RAIDS, which
-- retail never authored journal sections for (the DB2 extract in tbc_data.lua has them for the
-- un-revamped Outland DUNGEONS only). Taken from DragonUI_NewEra's hand-seeded AbilitiesTBC.lua
-- (2026-09-05; scratchpad tbcport.py). NewEra's TBC roster came from the same retail DB2, so its
-- keys are our JournalEncounter ids directly. GENERATED — regenerate rather than edit.
--
-- Provenance (per the source's header): which spells each boss casts from cmangos TBCDB
-- creature_spell_list + ScriptDev2 boss scripts, cross-checked on the TBC Wowhead; `spell` is the
-- real TBC spellID (0 for adds/phases/events or where none could be verified — never guessed);
-- flag badges derived from the spell data. Bit scheme: Tank 1, Heal 4, Deadly 16, Important 32,
-- Interrupt 64, Magic 128, Curse 256, Poison 512, Disease 1024, Enrage 2048, Bleed 8192.
--
-- Overlay: merged into EJ.ej.DATA at load, ONLY into encounters that still have no sections.
-- Loads after tbc_data.lua.

local TBC = {
  -- Karazhan
  [1552] = { -- Servant's Quarters
    { title = "Stable Rares", flags = 32, spell = 0,
      body = "Clearing the Servant's Quarters can spawn one of several roaming rare beasts from the stables — Hyakiss the Lurker, Rokad the Ravager, or Shadikith the Glider among them. These optional mini-bosses wander the halls and drop extra loot for groups that hunt them down." },
    { title = "Roaming Menagerie", flags = 0, spell = 0,
      body = "Each rare patrols a set route through the quarters rather than guarding a fixed room, so pull carefully to avoid waking a second pack. They are entirely optional and do not block progress deeper into the tower." },
  },
  [1553] = { -- Attumen the Huntsman
    { title = "Shadow Cleave", flags = 1, spell = 29832,
      body = "Attumen swings in a wide arc, striking his primary target and everyone beside them for heavy Shadow damage. Keep non-tanks clear of his front." },
    { title = "Intangible Presence", flags = 128, spell = 29833,
      body = "Attumen afflicts a player with a curse of shadow that sharply reduces their chance to hit. The magic effect can be removed by dispel." },
    { title = "Uppercut", flags = 1, spell = 29850,
      body = "A brutal blow to his current target that deals massive physical damage and hurls them into the air. Only the tank should ever be in melee range." },
    { title = "Berserker Charge", flags = 16, spell = 29847,
      body = "Once mounted on Midnight, Attumen charges a random player, dealing severe damage and knocking them back. Stay spread so the charge cannot chain through the raid." },
    { title = "Mounted Assault", flags = 32, spell = 29799,
      body = "When either Midnight or Attumen is brought low, the huntsman mounts his steed and the two merge into a single, far deadlier foe that gains new charging attacks for the remainder of the fight." },
  },
  [1554] = { -- Moroes
    { title = "Garrote", flags = 8192, spell = 37066,
      body = "After vanishing, Moroes garrotes a random player, applying a vicious Bleed that inflicts escalating physical damage over time and cannot be dispelled. Heal through it until it expires." },
    { title = "Vanish", flags = 32, spell = 29448,
      body = "Moroes disappears from sight, becoming untargetable before reappearing to garrote a victim. His threat resets briefly, so the tank must re-establish aggro the moment he returns." },
    { title = "Gouge", flags = 1, spell = 29425,
      body = "Moroes gouges his current target, incapacitating them and wiping their threat for several seconds. A second tank or a taunt keeps him controlled through the gouge window." },
    { title = "Blind", flags = 0, spell = 34694,
      body = "Moroes blinds a player, causing them to flee in disorientation for the duration. The effect breaks on damage." },
    { title = "Enrage", flags = 2048, spell = 37023,
      body = "At low health Moroes enrages, dramatically increasing his attack speed and damage. Blind or crowd-control effects and defensive cooldowns help the raid survive the burn phase." },
    { title = "Dinner Guests", flags = 32, spell = 0,
      body = "Moroes is accompanied by four undead nobles drawn from a pool of guests, each with the abilities of its class. They must be crowd-controlled or killed so the raid can focus Moroes without being overwhelmed." },
  },
  [1555] = { -- Maiden of Virtue
    { title = "Repentance", flags = 32, spell = 29511,
      body = "The Maiden stuns the entire raid in a wave of holy judgment, incapacitating everyone for several seconds. Any damage taken breaks the effect, so healers should pre-heal before it lands." },
    { title = "Holy Fire", flags = 128, spell = 29522,
      body = "A pillar of holy flame engulfs a random player, dealing heavy Holy damage and leaving a burning magic debuff that can be dispelled." },
    { title = "Holy Wrath", flags = 16, spell = 32445,
      body = "The Maiden looses a bolt of holy energy that arcs from target to target, dealing more damage with each jump. Spread out so the wrath cannot chain lethally through the group." },
    { title = "Holy Ground", flags = 0, spell = 29512,
      body = "Sanctified ground surrounds the Maiden, continually searing and interrupting any player who stands in melee range. Ranged and healers should fight from well outside the aura." },
  },
  [1556] = { -- Opera Hall
    { title = "The Wizard of Oz", flags = 32, spell = 0,
      body = "Dorothee and her companions take the stage: Tito, Strawman, Tinhead and Roar must be handled together before the Crone appears to summon a deadly tornado. A test of multi-target management and crowd control." },
    { title = "The Big Bad Wolf", flags = 32, spell = 0,
      body = "The Big Bad Wolf hunts the raid, periodically transforming a random player into 'Little Red Riding Hood' who is forced to flee at great speed. The cursed player must kite the Wolf until the effect fades." },
    { title = "Romulo and Julianne", flags = 32, spell = 0,
      body = "The star-crossed lovers fight as a pair and resurrect one another unless both are slain within moments of each other. The raid must burst them down together to end the show." },
  },
  [1557] = { -- The Curator
    { title = "Summon Astral Flare", flags = 32, spell = 30236,
      body = "The Curator conjures Astral Flares that fixate and burn random players with Arcane damage. They must be destroyed quickly, but each summon drains the Curator's mana toward his vulnerable Evocation." },
    { title = "Hateful Bolt", flags = 1, spell = 30383,
      body = "A bolt of arcane energy strikes the second-highest player on the Curator's threat list for heavy damage. A well-healed off-tank should hold that position to shield the raid." },
    { title = "Evocation", flags = 32, spell = 30254,
      body = "When his mana is exhausted, the Curator channels Evocation to recharge, during which he takes greatly increased damage and cannot summon flares. This is the raid's window to burn him down." },
    { title = "Enrage", flags = 2048, spell = 30403,
      body = "Below fifteen percent health the Curator enters a permanent enrage, ceasing his flare summons but striking with vastly increased damage and speed until he or the raid falls." },
  },
  [1559] = { -- Shade of Aran
    { title = "Flame Wreath", flags = 16, spell = 30004,
      body = "Aran ignites rings of fire beneath several players. Anyone who moves from their spot detonates the wreath, dealing lethal Fire damage to the whole raid — hold completely still until it fades." },
    { title = "Blizzard", flags = 16, spell = 29969,
      body = "A rotating storm of ice sweeps around the chamber, inflicting heavy Frost damage to anyone caught in its path. Watch its direction and move around the room to stay ahead of it." },
    { title = "Arcane Explosion", flags = 16, spell = 29973,
      body = "Aran magnetically pulls the entire raid to him, then unleashes a massive Arcane Explosion. Spread out and use any means of escape to avoid taking the full, potentially fatal blast." },
    { title = "Conjure Water Elementals", flags = 32, spell = 29962,
      body = "At around forty percent health Aran becomes invulnerable and summons Water Elementals that bombard the raid. They must be killed or outlasted before he rejoins the fight." },
    { title = "Counterspell", flags = 0, spell = 29961,
      body = "Aran counters a spellcaster, locking their school of magic for several seconds. Casters should stagger their casts so the whole raid is never silenced at once." },
    { title = "Pyroblast", flags = 80, spell = 29978,
      body = "When his mana runs low Aran stops to drink, then begins a devastating Pyroblast. Interrupt the cast immediately or a player will be struck for enormous, likely lethal Fire damage." },
  },
  [1560] = { -- Terestian Illhoof
    { title = "Sacrifice", flags = 32, spell = 30115,
      body = "Terestian binds a random player in Demonic Chains, draining their life to heal himself while they are held helpless. The chains must be destroyed quickly to free the victim and stop the healing." },
    { title = "Fiendish Portal", flags = 32, spell = 30171,
      body = "Terestian opens portals that continuously spew Fiendish Imps into the fight. The imps pelt the raid with Firebolts and must be controlled by area damage or they will overwhelm the healers." },
    { title = "Kil'rek", flags = 32, spell = 30065,
      body = "His familiar imp Kil'rek shields Terestian and respawns over time. Slaying it inflicts Broken Pact, greatly increasing the damage Terestian takes — a key window to push his health down." },
    { title = "Shadow Bolt", flags = 0, spell = 30055,
      body = "Terestian hurls bolts of shadow at random members of the raid for moderate Shadow damage throughout the encounter." },
    { title = "Berserk", flags = 2048, spell = 32965,
      body = "If the fight runs too long Terestian goes berserk, gaining a huge boost to attack speed and damage that will quickly wipe an unprepared raid." },
  },
  [1561] = { -- Netherspite
    { title = "Portal Beams", flags = 32, spell = 30422,
      body = "Three colored beams — red, green and blue — connect Netherspite to portals around the room. Players must stand in each beam to absorb its buff and deny it to the dragon, rotating out before their Exhaustion debuff makes the beam harmful." },
    { title = "Void Zone", flags = 16, spell = 37063,
      body = "During his Banish phase Netherspite litters the room with Void Zones that deal severe damage to anyone standing in them. Move clear of the growing pools immediately." },
    { title = "Netherbreath", flags = 1, spell = 38523,
      body = "Netherspite breathes a cone of nether energy at his target, dealing heavy damage and interrupting spellcasts caught in front of him. The tank should point him away from the raid." },
    { title = "Nether Burn", flags = 128, spell = 30522,
      body = "A stacking aura of nether flame sears players near the beams, dealing increasing magic damage the longer it builds. Rotate beam duty so the stacks never grow lethal." },
    { title = "Nether Infusion", flags = 2048, spell = 38688,
      body = "As the fight drags on Netherspite gains stacking Nether Infusion, a hard enrage that steadily increases his damage until the raid can no longer survive. He must die before it overwhelms the healers." },
  },
  [1562] = { -- Chess Event
    { title = "The Game of Kings", flags = 32, spell = 0,
      body = "Medivh's enchanted chessboard pits the raid against the Burning Crusade's pieces. Each player takes control of a chess figure — king, knights, conjurers and pawns — and directs its attacks and moves across the squares." },
    { title = "Defeat the King", flags = 0, spell = 0,
      body = "Victory requires slaying the opposing King while protecting your own. Positioning pieces to focus fire and using the healing squares wisely wins the match with no traditional boss to tank." },
  },
  [1764] = { -- Chess Event
    { title = "The Game of Kings", flags = 32, spell = 0,
      body = "Medivh's enchanted chessboard pits the raid against the Burning Crusade's pieces. Each player takes control of a chess figure — king, knights, conjurers and pawns — and directs its attacks and moves across the squares." },
    { title = "Defeat the King", flags = 0, spell = 0,
      body = "Victory requires slaying the opposing King while protecting your own. Positioning pieces to focus fire and using the healing squares wisely wins the match with no traditional boss to tank." },
  },
  [1563] = { -- Prince Malchezaar
    { title = "Enfeeble", flags = 16, spell = 30843,
      body = "Malchezaar reduces several players to a single point of health and blocks all healing on them for the duration. The afflicted must avoid every source of damage until the effect lifts." },
    { title = "Shadow Nova", flags = 16, spell = 30852,
      body = "The Prince erupts with a burst of shadow energy, dealing massive damage to everyone nearby and knocking them back. It frequently follows Enfeeble, so weakened players must be at maximum range." },
    { title = "Summon Infernal", flags = 32, spell = 30835,
      body = "Malchezaar rains flaming Infernals from the sky that crash down and burn everything around them. The raid must constantly reposition to stay out of their spreading Hellfire." },
    { title = "Axes of Malchezaar", flags = 1, spell = 30891,
      body = "In his second phase Malchezaar arms himself with a pair of enchanted axes, dual-wielding for greatly increased physical damage and shredding his tank. Cooldowns and strong healing are essential." },
    { title = "Shadow Word: Pain", flags = 128, spell = 30898,
      body = "The Prince afflicts players with Shadow Word: Pain, a magic damage-over-time curse that can be dispelled to ease the strain on the healers." },
  },
  -- Gruul's Lair
  [1564] = { -- High King Maulgar
    { title = "Arcing Smash", flags = 1, spell = 39144,
      body = "Maulgar delivers a vicious frontal cleave to his primary target and nearby players, punishing melee that stack too tightly on his tank." },
    { title = "Mighty Blow", flags = 1, spell = 33230,
      body = "A crushing strike against Maulgar's current target that inflicts heavy physical damage, demanding steady tank cooldowns and healing." },
    { title = "Whirlwind", flags = 16, spell = 33238,
      body = "Maulgar spins wildly, striking everyone around him for severe damage. Melee should back away for the duration to avoid being cut down." },
    { title = "Greater Fireball", flags = 16, spell = 33051,
      body = "Krosh Firehand hurls a massive fireball at a random target for heavy fire damage. He is shielded against interrupts, so his mage tank must strip his Spell Shield." },
    { title = "Spell Shield", flags = 32, spell = 33054,
      body = "Krosh Firehand wraps himself in a barrier that absorbs and reflects incoming spells. A mage should Spellsteal the shield to safely tank and interrupt him." },
    { title = "Death Coil", flags = 32, spell = 33130,
      body = "Olm the Summoner fires a bolt of shadow that damages and briefly horrifies its victim, sending them fleeing while he raises Wild Felhunters." },
    { title = "Summon Wild Felhunter", flags = 32, spell = 33131,
      body = "Olm the Summoner calls forth Wild Felhunters that hound the raid and devour magical buffs, so they must be picked up and killed quickly." },
    { title = "Greater Polymorph", flags = 0, spell = 33173,
      body = "Kiggler the Crazed transforms a random player into a sheep, removing them from the fight until the effect fades or they take damage." },
    { title = "Prayer of Healing", flags = 68, spell = 33152,
      body = "Blindeye the Seer channels a group heal that restores health to the council. His casts must be interrupted so the lieutenants can be brought down." },
  },
  [1565] = { -- Gruul the Dragonkiller
    { title = "Growth", flags = 2048, spell = 36300,
      body = "Gruul steadily grows in size throughout the fight, and each stack increases his damage and attack speed, imposing a soft enrage the longer he lives." },
    { title = "Ground Slam", flags = 32, spell = 33525,
      body = "Gruul smashes the ground, knocking players into the air and scattering them at random points around the room in preparation for Shatter." },
    { title = "Shatter", flags = 16, spell = 33654,
      body = "Moments after Ground Slam, Gruul petrifies the raid and detonates the stone, dealing damage that scales sharply with how close players stand to one another. Spread out immediately." },
    { title = "Cave In", flags = 16, spell = 36240,
      body = "Gruul causes rocks to crash down on random locations, inflicting heavy area damage. Players must watch the ground and move clear of falling debris." },
    { title = "Hurtful Strike", flags = 1, spell = 33812,
      body = "Gruul strikes the second-highest threat target in melee range for tremendous damage, requiring an off-tank to stay close so it never lands on a cloth wearer." },
    { title = "Reverberation", flags = 0, spell = 36297,
      body = "Gruul unleashes a shockwave that silences and interrupts nearby players for several seconds, briefly cutting off casters and healers in melee range." },
  },
  -- Magtheridon's Lair
  [1566] = { -- Magtheridon
    { title = "Blast Nova", flags = 48, spell = 30616,
      body = "Magtheridon channels a devastating explosion that will wipe the raid if completed. Players must use the Manticron Cubes around the room to banish him and cancel the cast." },
    { title = "Shadow Grasp (Manticron Cube)", flags = 32, spell = 30410,
      body = "Clicking a Manticron Cube channels Shadow Grasp on Magtheridon; five channels applied together stun him and interrupt Blast Nova, but each user is left with Mind Exhaustion afterward." },
    { title = "Cleave", flags = 1, spell = 30619,
      body = "Magtheridon savagely cleaves his tank and any players in front of him, so the raid must stay behind or to his sides." },
    { title = "Quake", flags = 0, spell = 30657,
      body = "Magtheridon shakes the cavern, periodically knocking players into the air and interrupting their actions during the second phase." },
    { title = "Blaze", flags = 16, spell = 30541,
      body = "Magtheridon ignites patches of fire beneath random players that burn anyone standing in them. Move out of the flames to avoid rapid damage." },
    { title = "Debris", flags = 16, spell = 30631,
      body = "In the final phase the ceiling collapses, raining debris that deals heavy damage where it lands and knocks players down. Watch for the falling markers and move away." },
    { title = "Shadow Bolt Volley", flags = 32, spell = 30510,
      body = "The Hellfire Channelers restraining Magtheridon barrage the raid with shadow bolts. They must be killed to free him, but doing so releases him into combat." },
    { title = "Soul Transfer", flags = 4, spell = 30531,
      body = "When a Hellfire Channeler dies it channels its remaining life into the others, healing the surviving Channelers unless they are brought down close together." },
  },
  -- Serpentshrine Cavern
  [1567] = { -- Hydross the Unstable
    { title = "Elemental Transition", flags = 32, spell = 36459,
      body = "Whenever Hydross is pulled across the water's edge he switches between his frost and corrupted nature aspects, resetting his marks and spawning a wave of Pure or Tainted Spawn of Hydross that must be picked up and killed." },
    { title = "Mark of Hydross", flags = 129, spell = 38218,
      body = "In his frost aspect Hydross applies a stacking mark to his current target that steadily increases the frost damage they take, forcing a tank swap or an aspect transition before the stacks become lethal." },
    { title = "Mark of Corruption", flags = 129, spell = 38230,
      body = "In his corrupted nature aspect Hydross applies a stacking mark that increases the nature damage the tank takes, the mirror of Mark of Hydross and the reason the fight is tanked with two tanks." },
    { title = "Water Tomb", flags = 128, spell = 38235,
      body = "While in his frost aspect Hydross entombs random players in ice, dealing frost damage over time to them and nearby allies." },
    { title = "Vile Sludge", flags = 16, spell = 38246,
      body = "In his corrupted aspect Hydross afflicts a random player with a heavy nature damage-over-time effect that spreads to anyone nearby, so afflicted players must move away from the raid." },
  },
  [1568] = { -- The Lurker Below
    { title = "Spout", flags = 16, spell = 37431,
      body = "The Lurker Below rears up and sweeps a rotating jet of water around the room, knocking back and heavily damaging anyone caught in its path. Players must dive underwater to avoid it." },
    { title = "Submerge", flags = 32, spell = 28819,
      body = "Periodically the Lurker submerges beneath the water and summons Coilfang Guardians and Coilfang Ambushers to attack the raid until he resurfaces." },
    { title = "Geyser", flags = 0, spell = 37478,
      body = "The Lurker erupts a geyser of water beneath a random player, flinging them into the air and dealing frost damage on landing." },
    { title = "Whirl", flags = 0, spell = 37660,
      body = "The Lurker spins violently, striking and knocking back all players within melee range." },
    { title = "Water Bolt", flags = 0, spell = 37138,
      body = "If no target is within melee range the Lurker hurls water bolts at distant players for frost damage." },
  },
  [1569] = { -- Leotheras the Blind
    { title = "Metamorphosis", flags = 32, spell = 37673,
      body = "Leotheras alternates between his elf and demon forms. In demon form he stops meleeing and instead bombards the raid with Chaos Blast, requiring a dedicated warlock tank." },
    { title = "Whirlwind", flags = 16, spell = 37640,
      body = "In his elf form Leotheras periodically whirlwinds, dealing lethal melee damage to everyone nearby and switching to random targets, so players must spread and range him during the spin." },
    { title = "Chaos Blast", flags = 16, spell = 37674,
      body = "In demon form Leotheras repeatedly casts Chaos Blast at his target, applying a stacking fire damage-over-time that quickly becomes deadly to anyone but a resistant warlock tank." },
    { title = "Insidious Whisper", flags = 32, spell = 37676,
      body = "Leotheras marks several players with Insidious Whisper, summoning an Inner Demon beside each. The targeted player must kill their own demon before the debuff expires or be feared for the remainder of the fight." },
    { title = "Berserk", flags = 2048, spell = 27680,
      body = "If Leotheras is not defeated in time he goes Berserk, gaining a massive attack and damage increase that quickly wipes the raid." },
  },
  [1570] = { -- Fathom-Lord Karathress
    { title = "Cataclysmic Bolt", flags = 16, spell = 38441,
      body = "Karathress hurls a Cataclysmic Bolt at a random player, dealing damage equal to roughly half their current health and requiring immediate healing." },
    { title = "Blessing of the Tides", flags = 32, spell = 38449,
      body = "As each of his three Fathom-Guard advisors dies, Karathress absorbs their power and grows far more dangerous, so the advisors' kill order and their abilities dictate the whole encounter." },
    { title = "Sear Nova", flags = 16, spell = 38445,
      body = "Karathress unleashes Sear Nova, a burst of fire damage striking players around his current target." },
    { title = "Sharkkis: Summon Beasts", flags = 32, spell = 38433,
      body = "The advisor Sharkkis summons a Fathom Lurker or Fathom Sporebat pet and enters Bestial Wrath, and Karathress inherits this beast-summoning power if Sharkkis is not killed first." },
    { title = "Caribdis: Healing Wave", flags = 68, spell = 38330,
      body = "The advisor Caribdis casts a large Healing Wave on her allies that must be interrupted, and also drops damaging cyclones and a knocking-back Tidal Surge." },
    { title = "Tidalvess: Totems & Frost Shock", flags = 0, spell = 38234,
      body = "The advisor Tidalvess drops Spitfire, Poison Cleansing and Earthbind totems and chills players with Frost Shock; his totems should be destroyed quickly." },
  },
  [1571] = { -- Morogrim Tidewalker
    { title = "Watery Grave", flags = 48, spell = 38028,
      body = "Morogrim teleports random players into water pools around the room and spawns Water Globules that home in on them and explode for heavy frost damage." },
    { title = "Murloc Onslaught", flags = 32, spell = 37766,
      body = "At intervals, and again when he reaches low health, Morogrim summons a large wave of Tidewalker murlocs that swarm the raid and must be controlled with area damage." },
    { title = "Earthquake", flags = 32, spell = 37764,
      body = "Below roughly 25 percent health Morogrim repeatedly casts Earthquake, dealing raid-wide nature damage and briefly stunning players while a final murloc wave pours in." },
    { title = "Tidal Wave", flags = 1, spell = 37730,
      body = "Morogrim smashes the ground in front of him with a Tidal Wave, dealing heavy frontal damage and knocking back everyone in the cone, so only the tank should stand before him." },
    { title = "Water Globules", flags = 32, spell = 37854,
      body = "Players trapped by Watery Grave are chased by Water Globules that explode on contact; ranged players should destroy the globules before they reach their targets." },
  },
  [1572] = { -- Lady Vashj
    { title = "Tainted Elementals & Shield Generators", flags = 32, spell = 38139,
      body = "During phase two Vashj becomes immune behind four Shield Generators. Tainted Elementals drop Tainted Cores that players must relay hand-to-hand to destroy each generator and expose her again." },
    { title = "Shock Blast", flags = 16, spell = 38509,
      body = "Vashj blasts a random nearby player with Shock Blast, dealing lethal nature damage and stunning them, which must be healed through or avoided by staying at range." },
    { title = "Entangle", flags = 32, spell = 38316,
      body = "In phase two Vashj entangles the entire raid in roots, holding players in place while the adds and spore mechanics threaten them." },
    { title = "Static Charge", flags = 128, spell = 38280,
      body = "Vashj afflicts random players with Static Charge, a magic debuff that deals periodic nature damage to the target and everyone near them, forcing afflicted players to spread out." },
    { title = "Toxic Spores", flags = 544, spell = 38574,
      body = "The Coilfang Striders that appear in phase two drop Toxic Spores across the floor; standing in them inflicts stacking poison damage, so players must keep moving to clear ground." },
    { title = "Poison Bolt Volley", flags = 512, spell = 0,
      body = "Vashj rains a volley of poison bolts across the raid, inflicting nature damage-over-time on multiple players that healers must top off." },
  },
  -- The Eye
  [1573] = { -- Al'ar
    { title = "Flame Quills", flags = 16, spell = 34229,
      body = "Al'ar flies to the center platform and unleashes a ring of flame quills in every direction, blanketing the room in Fire damage. Players must position between the outgoing waves to survive." },
    { title = "Flame Buffet", flags = 128, spell = 34121,
      body = "Any player within melee range is struck by Flame Buffet, applying a stacking Fire damage-over-time debuff that intensifies the longer they remain close." },
    { title = "Dive Bomb", flags = 16, spell = 35181,
      body = "In the second phase Al'ar soars into the air and dive bombs a random location, dealing massive Fire damage to anyone nearby and scorching the ground on impact." },
    { title = "Melt Armor", flags = 1, spell = 35410,
      body = "Al'ar melts the armor of its current target, sharply reducing its armor and increasing the physical damage it takes for the duration." },
    { title = "Ember Blast", flags = 48, spell = 34341,
      body = "When its health is depleted at the end of the first phase, Al'ar erupts in an Ember Blast that deals heavy Fire damage to the entire raid before it is reborn to continue the encounter." },
    { title = "Ember of Al'ar", flags = 32, spell = 41824,
      body = "Al'ar spawns small phoenix Embers that assail the raid; if one reaches Al'ar's remains it is consumed to heal and revive the phoenix god." },
  },
  [1574] = { -- Void Reaver
    { title = "Arcane Orb", flags = 16, spell = 34172,
      body = "Void Reaver launches a slow-moving Arcane Orb at a distant player that detonates on contact for lethal Arcane damage. Ranged players must spread and sidestep the incoming orbs." },
    { title = "Pounding", flags = 16, spell = 34162,
      body = "Void Reaver pounds the ground, dealing heavy Arcane damage to all players within a wide radius. Anyone caught in range should be topped off before it lands." },
    { title = "Knock Away", flags = 1, spell = 25778,
      body = "Void Reaver strikes his current target, hurling them backward and reducing their threat, forcing the tank to re-establish position and aggro." },
    { title = "Enrage", flags = 2048, spell = 26662,
      body = "After roughly ten minutes Void Reaver goes berserk, drastically increasing his damage and quickly overwhelming the raid." },
  },
  [1575] = { -- High Astromancer Solarian
    { title = "Wrath of the Astromancer", flags = 16, spell = 42783,
      body = "Solarian marks a random player with an Arcane bomb that, after a short delay, detonates for massive Arcane damage and knocks back everyone nearby. The target must run clear of the raid before it explodes." },
    { title = "Blinding Light", flags = 0, spell = 33009,
      body = "Solarian periodically bathes the room in Blinding Light, dealing Arcane damage to the entire raid and keeping healers under steady pressure." },
    { title = "Arcane Missiles", flags = 0, spell = 39414,
      body = "Solarian channels a barrage of Arcane Missiles at a random player, inflicting rapid Arcane damage over the duration of the channel." },
    { title = "Split", flags = 32, spell = 0,
      body = "Solarian splits into three identical copies and vanishes, summoning waves of Solarium Agents and Priests around the room before the real Solarian reappears to attack." },
    { title = "Voidwalker Form", flags = 32, spell = 0,
      body = "At low health Solarian transforms into a towering voidwalker, abandoning her spells for a devastating melee assault that must be tanked and burned down." },
  },
  [1576] = { -- Kael'thas Sunstrider
    { title = "Kael'thas's Advisors", flags = 32, spell = 0,
      body = "Before engaging directly, Kael'thas sends his four advisors against the raid one after another, each with its own abilities, followed by his reanimated legendary weapons." },
    { title = "Summon Legendary Weapons", flags = 32, spell = 36976,
      body = "Kael'thas animates his seven enchanted weapons and hurls them into the fight, each attacking the raid until it is destroyed." },
    { title = "Pyroblast", flags = 80, spell = 36819,
      body = "Kael'thas channels a long Pyroblast that deals lethal Fire damage to its target. The cast must be interrupted or broken by line of sight before it completes." },
    { title = "Flame Strike", flags = 16, spell = 36735,
      body = "Kael'thas conjures a Flame Strike on a targeted area that erupts after a short delay, dealing heavy Fire damage and leaving a burning patch. Move out of the marked ground." },
    { title = "Mind Control", flags = 32, spell = 36797,
      body = "Kael'thas seizes control of several players, turning them against their allies until the effect is broken or expires." },
    { title = "Gravity Lapse", flags = 48, spell = 35941,
      body = "In the final phase Kael'thas removes gravity, sending the raid floating helplessly into the air while Nether Beams and Nether Vapor hunt down drifting players." },
  },
  -- The Battle for Mount Hyjal
  [1577] = { -- Rage Winterchill
    { title = "Icebolt", flags = 128, spell = 31249,
      body = "Rage Winterchill hurls a bolt of ice at a random player, encasing them in frost and dealing heavy frost damage over time while they are frozen in place." },
    { title = "Death and Decay", flags = 16, spell = 31258,
      body = "He blankets an area beneath the raid with unholy energy, inflicting rapid ticking damage to anyone standing within it. Move out of the affected ground immediately." },
    { title = "Frost Nova", flags = 128, spell = 31250,
      body = "A burst of frost roots all nearby players in ice and deals frost damage, briefly locking melee in place near him." },
    { title = "Frost Armor", flags = 1, spell = 31256,
      body = "Winterchill shrouds himself in frost armor, chilling and slowing the attack speed of any who strike him in melee." },
  },
  [1578] = { -- Anetheron
    { title = "Inferno", flags = 48, spell = 31299,
      body = "Anetheron summons an Infernal that crashes down from the sky, stunning and burning players near its impact before it rises to fight as an add. Kill it quickly and avoid the landing point." },
    { title = "Carrion Swarm", flags = 4, spell = 31306,
      body = "A swarm of bats erupts in a frontal cone, dealing shadow damage and reducing the healing received by everyone it strikes." },
    { title = "Sleep", flags = 128, spell = 31298,
      body = "He lulls a random player into a magical slumber, incapacitating them until they take damage or the effect is dispelled." },
    { title = "Vampiric Aura", flags = 0, spell = 31317,
      body = "Anetheron radiates a vampiric aura that heals him and his infernals for a portion of the damage they deal to the raid." },
  },
  [1579] = { -- Kaz'rogal
    { title = "Mark of Kaz'rogal", flags = 272, spell = 31447,
      body = "Kaz'rogal curses random players, rapidly draining their mana. When a marked player's mana is fully depleted, the mark detonates for massive damage and spreads to nearby allies. Remove the curse where possible." },
    { title = "Cripple", flags = 129, spell = 31477,
      body = "A debilitating hex slows a target's melee attack speed and movement while reducing its damage, punishing tanks and melee." },
    { title = "Malevolent Cleave", flags = 1, spell = 31436,
      body = "He delivers a savage cleave to the tank and anyone standing in front of him, dealing heavy physical damage." },
    { title = "War Stomp", flags = 0, spell = 31480,
      body = "Kaz'rogal stomps the ground, stunning nearby players for several seconds." },
  },
  [1580] = { -- Azgalor
    { title = "Doom", flags = 48, spell = 31347,
      body = "Azgalor afflicts a random player with Doom; after a short delay the curse slays them and a Lesser Doomguard erupts from the corpse to join the fight." },
    { title = "Rain of Fire", flags = 16, spell = 31340,
      body = "He calls down fire over a targeted area, inflicting heavy fire damage to anyone caught within it. Move clear of the flames." },
    { title = "Howl of Azgalor", flags = 4, spell = 31344,
      body = "A booming howl silences all nearby players for several seconds, cutting off casters and healers." },
    { title = "Cleave", flags = 1, spell = 31345,
      body = "Azgalor cleaves the tank and players in front of him for heavy physical damage." },
  },
  [1581] = { -- Archimonde
    { title = "Air Burst", flags = 16, spell = 32014,
      body = "Archimonde hurls players high into the air, and the resulting fall can be fatal. Use the Tears of the Goddess (Ancient Gem) to conjure a wisp that safely lowers you to the ground." },
    { title = "Finger of Death", flags = 16, spell = 31984,
      body = "He instantly annihilates any player who strays too far from the raid. Stay within range of the group at all times." },
    { title = "Doomfire", flags = 48, spell = 31945,
      body = "Archimonde spawns wandering Doomfire that drifts across the platform, leaving a trail of flame that deals severe damage. Watch its movement and keep away." },
    { title = "Fear", flags = 128, spell = 31970,
      body = "A wave of terror causes nearby players to flee in panic, scattering them toward the deadly edges of the platform. Dispel or counter the fear promptly." },
    { title = "Grip of the Legion", flags = 128, spell = 31972,
      body = "He curses a random player with fel energy that inflicts nature damage over time until removed." },
    { title = "Soul Charge", flags = 32, spell = 32054,
      body = "Each time a player dies, Archimonde absorbs their soul and later unleashes a Soul Charge, dealing damage to nearby players based on the fallen's class. Minimize deaths to limit these bursts." },
  },
  -- Sunwell Plateau
  [1591] = { -- Kalecgos
    { title = "Spectral Blast", flags = 32, spell = 44869,
      body = "Kalecgos blasts an area of the floor, banishing players caught in it into the Spectral Realm where they must help slay Sathrovarr the Corruptor before they are returned to the physical world." },
    { title = "Arcane Buffet", flags = 128, spell = 45018,
      body = "Kalecgos wracks the raid with arcane energy, applying a stacking debuff that steadily increases the arcane damage each player takes for the rest of the fight." },
    { title = "Frost Breath", flags = 16, spell = 44799,
      body = "The dragon exhales a wide cone of frost before him, inflicting heavy frost damage to everyone standing in the frontal breath." },
    { title = "Tail Lash", flags = 1, spell = 45122,
      body = "Kalecgos sweeps his tail behind him, damaging and dazing any players caught to his rear." },
    { title = "Corrupting Strike", flags = 1, spell = 45029,
      body = "In the Spectral Realm, Sathrovarr the Corruptor strikes his current target, adding a burst of shadow damage on top of his melee blows." },
    { title = "Shadow Bolt Volley", flags = 0, spell = 45031,
      body = "Sathrovarr looses a volley of shadow bolts that strikes every player fighting him within the Spectral Realm." },
    { title = "Curse of Boundless Agony", flags = 256, spell = 45032,
      body = "Sathrovarr afflicts a player with a curse whose damage escalates rapidly over time. It must be removed or it will eventually become fatal, jumping to a nearby player if the victim dies." },
  },
  [1592] = { -- Brutallus
    { title = "Meteor Slash", flags = 17, spell = 45150,
      body = "Brutallus cleaves a wide frontal arc, splitting the enormous fire damage among all players in front of him and leaving a stacking vulnerability that increases the fire damage they take. The raid stacks into two groups to share it." },
    { title = "Burn", flags = 16, spell = 45141,
      body = "Brutallus ignites a random player with a burning debuff that deals mounting fire damage and spreads to anyone standing too close, forcing afflicted players to spread out." },
    { title = "Stomp", flags = 1, spell = 45185,
      body = "Brutallus stomps the ground, striking his tank for heavy physical damage and briefly interrupting spellcasting." },
    { title = "Berserk", flags = 2048, spell = 26662,
      body = "After roughly six minutes Brutallus goes berserk, gaining a massive damage and haste increase that quickly wipes any raid that has not yet defeated him." },
  },
  [1593] = { -- Felmyst
    { title = "Gas Nova", flags = 16, spell = 45855,
      body = "Felmyst releases a nova of noxious gas around herself, dealing heavy damage to all players in melee range." },
    { title = "Encapsulate", flags = 16, spell = 45665,
      body = "Felmyst seals a random player inside a sphere of corrosive gas that deals escalating damage and pulls them into the air, harming allies who remain nearby." },
    { title = "Corrosion", flags = 1, spell = 45866,
      body = "Felmyst spits corrosive fluid at her tank, sharply reducing the target's armor for the duration of the debuff." },
    { title = "Noxious Fumes", flags = 128, spell = 47002,
      body = "A lingering fume aura periodically wracks the entire raid with poison damage throughout the encounter." },
    { title = "Fog of Corruption", flags = 32, spell = 45717,
      body = "Once airborne, Felmyst lays down a creeping fog of corruption; any player it touches is mind-controlled and turned against the raid until freed." },
    { title = "Demonic Vapor", flags = 16, spell = 45399,
      body = "During her flight phase Felmyst chases a player, trailing a stream of demonic vapor across the ground that deals lethal damage to anyone standing in it." },
  },
  [1594] = { -- The Eredar Twins
    { title = "Conflagration", flags = 128, spell = 45342,
      body = "Grand Warlock Alythess sets a random player ablaze, dealing periodic fire damage and disorienting them. The magic effect can be dispelled to end it early." },
    { title = "Blaze", flags = 16, spell = 45235,
      body = "Alythess scorches the ground beneath players, leaving patches of blaze that inflict rapid fire damage to anyone who stands in them." },
    { title = "Pyrogenics", flags = 0, spell = 45230,
      body = "Alythess radiates an aura that increases the fire damage taken by all nearby players, amplifying her other fire abilities." },
    { title = "Shadow Nova", flags = 16, spell = 45329,
      body = "Lady Sacrolash unleashes a burst of shadow energy that deals massive shadow damage and knocks back every player in the raid." },
    { title = "Shadowfury", flags = 16, spell = 45270,
      body = "Sacrolash calls down a shadowfury at a targeted location, stunning and heavily damaging players caught within it." },
    { title = "Dark Flame", flags = 48, spell = 45345,
      body = "A player struck by both Alythess's flame and Sacrolash's shadow attacks is branded with Dark Flame, a lethal combined debuff. The twins share a health pool and enrage, so they must be brought down together." },
  },
  [1595] = { -- M'uru
    { title = "Negative Energy", flags = 16, spell = 46009,
      body = "M'uru fires beams of negative energy that arc to the nearest players, dealing heavy shadow damage. Positioning is used to control who absorbs the beams." },
    { title = "Dark Fiends", flags = 32, spell = 45996,
      body = "M'uru opens zones of darkness that spawn Dark Fiends; if not killed quickly they detonate, damaging and silencing nearby players." },
    { title = "Summon Void Sentinels", flags = 32, spell = 45988,
      body = "M'uru calls Void Sentinels into the fight, powerful adds that must be tanked and killed while the raid manages the rest of the encounter." },
    { title = "Summon Sunblade Berserkers", flags = 32, spell = 46037,
      body = "Portals disgorge waves of Sunblade Berserkers and Fury Mages that pour into the room and must be controlled and cut down." },
    { title = "Black Hole", flags = 48, spell = 46282,
      body = "In his second form as Entropius, the boss spawns singularities that pull players toward them and inflict lethal shadow damage, forcing constant repositioning." },
  },
  [1596] = { -- Kil'jaeden
    { title = "Soul Flay", flags = 1, spell = 45442,
      body = "Kil'jaeden channels a beam of shadow at his tank, dealing sustained shadow damage and slowing the target." },
    { title = "Legion Lightning", flags = 0, spell = 45664,
      body = "Kil'jaeden strikes a player with fel lightning that arcs onward to additional nearby players, encouraging the raid to stay spread." },
    { title = "Fire Bloom", flags = 16, spell = 45641,
      body = "Kil'jaeden brands the raid with Fire Bloom, burning any afflicted player who moves, forcing them to stand still until it fades." },
    { title = "Darkness of a Thousand Souls", flags = 16, spell = 46605,
      body = "Kil'jaeden channels a growing storm of shadow, culminating in a raid-wide burst of heavy shadow damage that the healers must prepare for." },
    { title = "Sinister Reflection", flags = 32, spell = 45892,
      body = "Kil'jaeden conjures shadowy reflections of random players that mimic their class abilities and must be dealt with alongside the boss." },
    { title = "Armageddon", flags = 48, spell = 45921,
      body = "In the final phase Kil'jaeden rains flaming meteors across the platform. Players channel Anveena's power through the Blaze of the Heavens shield to survive the onslaught and weaken him." },
  },
}

-- ===== WRATH OF THE LICH KING (was wotlk_abilities.lua) =====

-- Ability sections for the WotLK RAID bosses the
-- retail DB2 extract (wotlk_data.lua) carries no sections for: Naxxramas, Vault of Archavon,
-- Obsidian Sanctum, Eye of Eternity, Trial of the Crusader, Onyxia's Lair, Icecrown Citadel,
-- Ruby Sanctum and Algalon. Taken from DragonUI_NewEra's hand-seeded AbilitiesWotLK.lua
-- (2026-09-05) and re-keyed from its placeholder encounter ids onto OUR JournalEncounter ids by
-- instance + boss name (tools: scratchpad abilport.py). GENERATED — regenerate rather than edit.
--
-- Provenance (per the source's header): ~82 encounters were seeded from a Wowhead WotLK tooltip
-- export (body text PARAPHRASED, `spell` = the real spellID from the Wowhead link); the rest are
-- hand-written from general encounter knowledge with spell=0. Flags use the journal's bit scheme:
-- Tank 1, Heal 4, Deadly 16, Important 32, Interrupt 64, Magic 128, Curse 256, Poison 512,
-- Disease 1024, Enrage 2048, Bleed 8192. No icon FDIDs — the renderer resolves the spell's icon.
--
-- Overlay: merged into EJ.ej.DATA at load into encounters that still have no sections (a future
-- DB2 regen that brings real sections wins automatically) PLUS the FORCE set below, where the
-- NewEra seed deliberately replaces the DB2 sections. Loads after wotlk_data.lua.

-- Encounters whose existing DB2 sections are REPLACED: retail's Pit of Saron is the post-rework
-- fight with new 126xxxx spells, not the 3.3.5 one. (Ulduar keeps its retail tree; its "Section N"
-- placeholders are filled by spellID in the PLACEHOLDER SECTION TEXT block below.)
local FORCE = { [608]=true, [609]=true, [610]=true }

local WOTLK = {
  -- Pit of Saron (hand-written; spell ids from AzerothCore's PitOfSaron boss scripts)
  [608] = { -- Forgemaster Garfrost
    { title = "Permafrost", flags = 16, spell = 70326,
      body = "Garfrost radiates an aura of cold that stacks on every player in his line of sight, inflicting Frost damage and slowing them. Break line of sight behind a saronite boulder to clear the stacks." },
    { title = "Throw Saronite", flags = 32, spell = 68788,
      body = "Hurls a chunk of saronite at a random player's location, inflicting Physical damage and stunning anyone it hits. The boulder stays on the ground and can be used to hide from Permafrost." },
    { title = "Thundering Stomp", flags = 0, spell = 68771,
      body = "At 66% and 33% health Garfrost stomps the ground, inflicting Physical damage to nearby players, then leaps to the forge." },
    { title = "Forge Frostborn Blade", flags = 1, spell = 68774,
      body = "At 66% health Garfrost forges a saronite blade, increasing his melee damage and gaining Chilling Wave." },
    { title = "Chilling Wave", flags = 1, spell = 68778,
      body = "While wielding the blade, Garfrost sends a wave of frost at his target, inflicting Frost damage to players in front of him." },
    { title = "Forge Frostborn Mace", flags = 1, spell = 68785,
      body = "At 33% health Garfrost forges a saronite mace, further increasing his melee damage and gaining Deep Freeze." },
    { title = "Deep Freeze", flags = 128, spell = 70381,
      body = "While wielding the mace, Garfrost encases a random player in ice, stunning them and inflicting Frost damage over time." },
  },
  [609] = { -- Ick and Krick
    { title = "Mighty Kick", flags = 1, spell = 69021,
      body = "Ick kicks his current target, inflicting heavy Physical damage and knocking them back." },
    { title = "Pursuit", flags = 32, spell = 68987,
      body = "Krick directs Ick to chase a random player for several seconds, ignoring threat. The target should run away from Ick." },
    { title = "Poison Nova", flags = 16, spell = 68989,
      body = "Ick gathers poison for several seconds, then releases it in a nova that inflicts heavy Nature damage to all nearby players. Move away from Ick before the cast finishes." },
    { title = "Explosive Barrage", flags = 32, spell = 69012,
      body = "Ick is stunned while Krick channels a barrage of exploding orbs that appear beneath players. Each orb grows and then explodes, inflicting Fire damage to anyone close by. Keep moving away from the orbs." },
    { title = "Toxic Waste", flags = 512, spell = 69024,
      body = "Krick throws toxic waste at a random player, leaving a pool that inflicts Nature damage to players standing in it." },
    { title = "Shadow Bolt", flags = 0, spell = 69028,
      body = "Krick hurls a bolt of shadow at a random player, inflicting Shadow damage." },
  },
  [610] = { -- Scourgelord Tyrannus
    { title = "Overlord's Brand", flags = 32, spell = 69172,
      body = "Tyrannus brands a player. While branded, any damage the player deals is also dealt to Tyrannus's target, and any healing the player does heals Tyrannus. The branded player should stop attacking and healing." },
    { title = "Forceful Smash", flags = 1, spell = 69155,
      body = "Tyrannus smashes his target, inflicting heavy Physical damage and knocking them back." },
    { title = "Unholy Power", flags = 1, spell = 69167,
      body = "Tyrannus empowers himself, greatly increasing his melee damage for a short time. The tank should use defensive cooldowns." },
    { title = "Mark of Rimefang", flags = 32, spell = 69275,
      body = "Tyrannus marks a player for Rimefang. The frost wyrm follows up with Hoarfrost on the marked player." },
    { title = "Hoarfrost", flags = 16, spell = 69246,
      body = "Rimefang breathes frost at the marked player's location, inflicting Frost damage and freezing players caught in the blast." },
    { title = "Icy Blast", flags = 16, spell = 69232,
      body = "Rimefang fires an icy blast at a random player's location, inflicting Frost damage and leaving a patch of ice that slows players standing in it." },
  },
  -- Vault of Archavon
  [1597] = { -- Archavon the Stone Watcher
    { title = "Crush", flags = 1, spell = 0,
      body = "A heavy melee strike against his current target that also lightly damages nearby allies — the tank should expect a steady stream of large hits." },
    { title = "Rock Shards", flags = 16, spell = 58689,
      body = "Shards of stone erupt beneath random players, dealing Physical damage to anyone caught in the blast." },
    { title = "Stomp", flags = 16, spell = 60880,
      body = "Stomps the ground, knocking back and damaging everyone in the room — a simple positioning check more than a true mechanic." },
  },
  [1598] = { -- Emalon the Storm Watcher
    { title = "Lightning Nova", flags = 16, spell = 59835,
      body = "Releases a burst of Nature damage across the entire room, hitting everyone regardless of position." },
    { title = "Overcharge", flags = 32, spell = 0,
      body = "Empowers his three Tempest Minions, sharply increasing the damage of their lightning attacks — killing a minion quickly removes a third of the incoming damage." },
  },
  [1599] = { -- Koralon the Flame Watcher
    { title = "Flame Breath", flags = 16, spell = 0,
      body = "Breathes a cone of fire in front of him, dealing heavy Fire damage to anyone caught in front of Koralon." },
    { title = "Meteor Fists", flags = 16, spell = 66725,
      body = "Slams the ground with his fists, sending fire spreading outward from the impact — melee should be ready to step out and back in." },
    { title = "Burning Aura", flags = 16, spell = 0,
      body = "The ground beneath and around Koralon continuously burns, punishing players who stay in melee range instead of managing their positioning." },
  },
  [1600] = { -- Toravon the Ice Watcher
    { title = "Frozen Orb", flags = 16, spell = 72092,
      body = "Launches a slow-moving orb of ice that damages and chills anyone it passes through — sidestep its path rather than tanking the hit." },
    { title = "Encase in Ice", flags = 16, spell = 0,
      body = "Traps a player in a block of ice, immobilizing them until it's broken or expires." },
    { title = "Fury of the Ice Watcher", flags = 2048, spell = 0,
      body = "Toravon periodically empowers himself with the room's frost pillars, hitting harder for a duration — a burn window the raid should be prepared to heal through." },
  },
  -- Naxxramas
  [1601] = { -- Anub'Rekhan
    { title = "Impale", flags = 16, spell = 28783,
      body = "Spikes erupt from the earth in a line, dealing heavy Physical damage and launching anyone hit into the air with a stun." },
    { title = "Locust Swarm", flags = 16, spell = 28785,
      body = "Releases a swarm of locusts that slows Anub'Rekhan and silences and damages everyone nearby — casters lose the ability to act while it's up." },
    { title = "Summon Crypt Guards", flags = 32, spell = 0,
      body = "Calls in a Crypt Guard that attacks players and stacks a bleed effect; keeping it off the raid's ranged and healers matters more than burning it down instantly." },
  },
  [1602] = { -- Grand Widow Faerlina
    { title = "Poison Bolt Volley", flags = 512, spell = 28796,
      body = "Showers every nearby enemy with poison bolts, dealing instant Nature damage followed by a lingering damage-over-time tick." },
    { title = "Rain of Fire", flags = 16, spell = 28794,
      body = "Calls down fire on a targeted area, punishing anyone who stays inside the zone for its duration." },
    { title = "Frenzy", flags = 2048, spell = 28798,
      body = "Doubles her physical damage and speeds her attacks — Faerlina's adds must be mind-controlled to silence her before this triggers, or the tank needs strong cooldowns to survive it." },
    { title = "Widow's Embrace", flags = 32, spell = 28790,
      body = "Sacrificing a captive Worshipper silences Faerlina's Nature spells and prevents her Frenzy for a time — a defensive tool the encounter is built around using." },
  },
  [1603] = { -- Maexxna
    { title = "Web Wrap", flags = 16, spell = 28622,
      body = "Wraps a random player in a sticky cocoon and hauls them to the wall, dealing Nature damage every second until the web is destroyed." },
    { title = "Web Spray", flags = 16, spell = 28841,
      body = "Sprays webbing across the whole room, stunning and damaging everyone caught in the open." },
    { title = "Necrotic Poison", flags = 512, spell = 28776,
      body = "A deadly poison that reduces all healing received by the target by a huge margin for half a minute — the tank needs external cooldowns or a swap to survive it." },
  },
  [1604] = { -- Noth the Plaguebringer
    { title = "Curse of the Plaguebringer", flags = 256, spell = 29213,
      body = "Curses nearby players; if it isn't dispelled within ten seconds, it erupts for heavy Shadow damage to the cursed player and everyone near them." },
    { title = "Blink", flags = 32, spell = 29210,
      body = "Teleports Noth to a new target, clearing all stuns and roots on him and wiping his threat table completely — tanks need to reacquire him fast." },
    { title = "Cripple", flags = 16, spell = 29212,
      body = "Reduces the target's movement speed, attack speed, and strength significantly for the duration." },
    { title = "Summon Skeletons", flags = 32, spell = 0,
      body = "Raises Plagued Warriors and Skeletons from the balcony floor plates to assault the raid; these need to be cleared alongside Noth himself." },
  },
  [1605] = { -- Heigan the Unclean
    { title = "Eruption", flags = 16, spell = 29371,
      body = "Erupts specific floor quadrants with toxic sludge in a rolling pattern — the well-known 'Heigan dance' where the raid must dodge each wave in sequence." },
    { title = "Spell Disruption", flags = 128, spell = 29310,
      body = "An aura that triples the cast time of every nearby enemy's spells, punishing casters who try to stand and nuke through the dance phase." },
    { title = "Decrepit Fever", flags = 1024, spell = 29998,
      body = "Afflicts nearby players with a heavy fever that deals Nature damage and drains Stamina — a reason to keep some distance during the tank-and-spank phase." },
  },
  [1606] = { -- Loatheb
    { title = "Necrotic Aura", flags = 4, spell = 29184,
      body = "A deathly pulse that blocks all healing received by the raid for the encounter's duration — direct heals must be timed for the brief windows between casts, or absorbed with cooldowns." },
    { title = "Deathbloom", flags = 16, spell = 29865,
      body = "Deals Shadow damage over several seconds, then blooms for a large final hit when it expires — spread out before it detonates." },
    { title = "Inevitable Doom", flags = 256, spell = 29204,
      body = "A terminal curse on a random player that deals heavy Shadow damage after ten seconds; there's no way to remove it, only heal or cooldown through the hit." },
    { title = "Summon Spores", flags = 32, spell = 29234,
      body = "Plague Spores drift toward the raid and, when killed, burst into a cloud that boosts critical strike chance and drops threat for anyone standing in it — useful for DPS to pop deliberately." },
  },
  [1607] = { -- Instructor Razuvious
    { title = "Unbalancing Strike", flags = 1, spell = 26613,
      body = "A heavy strike against his target that also cuts their defense skill, making follow-up hits land harder." },
    { title = "Disrupting Shout", flags = 64, spell = 29107,
      body = "A wide interrupt-and-silence shout that locks out spellcasting for anyone caught nearby." },
    { title = "Jagged Knife", flags = 8192, spell = 55550,
      body = "Throws a knife that deals Physical damage and opens a bleeding wound that ticks for several seconds." },
  },
  [1608] = { -- Gothik the Harvester
    { title = "Harvest Soul", flags = 512, spell = 28679,
      body = "Drains souls from nearby players, dealing Shadow damage and growing stronger with each soul taken — don't let Gothik linger uncontested on the living side." },
    { title = "Unholy Aura", flags = 128, spell = 28350,
      body = "Pulses unholy energy that damages everyone in the room every couple of seconds, on top of the waves of undead spilling in from both sides of the gate." },
  },
  [1609] = { -- The Four Horsemen
    { title = "Unholy Shadow", flags = 128, spell = 28863,
      body = "Strikes a target with dark magic for a large initial hit followed by a lingering Shadow damage-over-time." },
    { title = "Holy Wrath", flags = 128, spell = 28883,
      body = "Strikes a target with Holy energy that then jumps on to nearby allies, spreading damage across whoever is stacked together." },
    { title = "Void Zone", flags = 16, spell = 28865,
      body = "Drops a damaging void zone on the ground beneath a target; move it off the raid immediately." },
    { title = "Meteor", flags = 16, spell = 28884,
      body = "Calls down a meteor that splits heavy Fire damage among everyone within its blast radius — spread out to soften the hit." },
  },
  [1610] = { -- Patchwerk
    { title = "Hateful Strike", flags = 1, spell = 28308,
      body = "Slams the melee-range player with the highest current health for extreme Physical damage, then resets its target list — tanks trade this hit back and forth." },
    { title = "Frenzy", flags = 2048, spell = 28131,
      body = "Doubles Patchwerk's physical damage and speeds up his attacks for half a minute; healers should be ready for the tank swap and burn window." },
    { title = "Berserk", flags = 2048, spell = 26662,
      body = "If the enrage timer expires, Patchwerk's damage and speed spike catastrophically — this is effectively an unsurvivable wipe condition, not a mechanic to heal through." },
  },
  [1611] = { -- Grobbulus
    { title = "Poison Cloud", flags = 512, spell = 28240,
      body = "Leaves a thick, spreading cloud of toxic gas behind him that damages anyone standing inside — keep moving the fight away from old clouds." },
    { title = "Mutating Injection", flags = 512, spell = 28169,
      body = "Injects a player with a toxin that explodes after several seconds (or on dispel), leaving a fresh poison cloud on the ground — run the injected player away from the raid before it pops." },
    { title = "Slime Spray", flags = 16, spell = 28157,
      body = "Sprays a cone of toxic slime in front of him and spawns a Fallout Slime; ranged players should avoid standing directly ahead of Grobbulus." },
  },
  [1612] = { -- Gluth
    { title = "Mortal Wound", flags = 8192, spell = 29337,
      body = "Stacks a physical wound on the tank that reduces healing received further with each application — tank swaps or heavy cooldowns manage the stacking." },
    { title = "Decimate", flags = 16, spell = 28374,
      body = "Crushes every nearby player and zombie down to a sliver of their maximum health — a burst healers should top the raid off before, not after." },
    { title = "Enrage", flags = 2048, spell = 28371,
      body = "Increases Gluth's physical damage and attack speed for a couple of minutes — expect a harder tanking phase during it." },
  },
  [1613] = { -- Thaddius
    { title = "Polarity Shift", flags = 16, spell = 28089,
      body = "Charges every raid member with a Positive or Negative polarity; standing near someone of the opposite charge deals severe damage to both, so the raid must regroup by matching charge each time it flips." },
    { title = "Chain Lightning", flags = 128, spell = 28090,
      body = "Strikes a target with lightning that arcs on to several nearby players for Nature damage." },
  },
  [1614] = { -- Sapphiron
    { title = "Frost Aura", flags = 16, spell = 28531,
      body = "A constant frost pulse that damages everyone in the room every couple of seconds regardless of position." },
    { title = "Icebolt", flags = 16, spell = 28522,
      body = "Freezes a random player and everyone standing near them in a solid block of ice, dealing Frost damage — spread out to avoid chaining the freeze to others." },
    { title = "Frost Breath", flags = 16, spell = 28524,
      body = "A frontal cone of frost that deals massive damage and freezes anyone caught in front of Sapphiron; only face him away from the raid." },
    { title = "Life Drain", flags = 512, spell = 28542,
      body = "Drains life from a couple of random targets, damaging them and healing Sapphiron in return." },
  },
  [1615] = { -- Kel'Thuzad
    { title = "Frost Blast", flags = 16, spell = 27808,
      body = "Locks a player in a block of ice for heavy Frost damage that then chains on to nearby allies — spread the raid to limit how far the bounce reaches." },
    { title = "Shadow Fissure", flags = 16, spell = 27810,
      body = "Marks a spot on the ground that erupts after a few seconds for massive Shadow damage; move off the marked tile before it goes off." },
    { title = "Detonate Mana", flags = 128, spell = 27819,
      body = "Destabilizes a caster's mana pool so it explodes after several seconds, dealing Arcane damage to everyone nearby based on how much mana they had banked." },
    { title = "Chains of Kel'Thuzad", flags = 32, spell = 28410,
      body = "Enslaves several random players, sharply boosting their damage and turning them against their own raid — crowd control or careful damage is needed to handle the charmed players without killing them." },
  },
  -- The Obsidian Sanctum
  [1616] = { -- Sartharion
    { title = "Flame Tsunami", flags = 16, spell = 57491,
      body = "A wall of fire sweeps across the entire platform, dealing massive Fire damage to anyone it reaches — the raid must move to the safe half of the room in time." },
    { title = "Cleave", flags = 1, spell = 56909,
      body = "Strikes his current target and the nearest allies for boosted melee damage in a frontal cone." },
    { title = "Tail Lash", flags = 16, spell = 56910,
      body = "Swings his tail at anyone standing behind him, dealing Physical damage and stunning them — melee must stay to his sides." },
    { title = "Drake Allies", flags = 32, spell = 0,
      body = "Leaving one or more of Tenebron, Shadron, or Vesperon alive for the fight adds their own auras and breath attacks on top of Sartharion's, sharply raising the difficulty in exchange for better loot." },
  },
  -- The Eye of Eternity
  [1617] = { -- Malygos
    { title = "Arcane Storm", flags = 16, spell = 56172,
      body = "Fires a flurry of arcane missiles at random targets, dealing heavy Arcane damage to each one hit." },
    { title = "Vortex", flags = 16, spell = 56105,
      body = "Pulls the entire raid into the air and spins them, dealing Arcane damage every second for the duration — there's little to do but ride it out." },
    { title = "Power Spark", flags = 32, spell = 56152,
      body = "A glowing orb of energy drifts toward Malygos; if it reaches him his damage output increases substantially, so it should be intercepted and destroyed first." },
    { title = "Surge of Power", flags = 16, spell = 56505,
      body = "Sweeps a beam of concentrated arcane energy across the platform during the drake-combat phase — stay out of the beam's path while flying." },
  },
  -- Trial of the Crusader
  [1618] = { -- The Northrend Beasts
    { title = "Impale (Gormok)", flags = 8192, spell = 66331,
      body = "Gormok the Impaler drives his spear into the target for heavy Physical damage and a stacking bleed that lasts half a minute." },
    { title = "Massive Crash (Icehowl)", flags = 16, spell = 66683,
      body = "Icehowl leaps into the arena's center and crashes down, knocking back and stunning everyone nearby." },
    { title = "Trample (Icehowl)", flags = 16, spell = 66734,
      body = "Icehowl charges across the floor toward a marked player — anyone directly in his path takes a devastating hit, so clear the lane." },
  },
  [1619] = { -- Lord Jaraxxus
    { title = "Fel Fireball", flags = 16, spell = 66228,
      body = "Hurls a corrupted fireball at the tank for a heavy instant hit followed by a lingering Fire damage-over-time." },
    { title = "Incinerate Flesh", flags = 4, spell = 66237,
      body = "Marks a player with a debuff that absorbs incoming healing; if they aren't healed past the absorb amount in time, it explodes for massive raid-wide Fire damage." },
    { title = "Legion Flame", flags = 16, spell = 66197,
      body = "Blasts a player with hellfire and leaves a trail of flame patches spreading from their location — move away from the raid while marked." },
  },
  [1620] = { -- Champions of the Alliance
    { title = "Rival Team Tactics", flags = 32, spell = 0,
      body = "A team of enemy-faction heroes fights with full class kits and no fixed threat table, dynamically targeting low-health or crowd-controlled players — focus fire, peel, and burst cooldowns matter more than tanking here." },
  },
  [1621] = { -- Champions of the Horde
    { title = "Rival Team Tactics", flags = 32, spell = 0,
      body = "A team of enemy-faction heroes fights with full class kits and no fixed threat table, dynamically targeting low-health or crowd-controlled players — focus fire, peel, and burst cooldowns matter more than tanking here." },
  },
  [1622] = { -- Twin Val'kyr
    { title = "Twin Spikes", flags = 1, spell = 66075,
      body = "A coordinated strike from both sisters that raises the target's damage taken from the opposite magic school for a time." },
    { title = "Shield of Darkness", flags = 4, spell = 65874,
      body = "One twin shields herself with a massive damage absorb and channels a continuous heal — she must be attacked through the shield or the fight stalls." },
    { title = "Light Vortex (Fjola)", flags = 128, spell = 66058,
      body = "Fjola Lightbane channels a whirlwind of holy energy that damages everyone not carrying the matching Light Essence." },
    { title = "Dark Vortex (Eydis)", flags = 128, spell = 66046,
      body = "Eydis Darkbane channels a whirlwind of shadow energy that damages everyone not carrying the matching Dark Essence — swapping essences between casts is the core of the fight." },
  },
  [1623] = { -- Anub'arak
    { title = "Penetrating Cold", flags = 16, spell = 66013,
      body = "Pierces several random raid members with bone-deep cold, dealing repeating Frost damage over the debuff's duration." },
    { title = "Freezing Slash", flags = 16, spell = 66012,
      body = "Encases the tank in ice with a heavy strike, stunning them briefly and cutting their armor." },
    { title = "Leeching Swarm", flags = 512, spell = 66118,
      body = "Releases scarabs that drain a percentage of every raid member's current health each second, healing Anub'arak with every tick — this is a hard enrage-style burn phase, not something to stall through." },
    { title = "Impale", flags = 16, spell = 56090,
      body = "Drives spikes up through the ground beneath a player, dealing lethal Physical damage — standing on a frozen Permafrost patch blocks the spike from erupting." },
  },
  -- Icecrown Citadel
  [1624] = { -- Lord Marrowgar
    { title = "Bone Slice", flags = 1, spell = 69055,
      body = "Strikes the tank and up to two nearby players for heavy Physical damage in a frontal cone." },
    { title = "Coldflame", flags = 16, spell = 69146,
      body = "Fires a line of blue fire toward a random player that leaves a damaging trail on the ground — walk it away from the raid rather than through it." },
    { title = "Bone Spike Graveyard", flags = 16, spell = 69057,
      body = "Impales random players on bone spikes, stunning them and dealing damage over time until the spike is destroyed — free the impaled players quickly." },
    { title = "Bone Storm", flags = 16, spell = 69076,
      body = "Spins in a hurricane of bone fragments for half a minute, chasing and damaging anyone in range — keep moving and away from melee during it." },
  },
  [1625] = { -- Lady Deathwhisper
    { title = "Mana Barrier", flags = 128, spell = 70842,
      body = "In phase one she's shielded by a mana-based barrier instead of health and immune to physical damage — casters carry this phase while melee help clear adds." },
    { title = "Death and Decay", flags = 16, spell = 71001,
      body = "Corrupts a targeted area of ground, dealing Shadow damage every second to anyone standing inside — move out immediately." },
    { title = "Shadow Bolt Volley", flags = 128, spell = 71002,
      body = "Hurls dark bolts at several targets at once for Shadow damage." },
    { title = "Dominate Mind", flags = 32, spell = 71289,
      body = "Mind-controls several random players to fight for the Cult of the Damned — crowd control or careful damage keeps them from doing too much harm before it wears off." },
  },
  [1626] = { -- Icecrown Gunship Battle
    { title = "Below Zero", flags = 16, spell = 69705,
      body = "Freezes the deck's machinery and slows nearby players' attack and casting speed — a reason to spread out on the ship's deck." },
    { title = "Burning Pitch", flags = 16, spell = 69709,
      body = "Hurls burning pitch onto the enemy ship's deck, leaving patches that burn anyone who lingers near them." },
    { title = "Boarding Phase", flags = 32, spell = 0,
      body = "Once the ships close, enemy officers and mages teleport aboard and must be killed quickly — leaving them alive lets them wreak havoc on the deck crew." },
  },
  [1627] = { -- Icecrown Gunship Battle
    { title = "Below Zero", flags = 16, spell = 69705,
      body = "Freezes the deck's machinery and slows nearby players' attack and casting speed — a reason to spread out on the ship's deck." },
    { title = "Burning Pitch", flags = 16, spell = 69709,
      body = "Hurls burning pitch onto the enemy ship's deck, leaving patches that burn anyone who lingers near them." },
    { title = "Boarding Phase", flags = 32, spell = 0,
      body = "Once the ships close, enemy officers and mages teleport aboard and must be killed quickly — leaving them alive lets them wreak havoc on the deck crew." },
  },
  [1628] = { -- Deathbringer Saurfang
    { title = "Boiling Blood", flags = 16, spell = 72241,
      body = "Deals Shadow damage over time to a random player and heals Saurfang for the full amount dealt — a reason to keep his health pressured rather than let this tick freely." },
    { title = "Mark of the Fallen Champion", flags = 256, spell = 72293,
      body = "Curses a player so that whenever Saurfang's Blood Beasts deal damage or he gains Blood Power, the marked player takes a percentage of their max health as true damage — the mark should be dispelled or managed carefully." },
    { title = "Blood Beasts", flags = 32, spell = 72173,
      body = "At high Blood Power, Saurfang summons Blood Beasts that must be tanked and killed quickly before their bleeding attacks stack out of control." },
  },
  [1629] = { -- Festergut
    { title = "Gaseous Blight", flags = 1024, spell = 72193,
      body = "Fills the room with a noxious blight that deals Shadow damage every few seconds, stacking up as the fight progresses." },
    { title = "Gas Spore", flags = 32, spell = 69279,
      body = "Inoculates a random player with a volatile spore that explodes after several seconds, damaging nearby allies but granting the target resistance to future Blight stacks — that player should move away from the raid before it pops." },
    { title = "Vile Gas", flags = 16, spell = 71218,
      body = "Sprays a foul gas on a random player, forcing them to vomit and move away from the group for several seconds." },
    { title = "Pungent Blight", flags = 16, spell = 71219,
      body = "Consumes all of Festergut's built-up Blight stacks to unleash a massive room-wide burst of Nature damage — this typically defines the enrage timer for the fight." },
  },
  [1630] = { -- Rotface
    { title = "Slime Spray", flags = 16, spell = 69508,
      body = "Sprays a cone of toxic slime in front of him and spawns a Fallout Slime — face him away from the raid." },
    { title = "Mutated Infection", flags = 1024, spell = 69674,
      body = "Injects a toxic ooze into a player that ticks Shadow damage and, when it expires, spawns a small ooze that must be kited into the larger oozes to merge and pop them." },
    { title = "Unstable Ooze Explosion", flags = 16, spell = 69839,
      body = "A large merged ooze explodes violently for heavy Nature damage to anyone within range and spawns more small oozes — pop these away from the raid." },
  },
  [1631] = { -- Professor Putricide
    { title = "Slime Puddle", flags = 16, spell = 70341,
      body = "Drops a pool of slime beneath a target that slows movement and deals Nature damage over time — step out of the puddle." },
    { title = "Choking Gas Bomb", flags = 64, spell = 71255,
      body = "Hurls gas bombs around the room; stepping near one releases a cloud that silences and causes attacks to miss for anyone caught inside." },
    { title = "Malleable Goo", flags = 16, spell = 72295,
      body = "Hurls a glob of slime at a location, damaging anyone nearby and slowing their attack and casting speed heavily." },
    { title = "Phase Transformations", flags = 32, spell = 0,
      body = "Putricide periodically drinks experimental mutagens that reshape the fight's mechanics for a time (Gas, Ooze, or a blend of both) — the raid needs to adapt to whichever phase is active." },
  },
  [1632] = { -- Blood Prince Council
    { title = "Kinetic Bomb", flags = 16, spell = 72053,
      body = "Summons a slow floating orb toward a random player; if it reaches the ground it explodes for damage scaled to how high it was when it landed — intercept and pop it early." },
    { title = "Glittering Sparks", flags = 64, spell = 71396,
      body = "The active Prince emits dazzling sparks that deal Fire damage and interrupt spellcasting for anyone standing too close." },
    { title = "Shadow Resonance", flags = 128, spell = 71822,
      body = "Empowers the currently active Prince, boosting their damage output — the raid rotates which Prince is targeted as this stacks up, to keep from over-committing to one." },
  },
  [1633] = { -- Blood-Queen Lana'thel
    { title = "Shroud of Sorrow", flags = 128, spell = 70986,
      body = "A constant aura of despair that deals Shadow damage to the whole raid every few seconds for the entire fight — sustained raid healing is required throughout." },
    { title = "Essence of the Blood-Queen", flags = 512, spell = 70879,
      body = "Infects a player with vampiric essence, doubling their damage and letting them heal from it — but they must bite another player before the buff expires or take a severe penalty; managing the bite chain carefully avoids an uncontrolled vampire outbreak." },
    { title = "Swarming Shadows", flags = 16, spell = 71264,
      body = "The targeted player leaves trails of dark shadow fire behind them as they move — walk this trail away from the raid." },
  },
  [1634] = { -- Valithria Dreamwalker
    { title = "Dream Portals", flags = 4, spell = 71305,
      body = "Green portals to the Nightmare occasionally open; stepping through and collecting Emerald Vigor sharply boosts a healer's output for the rest of the encounter — this is a healing-check fight built around keeping Valithria's health climbing." },
    { title = "Suppressor Aura", flags = 4, spell = 71743,
      body = "Nightmare invaders reduce all healing Valithria receives while alive — killing the adds (especially the Suppressers) as they spawn is as important as the direct healing." },
  },
  [1635] = { -- Sindragosa
    { title = "Frost Aura", flags = 16, spell = 70084,
      body = "A constant frost pulse that damages everyone in the room regardless of position." },
    { title = "Permeating Chill", flags = 128, spell = 70109,
      body = "Every spell a player casts stacks a chilling debuff that deals Frost damage when it expires — casters should be mindful of how many stacks they're carrying." },
    { title = "Unchained Magic", flags = 128, spell = 70134,
      body = "Builds instability the more a player casts spells, eventually triggering a backlash explosion — another reason for casters to pace their output." },
    { title = "Blistering Cold", flags = 16, spell = 70123,
      body = "Channels an absolute-zero shockwave that deals massive Frost damage to anyone within range; breaking line of sight behind an Ice Tomb is the only way to survive it." },
    { title = "Icy Grip / Frost Beacon", flags = 16, spell = 70117,
      body = "Pulls the raid to the platform's center and marks random players with frost beacons that encase them in Ice Tombs shortly after — these Tombs double as the only shelter from Blistering Cold." },
  },
  [1636] = { -- The Lich King
    { title = "Infest", flags = 1024, spell = 70541,
      body = "Infests a target with ghoulish parasites that deal Shadow damage over time, worsening if the target's health drops too low — healing above the threshold matters." },
    { title = "Necrotic Plague", flags = 1024, spell = 70337,
      body = "A terminal plague that deals Shadow damage every few seconds and jumps to the nearest player when it expires or is dispelled, growing the Lich King's power each time it spreads — passing it around deliberately is part of managing the fight." },
    { title = "Remorseless Winter", flags = 16, spell = 68981,
      body = "Channels an icy vortex around the platform's edge that instantly kills anyone who steps outside the safe inner circle." },
    { title = "Defile", flags = 16, spell = 72762,
      body = "Grows a corrupted pool beneath a player's feet that expands and deals more damage the longer it persists — move it to an unused corner of the platform immediately." },
    { title = "Soul Reaper", flags = 1, spell = 69409,
      body = "A heavy strike on the tank that leaves a shadow debuff dealing massive damage after five seconds unless mitigated with a defensive cooldown — tank swaps are typically timed around this." },
    { title = "Raging Spirits", flags = 32, spell = 69200,
      body = "Summons spectral warriors that chase random players and must be controlled or killed before their attacks add up on top of everything else happening on the platform." },
  },
  -- Ulduar
  [1650] = { -- Algalon the Observer
    { title = "Quantum Strike", flags = 1, spell = 64412,
      body = "A precise strike on the tank that partially bypasses armor for high Physical damage." },
    { title = "Cosmic Smash", flags = 16, spell = 62311,
      body = "Calls down a cosmic sphere at a location, dealing heavy Fire damage to anyone near the impact and tapering off with distance — step away from the marked spot." },
    { title = "Big Bang", flags = 16, spell = 64584,
      body = "An arena-wide cosmic explosion that deals catastrophic Physical damage to everyone — the raid must take shelter inside a Shadow Crevice to survive it." },
  },
  -- Onyxia's Lair
  [1651] = { -- Onyxia
    { title = "Deep Breath", flags = 16, spell = 0,
      body = "Flies to one end of the lair and exhales a scorching line of fire the length of the room, dealing devastating Fire damage to anyone caught in its path." },
    { title = "Flame Breath", flags = 16, spell = 0,
      body = "A frontal cone of fire while grounded — stay out of Onyxia's front arc, especially melee." },
    { title = "Wing Buffet", flags = 16, spell = 0,
      body = "Knocks back everyone standing behind her with a sweep of her wings; melee positioning matters throughout the ground phases." },
    { title = "Bellowing Roar", flags = 16, spell = 0,
      body = "Fears everyone in the room briefly — trinkets and fear breaks help keep the raid from scattering into other mechanics." },
    { title = "Whelp Phases", flags = 32, spell = 0,
      body = "Onyxia periodically takes to the air and rains fireballs down while spawning waves of whelps from the room's eggs; the whelps must be tanked and cleared until she lands again." },
  },
  -- The Ruby Sanctum
  [1652] = { -- Halion
    { title = "Flame Tsunami", flags = 16, spell = 74711,
      body = "A wall of dark fire sweeps across the platform in the physical realm, dealing heavy Fire damage to anyone caught in its path." },
    { title = "Meteor Strike", flags = 16, spell = 74648,
      body = "Marks a location that erupts into a massive meteor after several seconds, splitting heavy Fire damage among nearby players and spawning fire elementals." },
    { title = "Fiery Combustion", flags = 16, spell = 74562,
      body = "A stacking Fire damage-over-time on a target and everyone within 10 yards that leaves a burning pool on the ground when it ends or is dispelled." },
    { title = "Soul Consumption", flags = 512, spell = 74792,
      body = "The Twilight Realm counterpart to Fiery Combustion — a stacking Shadow damage-over-time that leaves a lingering void pool behind when it expires." },
    { title = "Twilight Cutter", flags = 16, spell = 74769,
      body = "Four rotating shadow orbs sweep razor-sharp beams of twilight energy across the Twilight Realm platform — touching one is lethal, so track their rotation and stay clear." },
  },
}

-- ===== APPLY =====

-- Fill section-less encounters (or every encounter in `force`) from `seed`. Unchanged from the three
-- per-tier copies this replaced: same synthetic ids, same field set.
local function apply(seed, force)
  local data = EJ.ej.DATA
  if not data then return end
  for _, inst in ipairs(data.instances or {}) do
    for _, enc in ipairs(inst.encounters or {}) do
      local list = seed[enc.id]
      if list and ((force and force[enc.id]) or not enc.sections or #enc.sections == 0) then
        local secs, n = {}, #list
        for i, a in ipairs(list) do
          secs[i] = {
            id = enc.id * 1000 + i, title = a.title, parent = 0, child = 0,
            sib = (i < n) and (enc.id * 1000 + i + 1) or 0, order = i,
            spell = a.spell or 0, icon = a.icon or 0, flags = a.flags or 0, cdisp = 0, body = a.body,
          }
        end
        enc.sections = secs
        enc.rootSection = secs[1] and secs[1].id or 0
      end
    end
  end
end
apply(VANILLA)
apply(TBC)
apply(WOTLK, FORCE)

-- ===== PLACEHOLDER SECTION TEXT =====
-- The retail DB2 leaves spell-backed sections as "Section N" with an empty body: retail's client
-- fills the title and tooltip text from Spell.db2 at runtime, which 3.3.5a cannot do (there is no
-- spell-description API). Black Temple keeps its retail DB2 tree (Overview, roles, stages, adds)
-- and gets English titles + bodies here, keyed by spellID (IDs checked against wowhead/tbc and the
-- AzerothCore BT scripts). Every other "Section N" with a spell falls back to the client's own
-- spell name via GetSpellInfo, so at least the header reads right.
-- Ulduar is handled the same way: its retail tree still uses the 3.3.5 spells, so ULD (below) is
-- GENERATED from the 3.3.5a client's own Spell.dbc (name + description with $-tokens resolved via
-- SpellDuration/SpellRadius), plus a few hand-written bodies where the DBC text is empty or the
-- value is script-computed (Icicle, Tidal Wave, Grounded, Proximity Mines, Hodir's Protective Gaze,
-- Water, Flames, Nature Bomb, Frost Bomb, Potent Pheromones, Slag Imbued).

local BT_ENCOUNTERS = { [1582]=true, [1583]=true, [1584]=true, [1585]=true, [1586]=true,
                        [1587]=true, [1588]=true, [1589]=true, [1590]=true }

local ULD_ENCOUNTERS = { [1637]=true, [1638]=true, [1639]=true, [1640]=true, [1641]=true, [1642]=true, [1643]=true,
                         [1644]=true, [1645]=true, [1646]=true, [1647]=true, [1648]=true, [1649]=true }

local ULD_DESC = {
  [759] = "Deep within the Storm Peaks lies Ulduar, an ancient titan city built to imprison the Old God Yogg-Saron. The prison has fallen: the titans' keepers have been corrupted, and the Old God's whispers grow louder with every passing day.",
}

-- [spellID] = { title, body } (GENERATED from Spell.dbc, see header above).
local ULD = {
  [5568] = { "Trample", "Inflicts normal damage plus additional damage to nearby enemies." },  -- XT-002 Deconstructor
  [8374] = { "Arcing Smash", "Lashes out in a vicious arc, inflicting damage to enemies in a cone in front of the caster." },  -- XT-002 Deconstructor
  [10966] = { "Uppercut", "Inflicts normal damage plus 50 to an enemy, knocking it back." },  -- XT-002 Deconstructor
  [32323] = { "Charge", "Charges an enemy, inflicting normal damage plus 75 and stuns the opponent for 2 sec." },  -- Thorim
  [33500] = { "Whirlwind", "Attacks nearby enemies in a whirlwind of steel that lasts 2 sec. and inflicts normal damage plus 50." },  -- Thorim
  [35054] = { "Mortal Strike", "Inflicts 250% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec." },  -- Thorim
  [38313] = { "Pummel", "Pummels an enemy for 15 damage and interrupts the spell being cast for 5 sec." },  -- Thorim
  [42724] = { "Cleave", "Inflicts 150% of normal melee damage to an enemy and its nearest ally." },  -- Thorim
  [45026] = { "Heroic Strike", "A strong attack that increases melee damage by 58 to 74 and causes a high amount of threat." },  -- Razorscale
  [48639] = { "Hamstring", "Inflicts 50% weapon damage to an enemy, reducing its movement speed by 60% for 5 sec." },  -- Thorim
  [57689] = { "Focused Anger", "Enrages the caster when hit by attacks and spells, increasing attack speed and damage dealt. Stacks." },  -- Yogg-Saron
  [61869] = { "Overload", "Focuses all the caster's energy into a single ball of lightning. This ball grows for 6 sec until it finally explodes, dealing 20000 Nature damage to all enemies within 20 yards and knocking them down." },  -- The Assembly of Iron
  [61879] = { "Chain Lightning", "Strikes an enemy with a lightning bolt that arcs to another nearby enemy. The spell affects up to 5 targets, causing Nature damage to each." },  -- The Assembly of Iron
  [61887] = { "Lightning Tendrils", "Tendrils of lightning shoot out of the caster's chest, lifting them into the air. These lightning tendrils deal 3000 Nature damage to all enemies around the caster every second." },  -- The Assembly of Iron
  [61888] = { "Overwhelming Power", "The target becomes overwhelmed with power increasing damage done by 200% and causes a meltdown after 35 sec." },  -- The Assembly of Iron
  [61889] = { "Meltdown", "The target melts down killing themself and dealing 29250 to 30750 Nature damage to friendly units within 15 yards." },  -- The Assembly of Iron
  [61890] = { "High Voltage", "Inflicts 1500 Nature damage every 3 sec." },  -- The Assembly of Iron
  [61902] = { "Electrical Charge", "Increases damage done by 25%." },  -- The Assembly of Iron
  [61903] = { "Fusion Punch", "An attack infused with energy that inflicts 18850 to 21150 Nature damage and an additional 15000 Nature damage per second." },  -- The Assembly of Iron
  [61909] = { "Fireball", "Hurls a fiery ball that causes 3570 to 4830 Fire damage and an additional 1800 Fire damage over 6 sec." },  -- Hodir
  [61915] = { "Lightning Whirl", "Spins around throwing off bolts of lightning at random enemy targets. Each bolt deals 3770 to 4230 Nature damage. Lasts 5 sec." },  -- The Assembly of Iron
  [61920] = { "Supercharge", "Unleashes one last burst of energy as the caster dies, increasing all allies damage by 25% and granting them an additional ability." },  -- The Assembly of Iron
  [61923] = { "Smite", "Inflicts Holy damage to an enemy." },  -- Hodir
  [61924] = { "Lava Burst", "You hurl molten lava at the target, dealing 4250 to 5750 Fire damage." },  -- Hodir
  [61968] = { "Flash Freeze", "Encases the target in a block of ice." },  -- Hodir
  [62016] = { "Charge Orb", "Charges a nearby orb with electricity." },  -- Thorim
  [62030] = { "Petrifying Breath", "Inflicts 14063 to 15937 Nature damage every 1 sec and increases damage taken by 20% for 8 sec." },  -- Kologarn
  [62039] = { "Biting Cold", "Deals increasing periodic damage to stationary enemies.  Movement diminishes this effect." },  -- Hodir
  [62042] = { "Stormhammer", "Throws a stormhammer, dealing 2451 to 2551 damage to an enemy, knocking down and stunning the target for 2 sec, and causing a deafening thunderclap to all enemies nearby the target." },  -- Thorim
  [62054] = { "Lightning Blast", "Unleashes a large blast of lightning, dealing 9425 to 10575 Nature damage to all enemies within 30 yards of the caster but killing the caster in the process." },  -- The Assembly of Iron
  [62130] = { "Unbalancing Strike", "Inflicts 200% weapon damage and leaves the target unbalanced, reducing their defense skill by 200 for 15 sec." },  -- Thorim
  [62131] = { "Chain Lightning", "Strikes an enemy with a blast of lightning that inflicts 3700 to 4300 Nature damage. The bolt will arc to additional nearby enemies, inflicting 100% more Nature damage to each successive target." },  -- Thorim
  [62269] = { "Rune of Death", "Summons a Rune of Death at a random enemy target's location. This rune deals 2750 Shadow damage every half-second to anyone within 13 yards of that location." },  -- The Assembly of Iron
  [62273] = { "Rune of Summoning", "Creates a Rune of Summoning near a random enemy. This rune will periodically summon Lightning Elementals, which will rush towards random enemies and explode." },  -- The Assembly of Iron
  [62274] = { "Shield of Runes", "Covers the caster in magic runes, absorbing up to 20000 damage. If 20000 damage is absorbed, this damage in converted into a powerful burst of energy, increasing the caster's damage by 50% for 15 sec." },  -- The Assembly of Iron
  [62279] = { "Lightning Charge", "Absorbs a torrent of electrical energy, inflicting Nature damage to enemies in a cone between the caster and the power source, and increasing the caster's melee damage and attack speed by 15%, and Nature damage dealt by 10%." },  -- Thorim
  [62286] = { "Tar", "Drops a pool of tar for 45 sec that slows the movement speed of enemies within 10 yards. Tar can be ignited. Lasts for 45 sec." },  -- Flame Leviathan
  [62297] = { "Hodir's Fury", "Deals 150000 Frost damage to all nearby enemies, entombing them in ice." },  -- Flame Leviathan
  [62299] = { "Speed Boost", "Fires the fuel injectors on the bike, increasing its speed by 100% for 5 sec." },  -- Flame Leviathan
  [62306] = { "Hurl Boulder", "Hurls a massive boulder into the distance, dealing 27000 to 33000 damage to enemies within 8 yards of the explosion." },  -- Flame Leviathan
  [62308] = { "Ram", "Rams any enemies in front of the demolisher, dealing 19000 to 21000 Damage and knocking them back. Also deals 2160 to 2640 siege damage to buildings." },  -- Flame Leviathan
  [62320] = { "Aura of Celerity", "Increases nearby allies' melee, ranged, and casting speed by 20%." },  -- Thorim
  [62322] = { "Runic Strike", "Strikes at an enemy with an electrified weapon, inflicting Nature damage equal to weapon damage plus 1000." },  -- Thorim
  [62324] = { "Throw Passenger", "Launch a passenger into the distance.\n\n|cFFFFAA00\"We used to use Goblins for these sorts of things.\"|r" },  -- Flame Leviathan
  [62326] = { "Low Blow", "Lands a cheap shot on an enemy, inflicting Physical damage and reducing the target's damage dealt by 3% for 20 sec." },  -- Thorim
  [62338] = { "Runic Barrier", "A shield of runic power surrounds the caster, reducing all damage taken by 50% and inflicting 2000 Arcane damage to attackers." },  -- Thorim
  [62339] = { "Smash", "Deals 37000 to 43000 Physical damage to all enemies within a 10 yard cone in front of the caster." },  -- Thorim
  [62345] = { "Ram", "Rams any enemies in front of the demolisher, dealing 22501 to 27501 Damage and knocking them back. Also deals 2850 to 3150 siege damage to buildings." },  -- Flame Leviathan
  [62346] = { "Steam Rush", "Put the steam engine into overdrive for a short duration, rushing forward, dealing siege damage and knocking back enemies." },  -- Flame Leviathan
  [62358] = { "Fire Cannon", "Fires a cannon blast." },  -- Flame Leviathan
  [62359] = { "Anti-Air Rocket", "Fires an explosive missile that explodes on contact with air targets." },  -- Flame Leviathan
  [62373] = { "Molten", "The caster becomes Molten, increasing haste by 100%. In addition, Flames errupt out from the caster every second, dealing 1885 to 2115 Fire damage to enemies within 7 yards." },  -- Ignis the Furnace Master
  [62374] = { "Pursued", "Causes the machine to re-evaluate his primary target." },  -- Flame Leviathan
  [62375] = { "Gathering Speed", "Increases movement speed" },  -- Flame Leviathan
  [62376] = { "Battering Ram", "Rams the target, dealing damage and knocking it forward." },  -- Flame Leviathan
  [62382] = { "Brittle", "The cold water causes molten Iron Constructs to rapidly solidify, rendering them unable to act. In addition, if they are dealt more than 5000 damage during this state, they will shatter, dealing 18850 to 21150 damage to all enemies in a 10 yard radius." },  -- Ignis the Furnace Master
  [62385] = { "Brightleaf's Essence", "The essence of Elder Brightleaf increases Magic damage dealt by Freya and her Allies of Nature by 50%." },  -- Freya
  [62386] = { "Stonebark's Essence", "The essence of Elder Stonebark increases physical damage dealt by Freya by 50%." },  -- Freya
  [62387] = { "Ironbranch's Essence", "The essence of Elder Ironbranch increases Physical damage dealt by Allies of Nature by 50%." },  -- Freya
  [62396] = { "Flame Vents", "Inflicts 3000 Fire damage to enemies around the caster." },  -- Flame Leviathan
  [62400] = { "Missile Barrage", "Fires a salvo of missiles into the air. These select a random nearby enemy target and slam into them, dealing 3770 to 4230 damage." },  -- Flame Leviathan
  [62402] = { "Searing Flame", "Inflicts Fire damage to an enemy." },  -- Flame Leviathan
  [62411] = { "Stomp", "Inflicts 8313 to 10687 Physical damage to nearby enemies and knocks them back." },  -- Thorim
  [62418] = { "Impale", "Deals a vicious attack that causes the target to bleed profusely until healed past 90% of its maximum health.  Deals 1750 damage every 2 sec. for 60 sec or until removed via healing." },  -- Thorim
  [62420] = { "Shield Smash", "Inflicts 7400 to 8600 Physical damage to an enemy, stunning it for 3 sec." },  -- Thorim
  [62437] = { "Ground Tremor", "Deals 5250 to 6750 Physical damage to enemies within 50000 yards, interrupting any spells being cast for 8 sec." },  -- Freya
  [62441] = { "Renew", "Heals a friendly target for 13650 to 14350 per 3 sec. for 15 sec." },  -- Thorim
  [62442] = { "Greater Heal", "Calls upon Holy magic to heal an ally." },  -- Thorim
  [62443] = { "Holy Smite", "Smites an enemy, inflicting 7650 to 9350 Holy damage." },  -- Thorim
  [62445] = { "Runic Lightning", "Strikes an enemy with a blast of runic lightning, inflicting 7875 to 10125 Nature damage." },  -- Thorim
  [62446] = { "Runic Mending", "Heals an ally for 18500 to 21500, then heals for an additional 6000 every 1 sec. for 15 sec." },  -- Thorim
  [62451] = { "Unstable Energy", "Inflicts 4875 to 5125 Nature damage every 1 sec to enemies within 4 yards for 10 sec." },  -- Freya
  [62460] = { "Icicle", "Icicles fall from the ceiling, inflicting Frost damage to players beneath them and knocking them back." },  -- Hodir
  [62463] = { "Snowdrift", "A snowdrift formed when Snowpacked Icicles shatter." },  -- Hodir
  [62465] = { "Runic Smash", "Deals 9425 to 10575 Fire damage to nearby enemies." },  -- Thorim
  [62469] = { "Freeze", "Inflicts Frost damage to nearby enemies, immobilizing them for up to 10 sec." },  -- Hodir
  [62470] = { "Deafening Thunder", "Inflicts 4625 to 5375 Nature damage to enemies standing in close proximity to a Stormhammer strike, increasing spell casting times by 75% for 8 sec." },  -- Thorim
  [62471] = { "Increased Speed", "Injects liquid pyrite into the engines, increasing movement speed by 100%. Lasts 20 sec." },  -- Flame Leviathan
  [62475] = { "Systems Shutdown", "Systems overloaded, damage taken increased by 50%." },  -- Flame Leviathan
  [62478] = { "Frozen Blows", "Physical damage reduced by 70%, but attacks deal 31062 additional Frost damage. In addition, all enemies suffer 4000 Frost damage every 2 sec. Lasts 20 sec." },  -- Hodir
  [62479] = { "Grab Crate", "Use your hook and chain to grab the targeted crate." },  -- Flame Leviathan
  [62490] = { "Hurl Pyrite Barrel", "Hurls an orb of blue pyrite into the distance, dealing damage, but consumes ammo." },  -- Flame Leviathan
  [62519] = { "Attuned to Nature", "Increases healing received by 8%." },  -- Freya
  [62522] = { "Electroshock", "Shocks all targets within a 25 yard cone in front of the caster.  It also interrupts spellcasting and prevents any spell in that school from being cast for 4 sec." },  -- Flame Leviathan
  [62526] = { "Rune Detonation", "Immobilizes a target with a runic ward that detonates after 4 sec to inflict 11250 to 13750 Fire damage around the target." },  -- Thorim
  [62528] = { "Touch of Eonar", "The pressence of the Lifebinder heals Freya for 6000 health every 1 sec." },  -- Freya
  [62529] = { "Runic Shield", "Surrounds the caster with a runic barrier, absorbing 120000 magical damage and reducing all Physical damage taken by 50%." },  -- Thorim
  [62532] = { "Conservator's Grip", "The grip of the Protector prevents attacking and casting spells." },  -- Freya
  [62541] = { "Potent Pheromones", "The Potent Pheromones ward off the Conservator's Grip." },  -- Freya
  [62572] = { "Lifebinder's Gift Trigger Missile", "Summons Lifebinder's Gift." },  -- Freya
  [62576] = { "Blizzard", "A rain of ice moves around the room, dealing 2188 to 2812 Frost damage every 1 sec. for 10 sec." },  -- Thorim
  [62580] = { "Frostbolt Volley", "Inflicts Frost damage to nearby enemies, reducing their movement speed for 4 sec." },  -- Thorim
  [62584] = { "Lifebinder's Gift", "Eonar's Gift heals Freya and all of her minions for 30% of their health." },  -- Freya
  [62589] = { "Nature's Fury", "Infects an enemy for 10 sec., causing it to inflict Nature damage to its nearby allies every 2 sec." },  -- Freya
  [62597] = { "Frost Nova", "Inflicts 7069 to 7931 Frost damage to nearby enemies, immobilizing them for up to 6 sec." },  -- Thorim
  [62598] = { "Detonate", "The Detonate inflicts 4163 to 4837 Fire damage to enemies within 15 yards." },  -- Freya
  [62608] = { "Flame Lash", "The Lasher inflicts Fire damage equal to 150% of their melee damage." },  -- Freya
  [62613] = { "Charge", "Charges an enemy, inflicting 4625 to 5375 Physical damage and knocking the enemy back." },  -- Thorim
  [62623] = { "Sunbeam", "Inflicts 5088 to 5912 Nature damage to enemies within 8 yards of the target." },  -- Freya
  [62634] = { "Mortar", "Fires a miniature explosive blast, dealing Fire damage to all enemies in the target area." },  -- Flame Leviathan
  [62648] = { "Lightning Lash", "Strikes an enemy with a lightning bolt that arcs to another nearby enemy. The spell affects up to 3 targets, inflicting greater Nature damage to each successive target." },  -- Freya
  [62649] = { "Stormbolt", "Inflicts 6013 to 6987 damage to an enemy." },  -- Freya
  [62650] = { "Fortitude of Frost", "Increases damage done by 10% and reduces damage taken from all sources by 20%." },  -- Yogg-Saron
  [62653] = { "Tidal Wave", "The Ancient Water Spirit surges forward through enemies in a line." },  -- Freya
  [62660] = { "Shadow Crash", "Fires a missile towards a random target. When this missile lands, it deals 11310 to 12690 Shadow damage to all enemies within 10 yards of that location." },  -- General Vezax
  [62661] = { "Searing Flames", "Deals 13875 to 16125 Fire damage to all enemies within 100 yards, superheating their armor and reducing its ability to protect them by 75% for 10 sec." },  -- General Vezax
  [62662] = { "Surge of Darkness", "Empowers the caster with dark might, increasing physical damage by 100% but reducing movement speed by 55%, for 10 sec." },  -- General Vezax
  [62663] = { "Hardened Bark", "Attacks made against the Lasher trigger the protective bark to grow, increasing damage and slowing move speed. Stacks." },  -- Freya
  [62670] = { "Resilience of Nature", "Increases all damage done by 10% and healing received from all sources by 20%." },  -- Yogg-Saron
  [62671] = { "Speed of Invention", "Increases all damage done by 10% and movement speed by 20%." },  -- Yogg-Saron
  [62678] = { "Summon Allies of Nature", "Summons allies of Freya to assist in the battle to protect Ulduar." },  -- Freya
  [62680] = { "Flame Jets", "Stomps the ground causing geysers of flame to errupt under all enemies. These geysers deal 5655 to 6345 Fire damage, knocking the targets into the air and interrupting any spells being cast for 6 sec. In addition, the targets take 1000 Fire damage per second for 6 sec." },  -- Ignis the Furnace Master
  [62692] = { "Aura of Despair", "Prevents mana regeneration from nearly all natural sources.  Aspect of the Viper, Judgements of the Wise, Shamanistic Rage, and Spiritual Attunement remain at least partially effective. Also reduces melee attack speed by 20%." },  -- General Vezax
  [62702] = { "Fury of the Storm", "Increases all damage done by 10% and total health by 20%." },  -- Yogg-Saron
  [62717] = { "Slag Pot", "Charges and grabs a random enemy target, tossing them into the caster's slag pot. The target is unable to attack the caster and takes 4500 Fire damage every second for 10 sec. If the target survives, they are imbued with the magical slag, increasing their haste by 100% for 10 sec." },  -- Ignis the Furnace Master
  [62776] = { "Tympanic Tantrum", "Deals 10% damage every 1 sec for 8 sec. Nearby enemies are also dazed for the duration." },  -- XT-002 Deconstructor
  [62793] = { "Wrath", "Blasts an enemy with lightning, inflicting Nature damage." },  -- Hodir
  [62794] = { "Stun Self", "Once enough harpoons strike her, Razorscale is pulled to the ground and stunned for a short time, leaving her open to attack." },  -- Razorscale
  [62796] = { "Fireball", "Inflicts Fire damage to an enemy." },  -- Razorscale
  [62807] = { "Starlight", "Envelops a location in starlight for 60 sec, increasing attack and casting speed of friendly units within it." },  -- Hodir
  [62809] = { "Great Heal", "Calls upon Holy magic to heal all nearby allies." },  -- Hodir
  [62823] = { "Conjure Toasty Fire", "Conjures a Toasty Fire nearby that warms friendly units. Toasty fire can be extinguished by falling ice or Flash Freeze." },  -- Hodir
  [62832] = { "Scrap Repair", "Consumes the scrapbot, repairing 1% of total health." },  -- XT-002 Deconstructor
  [62834] = { "Boom", "Explodes on death, dealing Fire damage to all nearby units." },  -- XT-002 Deconstructor
  [62861] = { "Iron Roots", "The grip of the Iron Roots inflicts 5850 to 6150 Nature damage every 2 sec and roots the target until freed. If the Iron Roots surrounding the targets are killed, the target will be released." },  -- Freya
  [62906] = { "Freya's Ward", "Deals 13500 to 16500 Natures damage to all nearby enemies and summons guardians of nature to surround the enemy." },  -- Flame Leviathan
  [62910] = { "Mimiron's Inferno", "Deals 150000 Fire damage to all nearby enemies and leaves a flaming blaze behind." },  -- Flame Leviathan
  [62912] = { "Thorim's Hammer", "Deals Stormstrike damage to all enemies nearby. Additional damage is taken if directly under the impact location." },  -- Flame Leviathan
  [62942] = { "Runic Fortification", "Fortifies nearby allies." },  -- Thorim
  [62974] = { "Sonic Horn", "Sends a wave of force in front of the motorcycle, causing 6300 to 7700 damage to all enemy targets within 35 yards in a frontal cone." },  -- Flame Leviathan
  [62997] = { "Plasma Blast", "A stream of plasma errupts from the cannon, dealing 17000 Spellfire damage per second for 6 sec. This effect cannot be resisted." },  -- Mimiron
  [63016] = { "Proximity Mines", "Leviathan Mk II drops a ring of proximity mines around itself. Each mine explodes when a player comes near, inflicting Fire damage to nearby players." },  -- Mimiron
  [63018] = { "Searing Light", "Charges the target with divine energy, causing them to sear nearby allies for 9 sec." },  -- XT-002 Deconstructor
  [63024] = { "Gravity Bomb", "Charges the target with dark energy, causing them to explode and pull in nearby allies after 9 sec." },  -- XT-002 Deconstructor
  [63030] = { "Boil Ominously", "Ominous Clouds begin to boil ominously when players stray too close." },  -- Yogg-Saron
  [63038] = { "Dark Volley", "Hurls missiles of dark magic, inflicting Shadow damage and wounding nearby enemies, reducing the effectiveness of any healing by 25% for 10 sec." },  -- Yogg-Saron
  [63041] = { "Rocket Strike", "Launches a rocket towards a random enemy. Once the rocket reaches the destination, it deals 5000000 Fire damage to all enemies within 3 yards." },  -- Mimiron
  [63050] = { "Sanity", "Indicates your overall level of Sanity. If Sanity reaches zero your mind will be permanently under the control of Yogg-Saron." },  -- Yogg-Saron
  [63134] = { "Sara's Blessing", "Heals a friendly target for 27000 to 33000, but causes 60000 Shadow damage over 20 sec." },  -- Yogg-Saron
  [63138] = { "Sara's Fervor", "Increases a friendly target's damage by 20%, but also increases damage taken by the target by 100%. Lasts 15 sec." },  -- Yogg-Saron
  [63147] = { "Sara's Anger", "Inflicts 12500 Shadow damage every 3 sec, but increases Physical damage done by 12000. Lasts 12 sec." },  -- Yogg-Saron
  [63236] = { "Devouring Flame", "Spits a Lava Bomb at an enemy, inflicting Fire damage." },  -- Razorscale
  [63276] = { "Mark of the Faceless", "Inflicts an ancient malediction on a target, siphoning 5000 health every 1 sec. from enemies near the target, for 10 sec." },  -- General Vezax
  [63277] = { "Shadow Crash", "Fires a shadow missile at a target, dealing 11310 to 12690 Shadow damage to all enemies near the impact point and knocking them away.  After impact, leaves an energy field that lingers for 20 sec, increasing magical damage dealt by 100%, increasing casting speed by 100%, reducing healing done by 75%, and reducing mana costs by 75%." },  -- General Vezax
  [63293] = { "P3Wx2 Laser Barrage", "Spins up the dual cannons for 4 sec before unleashing a spray of lasers in a random direction, dealing 20000 Spellfire damage every 0.2 sec to all enemies caught inside. Lasts 10 sec." },  -- Mimiron
  [63305] = { "Grim Reprisal", "All attacks against you cause 60% of the damage taken to the attacker as well." },  -- Yogg-Saron
  [63322] = { "Saronite Vapors", "Converts life force into pure mana energy." },  -- General Vezax
  [63355] = { "Crunch Armor", "Decreases Armor by 20% for 6 sec." },  -- Kologarn
  [63356] = { "Overhead Smash", "The massive attack Inflicts Physical damage and decreases armor by 20% for 6 sec." },  -- Kologarn
  [63364] = { "Saronite Barrier", "Creates a saronite barrier, reducing all damage taken by 99%." },  -- General Vezax
  [63387] = { "Rapid Burst", "Unleashes a series of short plasma bursts towards a random enemy, dealing 1414 to 1586 Spellfire damage per burst for a total of 6 bursts over 3 sec." },  -- Mimiron
  [63420] = { "Profound Darkness", "Inflicts 750 damage to all enemies, and increases Shadow damage taken by 10% per application." },  -- General Vezax
  [63474] = { "Scorch", "Fires a jet of flame, burning all enemies in front of the caster within 30 yards, dealing 3770 to 4230 Fire damage every half-second for 3 sec. Additionally, the ground is scorched by this effect causing it to catch on fire, dealing 3016 to 3384 Fire damage every second to all enemies within 13 yards. Iron Constructs within this radius will begin to heat up, eventually becoming molten." },  -- Ignis the Furnace Master
  [63475] = { "Scorch", "Fires a jet of flame, burning all enemies in front of the caster within 30 yards, dealing 3770 to 4230 Fire damage every half-second for 3 sec. Additionally, the ground is scorched by this effect causing it to catch on fire, dealing 3016 to 3384 Fire damage every second to all enemies within 13 yards. Iron Constructs within this radius will begin to heat up, eventually becoming molten." },  -- Ignis the Furnace Master
  [63494] = { "Static Disruption", "Deals 7000 Nature damage to enemies in an area and increases Nature damage taken by 75% for 20 sec." },  -- The Assembly of Iron
  [63499] = { "Dispel Magic", "Dispels magic on an ally, removing 1 harmful spell." },  -- Hodir
  [63536] = { "Slag Imbued", "A player who survives the Slag Pot is imbued with the magical slag, increasing their haste by 100% for 10 sec." },  -- Ignis the Furnace Master
  [63631] = { "Shock Blast", "Deals 100000 Nature damage to all enemies within 15 yards." },  -- Mimiron
  [63666] = { "Napalm Shell", "Fires a shell filled with napalm at a random enemy target. The shell explodes upon impact, dealing 7540 to 8460 Fire damage instantly and an additional 32000 over 8 sec. This effect attempts to target enemies over 15 yards away if possible." },  -- Mimiron
  [63677] = { "Heat Wave", "Fires out a blast of heat, dealing 1885 to 2115 Fire damage instantly and an additional 10000 Fire damage over 5 sec to all enemies." },  -- Mimiron
  [63689] = { "Plasma Ball", "Builds up a ball of plasma and fires it at a target, dealing 9425 to 10575 Spellfire damage." },  -- Mimiron
  [63783] = { "Shockwave", "The shockwave from the massive arm sweep inflicts 8788 to 10212 Nature damage." },  -- Kologarn
  [63795] = { "Psychosis", "Inflicts 7500 Shadow damage. Also reduces Sanity by 9%." },  -- Yogg-Saron
  [63801] = { "Bomb Bot", "Sacrifices the caster and deals 23563 to 26437 Fire damage to all enemies within 5 yards." },  -- Mimiron
  [63802] = { "Brain Link", "Links the brains of two enemy targets. Afflicted targets suffer 3000 Shadow damage and lose 2% Sanity every 1 sec. whenever they are more than 20 yards apart." },  -- Yogg-Saron
  [63808] = { "Whirlwind", "Attacks nearby enemies in a whirlwind of steel that lasts 4 sec. and inflicts normal damage plus 300." },  -- Razorscale
  [63815] = { "Fireball", "Inflicts Fire damage to an enemy." },  -- Razorscale
  [63830] = { "Malady of the Mind", "Inflicts 5000 Shadow damage and causes the enemy target to run in horror for 4 sec, then attempts to jump to another enemy within 10 yds. Also reduces Sanity by 3%." },  -- Yogg-Saron
  [63849] = { "Exposed Heart", "The heart of the XT-002 is exposed, leaving it vulnerable." },  -- XT-002 Deconstructor
  [63891] = { "Death Ray", "Unleashes four streams of deadly energy that destroy any enemy targets they touch." },  -- Yogg-Saron
  [63976] = { "Focused Eyebeam", "Inflicts 3238 to 3762 Arcane damage to enemies within 3 yards." },  -- Kologarn
  [63978] = { "Stone Nova", "The Stone Nova inflicts 5550 to 6450 Physical damage to targets within 10 yards of the caster increasing damage taken by 5% for 10 sec.\nStacks." },  -- Kologarn
  [64004] = { "Stone Shout", "Hurls a jagged rock shard, inflicting 707 to 793 Physical damage to any enemies within 50000 yards of the target." },  -- Kologarn
  [64021] = { "Flame Breath", "Inflicts 17500 to 22500 Fire damage to enemies in a cone in front of the caster." },  -- Razorscale
  [64059] = { "Induce Madness", "Drives all nearby targets insane, reducing Sanity by 100%." },  -- Yogg-Saron
  [64062] = { "Battle Shout", "Increases the damage of nearby party members by 100% and attack speed by 20% for 30 sec." },  -- Razorscale
  [64125] = { "Squeeze", "Grabs a nearby enemy and squeezes the life out of them, inflicting 6000 Physical damage every second." },  -- Yogg-Saron
  [64145] = { "Diminish Power", "Weakens enemy units in a large area around the caster, reducing the damage they do by 20%.  Channeled." },  -- Yogg-Saron
  [64147] = { "Crush", "Crushes enemy targets along the path of the tentacle's attack, dealing 15200 to 16800 Physical damage to affected units." },  -- Yogg-Saron
  [64151] = { "Whirling Trip", "Attacks the target with a spinning strike, knocking down and stunning them for 2 sec and inflicting increased weapon damage." },  -- Thorim
  [64152] = { "Draining Poison", "Inflicts 21000 Nature damage to an enemy and drains 21000 Mana over 18 sec." },  -- Yogg-Saron
  [64153] = { "Black Plague", "Infects an enemy target with the plague, causing it to periodically retch uncontrollably." },  -- Yogg-Saron
  [64156] = { "Apathy", "Reduces the attack and casting speeds of an enemy target by 60% and slows its movement by 60%.  Lasts 20 sec." },  -- Yogg-Saron
  [64157] = { "Curse of Doom", "Dooms the target, inflicting 20000 Shadow damage after 12 sec." },  -- Yogg-Saron
  [64163] = { "Lunatic Gaze", "Looking into the maw of madness unhinges your mind, inflicting 5700 to 6300 Shadow damage and reducing Sanity by 4% every 1 sec. for as long as you are facing the caster." },  -- Yogg-Saron
  [64168] = { "Lunatic Gaze", "Looking into the laughing skull unhinges your mind, inflicting 1750 Shadow damage and reducing Sanity by 2% every 1 sec. for as long as you are facing the caster." },  -- Yogg-Saron
  [64169] = { "Sanity Well", "Standing in the well brings you back to your senses, regenerating 20% Sanity every 2 sec. Damage done is reduced by 50% while you remain in the well." },  -- Yogg-Saron
  [64171] = { "Titanic Storm", "Channels a powerful storm of titan energy that periodically strikes at enemy targets with bolts of lightning strong enough to destroy weakened immortal creatures." },  -- Yogg-Saron
  [64174] = { "Hodir's Protective Gaze", "Allows Hodir to save a friendly target who sustains fatal damage by encasing them in a nearly impenetrable block of ice. Hodir must rest after performing this action." },  -- Yogg-Saron
  [64189] = { "Deafening Roar", "Deals 7600 to 8400 physical damage and silences enemies for 4 sec." },  -- Yogg-Saron
  [64203] = { "Void Zone", "Summon a Void Zone that deals Shadow damage to enemies that stand within it." },  -- XT-002 Deconstructor
  [64210] = { "Life Spark", "Summon a Life Spark that deals damage to nearby enemies." },  -- XT-002 Deconstructor
  [64227] = { "Static Charged", "Deals Nature damage to all enemies within 500 yards every 3 sec." },  -- XT-002 Deconstructor
  [64290] = { "Stone Grip", "Squeezes the life out of the target, stunning it and inflicting 2925 to 3075 Physical damage every 1 sec until Kologarn's Arm sustains 100,000 damage." },  -- Kologarn
  [64320] = { "Rune of Power", "Summons a Rune of Power under a random friendly target. This rune increases damage by 50% of all friendly and enemy targets within 5 yards. Lasts 0.8 sec." },  -- The Assembly of Iron
  [64348] = { "Hand Pulse", "Fires a pulse of energy towards a random enemy, causing  4242 to 4758 Spellfire damage to all enemies in a cone facing the target enemy." },  -- Mimiron
  [64381] = { "Strength of the Pack", "The presence of other members of the pack increases damage done by 30% to all members of the pack within 10 yards." },  -- Auriaya
  [64383] = { "Self Repair", "Heals the caster for 50% of their total health. This is an automatic process that is triggered when the caster reaches low health. If all three parts are destroyed before any can repair themselves, the repair process will be interrupted and the caster will be permanently destroyed." },  -- Mimiron
  [64386] = { "Terrifying Screech", "The screech strikes fear into the hearts of all nearby enemies, causing them to flee in horror for 3 sec." },  -- Auriaya
  [64389] = { "Sentinel Blast", "A massive blast that inflicts 3500 Shadow damage and increases Shadow damage taken by 100% for 5 sec." },  -- Auriaya
  [64396] = { "Guardian Swarm", "Targets a player to be assaulted by the Guardian Swarm." },  -- Auriaya
  [64414] = { "Load into Catapult", "Load yourself into the catapult arm, using yourself as ammunition." },  -- Flame Leviathan
  [64422] = { "Sonic Screech", "A Sonic Shockwave that deals 60125 to 69875 Physical damage to all enemies in its path.  The Shockwave damage is split between all targets in its path." },  -- Auriaya
  [64444] = { "Magnetic Core", "Deploying this magnet under the Aerial Command Unit will temporarily bring it to the ground and disable it. While it remains disabled, it will take an additional 50% damage from all sources." },  -- Mimiron
  [64455] = { "Feral Essence", "Each essence increases the damage dealt by the Feral Defender by 50%.  The Feral Defender can revive itself at the cost of one of its Feral Essences." },  -- Auriaya
  [64459] = { "Seeping Feral Essence", "The Seeping Essence of the Feral Defender Inflicts 4500 Shadow damage every 1 sec." },  -- Auriaya
  [64465] = { "Shadow Beacon", "The target becomes a beacon for Yogg-Saron's Empowering Shadows." },  -- Yogg-Saron
  [64468] = { "Empowering Shadows", "Empowers friendly units within 20 yds. of the target, causing them to regenerate 225000 Health over 20 sec." },  -- Yogg-Saron
  [64473] = { "Strength of the Creator", "Damage increased by 20%." },  -- Ignis the Furnace Master
  [64478] = { "Feral Pounce", "The Feral Defender pounces the target stunning them for 4 sec and inflicting Shadow damage every 1 sec." },  -- Auriaya
  [64482] = { "Tower of Life", "The charged orbital defenses provide the Leviathan with additional power. Health increased. Damage from fire reduced." },  -- Flame Leviathan
  [64496] = { "Feral Rush", "Charges an enemy, dealing Shadow damage and interrupting spell cast for 6 sec." },  -- Auriaya
  [64503] = { "Water", "Moving a Molten Iron Construct into the water cools it instantly, leaving it Brittle so a heavy hit can shatter it." },  -- Ignis the Furnace Master
  [64528] = { "Melt Ice", "Attempts to melt a nearby Flash Freeze, inflicting Fire damage equal to 100% of its total health over 10 sec." },  -- Hodir
  [64561] = { "Flames", "Fires spread across the floor, inflicting Fire damage to players standing in them. Frost Bombs and Flame Suppressant put them out." },  -- Mimiron
  [64570] = { "Flame Suppressant", "Sprays Flame Suppressant into the air, coating the room and dousing all flames. In addition, any enemies affected will have their cast speed slowed by 50% for 8 sec." },  -- Mimiron
  [64606] = { "Nature Bomb", "Nature Bombs sprout around players and explode after a short time, inflicting Nature damage to players nearby." },  -- Freya
  [64616] = { "Deafening Siren", "Silences all enemies within 10 yards of the caster." },  -- Mimiron
  [64619] = { "Water Spray", "Shoots a powerful cone of water that douses any flames within 15 yards, and deals 18850 to 21150 Frost damage and knocks back any enemies caught in the spray." },  -- Mimiron
  [64627] = { "Frost Bomb", "A Frost Bomb lands near the flames and explodes after a few seconds, putting out nearby fires and inflicting Frost damage to players close by." },  -- Mimiron
  [64660] = { "First Aid Kit", "Heals your passenger fully over 4 sec." },  -- Flame Leviathan
  [64666] = { "Savage Pounce", "A savage pounce that inflicts 2775 to 3225 Physical damage and an additional 2313 to 2687 Physical damage every 1 sec for 5 sec." },  -- Auriaya
  [64668] = { "Magnetic Field", "Projects a magnetic field towards the target, locking them in place. In addition, the target will take an extra 30% damage from all sources. Lasts 6 sec." },  -- Mimiron
  [64677] = { "Shield Generator", "Activates the shield generator on the Siege Engine, absorbing a limited amount of Physical, Fire, Frost and Arcane damage taken for 5 sec." },  -- Flame Leviathan
  [64696] = { "Lightning Bolt", "Blasts an enemy with lightning, inflicting Nature damage." },  -- Razorscale
  [64757] = { "Stormstrike", "Instantly attack with both weapons.  In addition, the next 2 sources of Nature damage dealt to the target are increased by 20%.  Lasts 12 sec." },  -- Razorscale
  [64759] = { "Chain Lightning", "Strikes an enemy with a lightning bolt that arcs to another nearby enemy. The spell affects up to 5 targets, inflicting greater Nature damage to each successive target." },  -- Razorscale
  [64771] = { "Fuse Armor", "Reduces the armor, attack and movement speed of an enemy by 20% for 20 sec." },  -- Razorscale
  [64979] = { "Anti-Air Rocket", "Fires an explosive missile that explodes on contact with air targets." },  -- Flame Leviathan
  [65075] = { "Tower of Flames", "The charged orbital defenses provide the Leviathan with additional power. Health and Fire damage increased." },  -- Flame Leviathan
  [65076] = { "Tower of Storms", "The charged orbital defenses provide the Leviathan with additional power. Health and damage increased." },  -- Flame Leviathan
  [65077] = { "Tower of Frost", "The charged orbital defenses provide the Leviathan with additional power. Health increased. Nearby enemies snared." },  -- Flame Leviathan
  [65101] = { "Emergency Mode", "Activates a heightened response mode in emergency situations, increasing damage and health by 25%." },  -- Mimiron
  [65134] = { "Storm Power", "Charges a nearby friendly target with lightning, increasing critical strike damage by 135% for 30 sec." },  -- Hodir
  [65210] = { "Destabilization Matrix", "Channels a beam of titan energy that destabalizes the molecular structure of certain Saronite based creatures, reducing attack speed by 100% and casting speed by 300%. Lasts 30 sec." },  -- Yogg-Saron
  [65280] = { "Singed", "Singes the enemy, inflicting 3000 Fire damage and increasing damage taken from magical spells and effects by 2% for 25 sec. Stacks up to 30 times." },  -- Hodir
  [65294] = { "Empowered", "Empowers an Immortal Guardian, increasing the damage it deals when its health value is high." },  -- Yogg-Saron
  [65667] = { "Heat", "Blasts all nearby Iron Constructs with intense heat, increasing their movement speed by 5 and haste by 5. This effect stacks up to 10 times. If this effect stacks to 10, the affected Iron Construct will become Molten." },  -- Ignis the Furnace Master
  [65737] = { "Heartbreak", "The heart of the XT-002 Deconstructor has been severed, removing the combat limitations of the XT-002 Deconstructor.  Damage increased by 15%. Health increased by 50%." },  -- XT-002 Deconstructor
  [67372] = { "Grab Pyrite", "Use your hook and chain to grab the targeted crate." },  -- Flame Leviathan
}

local BT_DESC = {
  [751]  = "Once a sacred temple of the draenei, the Black Temple fell to the orcish Shadow Council and later to Illidan Stormrage, who rules Outland from its spire. Akama and the Ashtongue Deathsworn have opened its gates to those bold enough to challenge the Betrayer.",
  [1582] = "Commander of Illidan's naga forces, High Warlord Naj'entus guards the temple's flooded outskirts and impales intruders on the spines that grow from his body.",
  [1583] = "Supremus, a towering abyssal infused with fel power, stands as the gatekeeper of the Black Temple's inner sanctum.",
  [1584] = "Akama's shade, torn from him by Illidan's will, is held captive by Ashtongue Channelers. Free it so Akama can reclaim his soul.",
  [1585] = "Once the first death knight, Teron Gorefiend now serves Illidan, binding the spirits of his victims to fight their former allies.",
  [1586] = "The fel orc Gurtogg Bloodboil oversees the Illidari blood mills, where Bloodboil's fury is matched only by his strength.",
  [1587] = "Within the Reliquary, the tortured souls of the draenei dead have coalesced into three Essences: Suffering, Desire, and Anger.",
  [1588] = "Illidan's shivarra consort, Mother Shahraz, guards the temple's upper halls with seductive and deadly magics.",
  [1589] = "Illidan's most trusted lieutenants — a paladin, rogue, mage, and priest — defend the approach to the Betrayer's throne as one.",
  [1590] = "Illidan Stormrage, the Betrayer, awaits atop the Black Temple, wielding the Warglaives of Azzinoth and the demonic power he stole from the Skull of Gul'dan.",
}

local BT = {
  -- High Warlord Naj'entus
  [39837] = { "Impaling Spine", "Impales a random player, inflicting heavy Physical damage and stunning them. An ally must remove Naj'entus' Spine from the victim to free them; the spine can then be thrown back at Naj'entus." },
  [39872] = { "Tidal Shield", "Naj'entus surrounds himself with a shield of water that makes him immune to all damage and heals him over time. Throw Naj'entus' Spine at him to shatter it." },
  [39878] = { "Tidal Burst", "When Tidal Shield is shattered, it erupts and inflicts Frost damage to all players." },
  [39835] = { "Needle Spine", "Fires spines at several random players, inflicting Physical damage to each target and allies near them." },
  [39836] = { "Horseshoe Swipe", "Naj'entus' next swing strikes up to 3 targets within 10 yards in front of him." },
  [19818] = { "Double Attack", "Naj'entus' melee attacks have a chance to strike twice." },
  -- Supremus
  [40126] = { "Molten Punch", "Supremus charges at a player and punches the ground, leaving a trail of Molten Flame." },
  [40265] = { "Molten Flame", "Rivers of fel flame that travel across the ground, inflicting Fire damage every second to players standing in them." },
  [41926] = { "Hateful Strike", "Strikes the player with the most health in melee range, other than his current target, for massive Physical damage." },
  [42055] = { "Volcanic Geyser", "Volcanoes erupt beneath random players, spewing fire that inflicts Fire damage to anyone nearby." },
  [41951] = { "Fixate", "Supremus ignores threat and pursues a random player, switching to a new target every few seconds. Run away from him." },
  -- Shade of Akama
  [40520] = { "Shade Soul Channel", "Channels dark energy into the Shade of Akama, reducing its movement speed by 30% per channel. The Shade cannot reach Akama while any channel remains." },
  [42025] = { "Spirit Mend", "Heals a friendly target and restores its health over time." },
  [42027] = { "Chain Heal", "Heals a friendly target, then jumps to heal additional nearby allies." },
  [42317] = { "Spirit Heal", "Instantly heals a friendly target for a large amount." },
  [41177] = { "Eviscerate", "A finishing move that inflicts heavy Physical damage." },
  [41978] = { "Debilitating Poison", "Coats weapons in poison that reduces the target's movement and attack speed." },
  [41178] = { "Debilitating Strike", "Strikes the target, reducing the damage it deals." },
  [41180] = { "Shield Bash", "Bashes the target with a shield, interrupting spellcasting." },
  [41975] = { "Heroic Strike", "A strong melee attack that inflicts additional Physical damage." },
  [42023] = { "Rain of Fire", "Calls down fire on an area, inflicting Fire damage to players inside it." },
  [42024] = { "Lightning Bolt", "Hurls a bolt of lightning at a player, inflicting Nature damage." },
  [40874] = { "Destructive Poison", "Akama poisons the Shade of Akama, inflicting Nature damage over time." },
  [39945] = { "Chain Lightning", "Akama strikes the Shade with lightning that arcs to nearby enemies." },
  -- Teron Gorefiend
  [40251] = { "Shadow of Death", "Marks a player for death. When it expires the player dies and rises as a Vengeful Spirit, while Shadowy Constructs form nearby." },
  [40327] = { "Atrophy", "The Shadowy Construct's strikes inflict Physical damage and reduce the target's attack speed. Stacks." },
  [40334] = { "Shadow Strikes", "The Shadowy Construct's melee attacks inflict additional Shadow damage." },
  [40325] = { "Spirit Strike", "The Vengeful Spirit strikes a Shadowy Construct for Shadow damage." },
  [40157] = { "Spirit Lance", "Hurls a lance of spirit energy at a Shadowy Construct, inflicting damage and slowing it." },
  [40175] = { "Spirit Chains", "Roots nearby Shadowy Constructs in place." },
  [40314] = { "Spirit Volley", "Inflicts damage to all Shadowy Constructs near the Vengeful Spirit." },
  [40188] = { "Summon Doom Blossom", "Teron summons Doom Blossoms that float through the room and bombard players with Shadow Bolts." },
  [40185] = { "Shadow Bolt", "Doom Blossoms hurl bolts of shadow at random players, inflicting Shadow damage." },
  [40239] = { "Incinerate", "Burns a random player, inflicting heavy Fire damage over time. Magic effect." },
  [40243] = { "Crushing Shadows", "Inflicts Shadow damage to several players and increases the Shadow damage they take. Magic effect." },
  -- Gurtogg Bloodboil
  [42005] = { "Bloodboil", "Boils the blood of the five players farthest from Gurtogg, inflicting Physical damage over time. Stacks." },
  [40484] = { "Acidic Wound", "Gurtogg's melee attacks reduce armor and inflict Nature damage over time. Stacks." },
  [40491] = { "Bewildering Strike", "Strikes the current target, disorienting them." },
  [40457] = { "Arcing Smash", "Smashes all players in front of Gurtogg for 125% weapon damage." },
  [40594] = { "Fel Rage", "Gurtogg enters a rage and fixates on a random player for 30 sec, ignoring all threat." },
  [40604] = { "Fel Rage", "The target is drawn into Gurtogg's rage, gaining health and armor while being forced to tank him." },
  [40508] = { "Fel-Acid Breath", "Breathes acid on a player, inflicting Nature damage to everyone nearby plus additional damage over time." },
  [40599] = { "Arcing Smash", "Smashes all players in front of Gurtogg for 125% weapon damage and reduces healing they receive by 50% for 4 sec." },
  [40569] = { "Fel Geyser", "When Fel Rage begins, Gurtogg charges his target and a Fel Geyser erupts, damaging nearby players." },
  [40618] = { "Insignificance", "During Fel Rage, all other players are beneath Gurtogg's notice and generate no threat." },
  -- Reliquary of Souls
  [41292] = { "Aura of Suffering", "Reduces healing received by all players by 100% while the Essence of Suffering is active." },
  [41294] = { "Fixate", "The Essence of Suffering always attacks the nearest player." },
  [41305] = { "Frenzy", "The Essence of Suffering periodically enrages, greatly increasing its attack speed." },
  [41303] = { "Soul Drain", "Drains mana from several players and inflicts damage over time. Magic effect." },
  [41542] = { "Soul Release", "Defeated Enslaved Souls release energy that restores 30% of health and mana to nearby players." },
  [41350] = { "Aura of Desire", "Damage players deal is reflected back at them, healing taken is increased, and their maximum mana steadily drops." },
  [41410] = { "Deaden", "Increases the damage the target takes by 100% for a short time. Interrupt it or swap tanks." },
  [41426] = { "Spirit Shock", "Inflicts Arcane damage and disorients the target." },
  [41431] = { "Rune Shield", "Shields the Essence of Desire, absorbing damage and preventing interrupts. Magic effect." },
  [41337] = { "Aura of Anger", "Inflicts Shadow damage to all players that increases over time." },
  [41364] = { "Seethe", "When the Essence of Anger changes targets, it seethes, increasing its damage dealt." },
  [41520] = { "Seethe", "Players who pull threat from the tank are inflicted with Seethe, increasing the damage they take." },
  [41545] = { "Soul Scream", "Inflicts Shadow damage in a frontal cone and drains mana or energy." },
  [41376] = { "Spite", "Curses several players; after a short delay they take heavy damage." },
  -- Mother Shahraz
  [41001] = { "Fatal Attraction", "Teleports several players together. They take Shadow damage while near each other; run apart to break the link." },
  [40810] = { "Saber Lash", "Strikes the target for massive damage, split between all players within 10 yards." },
  [40823] = { "Silencing Shriek", "Silences all players near Mother Shahraz." },
  [40827] = { "Sinful Beam", "A beam that chains between players, inflicting Shadow damage." },
  [40859] = { "Sinister Beam", "A beam that chains between players, inflicting Shadow damage and knocking them back." },
  [40860] = { "Vile Beam", "A beam that chains between players, inflicting Shadow damage and increasing the damage they take." },
  [40861] = { "Wicked Beam", "A beam that chains between players, inflicting Shadow damage and draining their mana." },
  -- The Illidari Council
  [41450] = { "Blessing of Protection", "Gathios makes a council member immune to physical damage for a short time." },
  [41451] = { "Blessing of Spell Warding", "Gathios makes a council member immune to magical damage for a short time." },
  [41461] = { "Judgement of Blood", "Inflicts Holy damage every second for 9 sec. Used while Seal of Blood is active." },
  [41470] = { "Judgement of Command", "Inflicts heavy Holy damage. Used while Seal of Command is active." },
  [41452] = { "Devotion Aura", "Increases the armor of all council members near Gathios." },
  [41541] = { "Consecration", "Consecrates the ground, inflicting Holy damage to players standing in it." },
  [41468] = { "Hammer of Justice", "Stuns the target for several seconds." },
  [41476] = { "Vanish", "Veras vanishes and reappears behind a random player, poisoning them." },
  [41487] = { "Envenom", "Inflicts heavy Nature damage to the target of Deadly Poison." },
  [41485] = { "Deadly Poison", "Poisons the target, inflicting Nature damage over time." },
  [41483] = { "Arcane Bolt", "Inflicts Arcane damage to the target." },
  [41481] = { "Flamestrike", "Calls down a pillar of flame, inflicting Fire damage to players in the area." },
  [41482] = { "Blizzard", "Calls down shards of ice, inflicting Frost damage to players in the area." },
  [41478] = { "Dampen Magic", "Reduces spell damage and healing done to Zerevor." },
  [41524] = { "Arcane Explosion", "Inflicts Arcane damage to all players near Zerevor." },
  [41455] = { "Circle of Healing", "Heals all council members. Interrupt it." },
  [41471] = { "Empowered Smite", "Inflicts heavy Holy damage to the target." },
  [41472] = { "Divine Wrath", "Inflicts Holy damage over time to the target." },
  [41475] = { "Reflective Shield", "Shields Lady Malande; damage it absorbs is reflected back to the attacker." },
  -- Illidan Stormrage
  [41032] = { "Shear", "Reduces the target's maximum health by 60% for a short time. Use defensive cooldowns." },
  [40904] = { "Draw Soul", "Inflicts Shadow damage to players in front of Illidan, healing him for each target hit." },
  [40832] = { "Flame Crash", "Strikes the ground, leaving fire that inflicts Fire damage to players standing in it." },
  [41917] = { "Parasitic Shadowfiend", "Infects a player with a shadowfiend that inflicts Shadow damage over time; when it expires, shadowfiends burst out and infect nearby players." },
  [40598] = { "Fireball", "While airborne, Illidan hurls fireballs at players, inflicting Fire damage in an area." },
  [40585] = { "Dark Barrage", "Bombards a player with dark energy, inflicting heavy Shadow damage over 10 sec." },
  [40611] = { "Blaze", "The Flame of Azzinoth leaves fire that inflicts Fire damage to players within 8 yards." },
  [40631] = { "Flame Blast", "Inflicts Fire damage in a cone in front of the Flame of Azzinoth." },
  [39869] = { "Uncaged Wrath", "If a Flame of Azzinoth is pulled too far from its Warglaive, it becomes enraged and devastates the raid." },
  [40932] = { "Agonizing Flames", "Inflicts Fire damage to a player and nearby allies, followed by damage over time." },
  [40506] = { "Demon Form", "Illidan transforms into a demon, attacking from range with Shadow Blast and summoning Shadow Demons." },
  [41117] = { "Summon Shadow Demons", "Summons Shadow Demons that paralyze a random player and walk toward them. Kill them before they arrive." },
  [41078] = { "Shadow Blast", "Inflicts Shadow damage to players in an area around the target." },
  [41126] = { "Flame Burst", "Inflicts Fire damage to all players." },
  [41142] = { "Aura of Dread", "Inflicts Shadow damage to players within 15 yards and increases the Shadow damage they take by 30%." },
  [40683] = { "Frenzy", "Illidan enrages, increasing his damage dealt." },
  [40761] = { "Cage Trap", "Maiev places a trap. When Illidan walks into it he is caged and stunned, and takes increased damage." },
}

do
  local data = EJ.ej.DATA
  local function placeholder(t) return t == nil or t == "" or t:match("^Section %d+$") end
  for _, inst in ipairs(data and data.instances or {}) do
    local idesc = BT_DESC[inst.id] or ULD_DESC[inst.id]
    if idesc and (inst.desc or "") == "" then inst.desc = idesc end
    for _, enc in ipairs(inst.encounters or {}) do
      local isBT = BT_ENCOUNTERS[enc.id]
      if isBT and BT_DESC[enc.id] and (enc.desc or "") == "" then enc.desc = BT_DESC[enc.id] end
      local texts = (isBT and BT) or (ULD_ENCOUNTERS[enc.id] and ULD)
      for _, s in ipairs(enc.sections or {}) do
        local ph = placeholder(s.title)
        if s.spell and s.spell > 0 and (ph or (s.body or "") == "") then
          local e = texts and texts[s.spell]
          if e then
            if ph then s.title = e[1] end
            if (s.body or "") == "" then s.body = e[2] end
          elseif ph then
            local name = GetSpellInfo and GetSpellInfo(s.spell)
            if name then s.title = name end
          end
        end
      end
    end
  end
end
