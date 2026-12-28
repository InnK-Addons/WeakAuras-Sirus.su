local _, TemplatePrivate = ...
local WeakAuras = WeakAuras
local L = WeakAuras.L
local GetSpellInfo, tinsert, GetItemInfo, C_Timer = GetSpellInfo, tinsert, GetItemInfo, C_Timer

local function GetSpellIcon(spellID)
  return (select(3, GetSpellInfo(spellID)))
end
-- The templates tables are created on demand
local templates =
  {
    class = { },
    constellation = {},
    general = {
      title = L["General"],
      icon = GetSpellIcon(49238),
      args = {}
    },
  }

local manaIcon                                                                = "Interface\\Icons\\spell_frost_manarecharge.blp"
local rageIcon                                                                = "Interface\\Icons\\ability_racial_bloodrage.blp"
local comboPointsIcon                                                         = "Interface\\Icons\\ability_backstab"

local powerTypes =
  {
    [SPELL_POWER_MANA] = { name = MANA, icon = manaIcon },
    [SPELL_POWER_RAGE] = { name = RAGE, icon = rageIcon },
    [SPELL_POWER_FOCUS] = { name = FOCUS, icon = "Interface\\Icons\\ability_hunter_focusfire" },
    [SPELL_POWER_ENERGY] = { name = ENERGY, icon = "Interface\\Icons\\spell_shadow_shadowworddominate" },
    [4] = { name = COMBAT_TEXT_SHOW_COMBO_POINTS_TEXT, icon = comboPointsIcon },
    [SPELL_POWER_RUNIC_POWER] = { name = RUNIC_POWER, icon = "Interface\\Icons\\Spell_DeathKnight_FrostStrike" },
    [SPELL_POWER_CHI] = { name = CHI_POWER, icon = "Interface\\Icons\\ability_monk_chibrew" },
    [99] = { name = L["Stagger"], icon = GetSpellIcon(124274) },
  }

-- Collected by WeakAurasTemplateCollector:
--------------------------------------------------------------------------------

templates.class.WARRIOR = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 469, type = "buff", unit = "player"}, -- Commanding Shout
        { spell = 2565, type = "buff", unit = "player"}, -- Shield Block
        { spell = 6673, type = "buff", unit = "player"}, -- Battle Shout
        { spell = 18499, type = "buff", unit = "player"}, -- Berserker Rage
        { spell = 12292, type = "buff", unit = "player"}, -- Death Wish
        { spell = 12328, type = "buff", unit = "player"}, -- Sweeping Strikes
        { spell = 12317, type = "buff", unit = "player"}, -- Enrage
        { spell = 12319, type = "buff", unit = "player"}, -- Flurry
        { spell = 12975, type = "buff", unit = "player"}, -- Last Stand
        { spell = 23920, type = "buff", unit = "player"}, -- Spell Reflection
        { spell = 46913, type = "buff", unit = "player"}, -- Bloodsurge
        { spell = 871, type = "buff", unit = "player"}, -- Shield Wall
        { spell = 1719, type = "buff", unit = "player"}, -- Recklessness
        { spell = 50227, type = "buff", unit = "player"}, -- Sword and Board
        { spell = 52437, type = "buff", unit = "player"}, -- Sudden Death
        { spell = 55694, type = "buff", unit = "player"}, -- Enraged Regeneration
        { spell = 60503, type = "buff", unit = "player"}, -- Taste for Blood
      },
      icon = GetSpellIcon(2565)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 355, type = "debuff", unit = "target"}, -- Taunt
        { spell = 676, type = "debuff", unit = "target"}, -- Disarm
        { spell = 694, type = "debuff", unit = "target"}, -- Mocking Blow
        { spell = 772, type = "debuff", unit = "target"}, -- Rend
        { spell = 1160, type = "debuff", unit = "target"}, -- Demoralizing Shout
        { spell = 1715, type = "debuff", unit = "target"}, -- Hamstring
        { spell = 5246, type = "debuff", unit = "target"}, -- Intimidating Shout
        { spell = 6343, type = "debuff", unit = "target"}, -- Thunder Clap
        { spell = 7386, type = "debuff", unit = "target"}, -- Sunder Armor
        { spell = 12289, type = "debuff", unit = "target"}, -- Improved Hamstring
        { spell = 12294, type = "debuff", unit = "target"}, -- Mortal Strike
        { spell = 12797, type = "debuff", unit = "target"}, -- Improved Revenge
        { spell = 12809, type = "debuff", unit = "target"}, -- Concussion Blow
        { spell = 7922, type = "debuff", unit = "target"}, -- Charge Stun
        { spell = 12323, type = "debuff", unit = "target"}, -- Piercing Howl
        { spell = 64382, type = "debuff", unit = "target"}, -- Shattering Throw
      },
      icon = GetSpellIcon(12809)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 72, type = "ability", debuff = true, requiresTarget = true, form = {1, 2}}, -- Shield Bash
        { spell = 78, type = "ability", queued = true}, -- Heroic Strike
        { spell = 100, type = "ability", requiresTarget = true, form = 1}, -- Charge
        { spell = 355, type = "ability", debuff = true, requiresTarget = true, form = 2}, -- Taunt
        { spell = 469, type = "ability", buff = true}, -- Commanding Shout
        { spell = 676, type = "ability", debuff = true, requiresTarget = true, form = 2}, -- Disarm
        { spell = 694, type = "ability", debuff = true, requiresTarget = true, form = {1, 2}}, -- Mocking Blow
        { spell = 772, type = "ability", debuff = true, requiresTarget = true}, -- Rend
        { spell = 845, type = "ability", queued = true}, -- Cleave
        { spell = 871, type = "ability", buff = true, form = 2}, -- Shield Wall
        { spell = 1160, type = "ability", debuff = true}, -- Demoralizing Shout
        { spell = 1161, type = "ability", debuff = true}, -- Challenging Shout
        { spell = 1464, type = "ability", requiresTarget = true, buff = true, buffId = 46913}, -- Slam
        { spell = 1680, type = "ability", buff = true, buffId = 46913, form = 3}, -- Whirlwind
        { spell = 1715, type = "ability", requiresTarget = true, form = {1, 2}}, -- Hamstring
        { spell = 1719, type = "ability", buff = true, form = 3}, -- Recklessness
        { spell = 2565, type = "ability", buff = true, form = 2}, -- Shield Block
        { spell = 2687, type = "ability", buff = true}, -- Bloodrage
        { spell = 3411, type = "ability", requiresTarget = true, form = 2}, -- Intervene
        { spell = 5246, type = "ability", debuff = true, requiresTarget = true}, -- Intimidating Shout
        { spell = 5308, type = "ability", overlayGlow = true, requiresTarget = true, form = {1, 3}}, -- Execute
        { spell = 6343, type = "ability", debuff = true, form = {1, 2}}, -- Thunder Clap
        { spell = 6552, type = "ability", requiresTarget = true, form = 3}, -- Pummel
        { spell = 6572, type = "ability", overlayGlow = true, requiresTarget = true, usable = true, form = 2}, -- Revenge
        { spell = 6673, type = "ability", buff = true}, -- Battle Shout
        { spell = 7384, type = "ability", requiresTarget = true, buff = true, buffId = 60503, form = 1}, -- Overpower
        { spell = 7386, type = "ability", requiresTarget = true, debuff = true}, -- Sunder Armor
        { spell = 12323, type = "ability", debuff = true, talent = 46}, -- Piercing Howl
        { spell = 12328, type = "ability", buff = true, talent = 53}, -- Sweeping Strikes
        { spell = 12294, type = "ability", requiresTarget = true, talent = 20}, -- Mortal Strike
        { spell = 12809, type = "ability", requiresTarget = true, debuff = true, talent = 94}, -- Concussion Blow
        { spell = 12975, type = "ability", buff = true, talent = 86}, -- Last Stand
        { spell = 12292, type = "ability", buff = true, talent = 13}, -- Death Wish
        { spell = 18499, type = "ability", buff = true}, -- Berserker Rage
        { spell = 20230, type = "ability", buff = true, form = 1}, -- Retaliation
        { spell = 20252, type = "ability", requiresTarget = true, form = 3}, -- Intercept
        { spell = 20243, type = "ability", requiresTarget = true, talent = 102}, -- Devastate
        { spell = 23881, type = "ability", requiresTarget = true, talent = 58}, -- Bloodthirst
        { spell = 23920, type = "ability", buff = true, form = {1, 2}}, -- Spell Reflection
        { spell = 23922, type = "ability", requiresTarget = true, talent = 99}, -- Shield Slam
        { spell = 29801, type = "ability", requiresTarget = true, talent = 61}, -- Rampage
        { spell = 34428, type = "ability", requiresTarget = true, usable = true}, -- Victory Rush
        { spell = 46924, type = "ability", buff = true}, -- Bladestorm
        { spell = 55694, type = "ability", buff = true}, -- Enraged Regeneration
        { spell = 57755, type = "ability", requiresTarget = true}, -- Heroic Throw
        { spell = 60970, type = "ability", talent = 65}, -- Heroic Fury
        { spell = 64382, type = "ability", requiresTarget = true, debuff = true, form = 1}, -- Shattering Throw
        { spell = 46968, type = "ability", usable = true}, -- Shockwave
      },
      icon = GetSpellIcon(64382)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = rageIcon,
    }
  }
}

templates.class.PALADIN = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 498, type = "buff", unit = "player"}, -- Divine Protection
        { spell = 642, type = "buff", unit = "player"}, -- Divine Shield
        { spell = 1022, type = "buff", unit = "group"}, -- Blessing of Protection
        { spell = 1044, type = "buff", unit = "group"}, -- Blessing of Freedom
        { spell = 6940, type = "buff", unit = "group"}, -- Blessing of Sacrifice
        { spell = 1038, type = "buff", unit = "target"}, -- Hand of Salvation
        { spell = 19740, type = "buff", unit = "player"}, -- Blessing of Might
        { spell = 20217, type = "buff", unit = "player"}, -- Blessing of Kings
        { spell = 20925, type = "buff", unit = "player"}, -- Holy Shield
        { spell = 25780, type = "buff", unit = "player"}, -- Righteous Fury
        { spell = 31821, type = "buff", unit = "player"}, -- Aura Mastery
        { spell = 31842, type = "buff", unit = "player"}, -- Divine Illumination
        { spell = 31850, type = "buff", unit = "player"}, -- Ardent Defender
        { spell = 31884, type = "buff", unit = "player"}, -- Avenging Wrath
        { spell = 53563, type = "buff", unit = "target"}, -- Beacon of Light
        { spell = 54428, type = "buff", unit = "player"}, -- Divine Plea
      },
      icon = GetSpellIcon(6940)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 853, type = "debuff", unit = "target"}, -- Hammer of Justice
        { spell = 20170, type = "debuff", unit = "target"}, -- Stun (Seal of Justice)
        { spell = 31803, type = "debuff", unit = "target"}, -- Holy Vengeance
        { spell = 31935, type = "debuff", unit = "target"}, -- Avenger's Shield
        { spell = 62124, type = "debuff", unit = "target"}, -- Hand of Reckoning
      },
      icon = GetSpellIcon(853)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 498, type = "ability", buff = true}, -- Divine Protection
        { spell = 633, type = "ability"}, -- Lay on Hands
        { spell = 642, type = "ability", buff = true}, -- Divine Shield
        { spell = 25780, type = "ability", buff = true}, -- Righteous Fury
        { spell = 853, type = "ability", requiresTarget = true, debuff = true}, -- Hammer of Justice
        { spell = 879, type = "ability", requiresTarget = true, usable = true}, -- Exorcism
        { spell = 1022, type = "ability", buff = true}, -- Blessing of Protection
        { spell = 1044, type = "ability", buff = true}, -- Blessing of Freedom
        { spell = 1152, type = "ability"}, -- Purify
        { spell = 2812, type = "ability"}, -- Holy Wrath
        { spell = 4987, type = "ability"}, -- Cleanse
        { spell = 6940, type = "ability"}, -- Blessing of Sacrifice
        { spell = 10326, type = "ability", debuff = true, requiresTarget = true, usable = true}, -- Turn Evil
        { spell = 19876, type = "ability", buff = true}, -- Shadow Resistance Aura
        { spell = 19888, type = "ability", buff = true}, -- Frost Resistance Aura
        { spell = 19891, type = "ability", buff = true}, -- Fire Resistance Aura
        { spell = 20066, type = "ability", requiresTarget = true, debuff = true, talent = 99}, -- Repentance
        { spell = 20164, type = "ability", buff = true}, -- Seal of Justice
        { spell = 20165, type = "ability", buff = true}, -- Seal of Light
        { spell = 20166, type = "ability", buff = true}, -- Seal of Wisdom
        { spell = 20271, type = "ability", buff = true, requiresTarget = true}, -- Judgement
        { spell = 20375, type = "ability", buff = true, talent = 88}, -- Seal of Command
        { spell = 20473, type = "ability", talent = 17}, -- Holy Shock
        { spell = 20925, type = "ability", buff = true, talent = 59}, -- Holy Shield
        -- { spell = 21082, type = "ability", buff = true}, -- Seal of the Crusader
        { spell = 21084, type = "ability", buff = true}, -- Seal of Righteousness
        { spell = 24275, type = "ability", requiresTarget = true, usable = true}, -- Hammer of Wrath
        { spell = 26573, type = "ability"}, -- Consecration
        { spell = 31789, type = "ability"}, -- Righteous Defense
        { spell = 31842, type = "ability", buff = true, talent = 20}, -- Divine Illumination
        { spell = 31884, type = "ability", buff = true}, -- Avenging Wrath
        { spell = 31892, type = "ability", buff = true}, -- Seal of Blood
        { spell = 31935, type = "ability", talent = 62}, -- Avenger's Shield
        { spell = 35395, type = "ability", requiresTarget = true, talent = 102}, -- Crusader Strike
        { spell = 53385, type = "ability", talent = 104}, -- Divine Storm
        { spell = 53595, type = "ability", talent = 61}, -- Hammer of the Righteous
        -- { spell = 348704, type = "ability", buff = true}, -- Seal of Vengeance
        { spell = 1038, type = "ability", requiresTarget = true, buff = true, unit = "target", usable = true}, -- Hand of Salvation
        { spell = 31821, type = "ability", buff = true, usable = true}, -- Aura Mastery
        { spell = 53563, type = "ability", requiresTarget = true, buff = true, unit = "target", usable = true}, -- Beacon of Light
        { spell = 53600, type = "ability", requiresTarget = true, usable = true}, -- Shield of the Righteous
        { spell = 54428, type = "ability", buff = true, usable = true}, -- Divine Plea
        { spell = 62124, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Hand of Reckoning
      },
      icon = GetSpellIcon(53595)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = manaIcon,
    },
  }
}

templates.class.HUNTER = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 136, type = "buff", unit = "pet"}, -- Mend Pet
        { spell = 3045, type = "buff", unit = "player"}, -- Rapid Fire
        { spell = 5384, type = "buff", unit = "player"}, -- Feign Death
        { spell = 6197, type = "buff", unit = "player"}, -- Eagle Eye
        { spell = 19621, type = "buff", unit = "pet"}, -- Frenzy
        { spell = 24450, type = "buff", unit = "pet"}, -- Prowl
        { spell = 5118, type = "buff", unit = "player"}, -- Aspect of the Cheetah
        { spell = 13159, type = "buff", unit = "player"}, -- Aspect of the Pack
        { spell = 13165, type = "buff", unit = "player"}, -- Aspect of the Hawk
        { spell = 19263, type = "buff", unit = "player"}, -- Deterrence
        { spell = 19506, type = "buff", unit = "player"}, -- Trueshot Aura
        { spell = 19574, type = "buff", unit = "player"}, -- Bestial Wrath
        { spell = 34471, type = "buff", unit = "player"}, -- The Beast Within
        { spell = 34720, type = "buff", unit = "player"}, -- Thrill of the Hunt
        { spell = 35098, type = "buff", unit = "player"}, -- Rapid Killing
        { spell = 53220, type = "buff", unit = "player"}, -- Improved Steady Shot
        { spell = 53257, type = "buff", unit = "player"}, -- Cobra Strikes
        { spell = 54216, type = "buff", unit = "player"}, -- Master's Call
        { spell = 54227, type = "buff", unit = "player"}, -- Rapid Recuperation
        { spell = 56453, type = "buff", unit = "player"}, -- Lock and Load
      },
      icon = GetSpellIcon(24450)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 1130, type = "debuff", unit = "target"}, -- Hunter's Mark
        { spell = 1513, type = "debuff", unit = "target"}, -- Scare Beast
        { spell = 1978, type = "debuff", unit = "target"}, -- Serpent Sting
        { spell = 2649, type = "debuff", unit = "target"}, -- Growl
        { spell = 2974, type = "debuff", unit = "target"}, -- Wing Clip
        { spell = 3034, type = "debuff", unit = "target"}, -- Viper Sting
        { spell = 3043, type = "debuff", unit = "target"}, -- Scorpid Sting
        { spell = 3355, type = "debuff", unit = "multi"}, -- Freezing Trap
        { spell = 5116, type = "debuff", unit = "target"}, -- Concussive Shot
        { spell = 24394, type = "debuff", unit = "target"}, -- Intimidation
        { spell = 3674, type = "debuff", unit = "target"}, -- Black Arrow
        { spell = 19386, type = "debuff", unit = "target"}, -- Wyvern Sting
        { spell = 19503, type = "debuff", unit = "target"}, -- Scatter Shot
        { spell = 20736, type = "debuff", unit = "target"}, -- Distracting Shot
        { spell = 34490, type = "debuff", unit = "target"}, -- Silencing Shot
        { spell = 35101, type = "debuff", unit = "target"}, -- Concussive Barrage
        { spell = 53301, type = "debuff", unit = "target"}, -- Explosive Shot
      },
      icon = GetSpellIcon(24394)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 781, type = "ability"}, -- Disengage
        { spell = 1130, type = "ability", requiresTarget = true, debuff = true}, -- Hunter's Mark
        { spell = 1495, type = "ability", requiresTarget = true, usable = true}, -- Mongoose Bite
        { spell = 1499, type = "ability"}, -- Freezing Trap
        { spell = 1510, type = "ability"}, -- Volley
        { spell = 1513, type = "ability", requiresTarget = true, debuff = true}, -- Scare Beast
        { spell = 1543, type = "ability", duration = 30}, -- Flare
        { spell = 1978, type = "ability", requiresTarget = true, debuff = true}, -- Serpent Sting
        { spell = 2643, type = "ability"}, -- Multi-Shot
        { spell = 2649, type = "ability", requiresTarget = true, debuff = true}, -- Growl
        { spell = 2973, type = "ability", queued = true}, -- Raptor Strike
        { spell = 2974, type = "ability", requiresTarget = true, debuff = true}, -- Wing Clip
        { spell = 3034, type = "ability", requiresTarget = true, debuff = true}, -- Viper Sting
        { spell = 3043, type = "ability", requiresTarget = true, debuff = true}, -- Scorpid Sting
        { spell = 3044, type = "ability", overlayGlow = true, requiresTarget = true}, -- Arcane Shot
        { spell = 3045, type = "ability", buff = true}, -- Rapid Fire
        { spell = 5116, type = "ability", requiresTarget = true, debuff = true}, -- Concussive Shot
        { spell = 5384, type = "ability", buff = true, unit = "player"}, -- Feign Death
        { spell = 13795, type = "ability"}, -- Immolation Trap
        { spell = 13809, type = "ability"}, -- Frost Trap
        { spell = 13813, type = "ability"}, -- Explosive Trap
        { spell = 16827, type = "ability", requiresTarget = true}, -- Claw
        { spell = 19263, type = "ability", buff = true}, -- Deterrence
        { spell = 19306, type = "ability", requiresTarget = true, usable = true, talent = 96}, -- Counterattack
        { spell = 19434, type = "ability", overlayGlow = true, requiresTarget = true, talent = 47}, -- Aimed Shot
        { spell = 19386, type = "ability", requiresTarget = true, debuff = true, talent = 100}, -- Wyvern Sting
        { spell = 19503, type = "ability", requiresTarget = true, debuff = true, talent = 52}, -- Scatter Shot
        { spell = 19574, type = "ability", buff = true, talent = 18}, -- Bestial Wrath
        { spell = 19577, type = "ability", requiresTarget = true, debuff = true, talent = 13}, -- Intimidation
        { spell = 19801, type = "ability", requiresTarget = true}, -- Tranquilizing Shot
        { spell = 20736, type = "ability", requiresTarget = true}, -- Distracting Shot
        { spell = 23989, type = "ability", talent = 103}, -- Readiness
        { spell = 34120, type = "ability", requiresTarget = true}, -- Steady Shot
        { spell = 34477, type = "ability", requiresTarget = true, debuff = true}, -- Misdirection
        { spell = 34490, type = "ability", requiresTarget = true, debuff = true, talent = 60}, -- Silencing Shot
        { spell = 34600, type = "ability"}, -- Snake Trap
        { spell = 53209, type = "ability", overlayGlow = true, requiresTarget = true, talent = 66}, -- Chimera Shot
        { spell = 53301, type = "ability", overlayGlow = true, requiresTarget = true, talent = 106}, -- Explosive Shot
        { spell = 53351, type = "ability", requiresTarget = true, usable = true}, -- Kill Shot
        { spell = 3674, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Black Arrow
        { spell = 5118, type = "ability", buff = true, usable = true}, -- Aspect of the Cheetah
        { spell = 13159, type = "ability", buff = true, usable = true}, -- Aspect of the Pack
        { spell = 13165, type = "ability", buff = true, usable = true}, -- Aspect of the Hawk
        { spell = 34026, type = "ability", usable = true}, -- Kill Command
        { spell = 53271, type = "ability", requiresTarget = true, usable = true}, -- Master's Call
      },
      icon = GetSpellIcon(53351)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = manaIcon,
    },
  }
}

templates.class.ROGUE = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 2983, type = "buff", unit = "player"}, -- Sprint
        { spell = 5171, type = "buff", unit = "player"}, -- Slice and Dice
        { spell = 5277, type = "buff", unit = "player"}, -- Evasion
        { spell = 13750, type = "buff", unit = "player"}, -- Adrenaline Rush
        { spell = 13877, type = "buff", unit = "player"}, -- Blade Fury
        { spell = 14177, type = "buff", unit = "player"}, -- Cold Blood
        { spell = 14149, type = "buff", unit = "player"}, -- Remorseless
        { spell = 14278, type = "buff", unit = "player"}, -- Ghostly Strike
        { spell = 1784, type = "buff", unit = "player"}, -- Stealth
        { spell = 1966, type = "buff", unit = "player"}, -- Feint
        { spell = 11327, type = "buff", unit = "player"}, -- Vanish
        { spell = 31224, type = "buff", unit = "player"}, -- Cloak of Shadows
        { spell = 31665, type = "buff", unit = "player"}, -- Master of Subtlety
        { spell = 32645, type = "buff", unit = "player"}, -- Envenom
        { spell = 36554, type = "buff", unit = "player"}, -- Shadowstep
        { spell = 51690, type = "buff", unit = "player"}, -- Killing Spree
        { spell = 51713, type = "buff", unit = "player"}, -- Shadow Dance
      },
      icon = GetSpellIcon(14278)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 703, type = "debuff", unit = "target"}, -- Garrote
        { spell = 8643, type = "debuff", unit = "target"}, -- Kidney SHot
        { spell = 14251, type = "debuff", unit = "target"}, -- Riposte
        { spell = 11198, type = "debuff", unit = "target"}, -- Expose Armor
        { spell = 18425, type = "debuff", unit = "target"}, -- Kick - Silenced
        { spell = 17348, type = "debuff", unit = "target"}, -- Hemorrhage
        { spell = 14183, type = "debuff", unit = "target"}, -- Premeditation
        { spell = 1330, type = "debuff", unit = "target"}, -- Garrote - Silence
        { spell = 1776, type = "debuff", unit = "target"}, -- Gouge
        { spell = 1833, type = "debuff", unit = "target"}, -- Cheap Shot
        { spell = 1943, type = "debuff", unit = "target"}, -- Rupture
        { spell = 2094, type = "debuff", unit = "target"}, -- Blind
        { spell = 2818, type = "debuff", unit = "target"}, -- Deadly Poison
        { spell = 3409, type = "debuff", unit = "target"}, -- Crippling Poison
        { spell = 5760, type = "debuff", unit = "target"}, -- Mind-numbing Poison
        { spell = 8680, type = "debuff", unit = "target"}, -- Wound Poison
      },
      icon = GetSpellIcon(14183)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 53, type = "ability", requiresTarget = true, usable = true}, -- Backstab
        { spell = 703, type = "ability", requiresTarget = true, debuff = true}, -- Garrote
        { spell = 921, type = "ability", requiresTarget = true, usable = true}, -- Pick Pocket
        { spell = 1329, type = "ability", requiresTarget = true, usable = true, talent = 21}, -- Mutilate
        { spell = 1725, type = "ability"}, -- Distract
        { spell = 1752, type = "ability", requiresTarget = true}, -- Sinister Strike
        { spell = 1766, type = "ability", requiresTarget = true}, -- Kick
        { spell = 1776, type = "ability", requiresTarget = true, usable = true, debuff = true}, -- Gouge
        { spell = 1784, type = "ability", buff = true}, -- Stealth
        { spell = 1856, type = "ability", buff = true}, -- Vanish
        { spell = 2094, type = "ability", requiresTarget = true, debuff = true}, -- Blind
        { spell = 2098, type = "ability", requiresTarget = true}, -- Eviscerate
        { spell = 2983, type = "ability", buff = true}, -- Sprint
        { spell = 5171, type = "ability", requiresTarget = true, buff = true}, -- Slice and Dice
        { spell = 5277, type = "ability", buff = true}, -- Evasion
        { spell = 6770, type = "ability", requiresTarget = true, usable = true, debuff = true}, -- Sap
        { spell = 8643, type = "ability", requiresTarget = true, usable = true, debuff = true}, -- Kidney Shot
        { spell = 8647, type = "ability", requiresTarget = true, debuff = true}, -- Expose Armor
        { spell = 13750, type = "ability", buff = true, talent = 61}, -- Adrenaline Rush
        { spell = 13877, type = "ability", buff = true, talent = 54}, -- Blade Fury
        { spell = 14177, type = "ability", buff = true, talent = 13}, -- Cold Blood
        { spell = 14183, type = "ability", requiresTarget = true, debuff = true, talent = 99}, -- Premeditation
        { spell = 14185, type = "ability"}, -- Preparation
        { spell = 14251, type = "ability", requiresTarget = true, usable = true, debuff = true, talent = 48}, -- Riposte
        { spell = 14271, type = "ability", requiresTarget = true, buff = true, talent = 87}, -- Ghostly Strike
        { spell = 16511, type = "ability", requiresTarget = true, debuff = true, talent = 95}, -- Hemorrhage
        { spell = 31224, type = "ability", buff = true}, -- Cloak of Shadows
        { spell = 36554, type = "ability", requiresTarget = true, talent = 102}, -- Shadowstep
        { spell = 51662, type = "ability", buff = true, talent = 27}, -- Hunger For Blood
        { spell = 51690, type = "ability", buff = true, talent = 68}, -- Killing Spree
        { spell = 51713, type = "ability", buff = true, talent = 107}, -- Shadow Dance
        { spell = 51723, type = "ability"}, -- Fan of Knives
        { spell = 57934, type = "ability", buff = true}, -- Tricks of the Trade
        { spell = 1833, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Cheap Shot
        { spell = 1943, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Rupture
        { spell = 1966, type = "ability", buff = true, usable = true}, -- Feint
        { spell = 5938, type = "ability", requiresTarget = true, usable = true}, -- Shiv
        { spell = 8676, type = "ability", requiresTarget = true, usable = true}, -- Ambush
        { spell = 32645, type = "ability", requiresTarget = true, buff = true, usable = true}, -- Envenom
        { spell = 51722, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Dismantle
      },
      icon = GetSpellIcon(57934)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = comboPointsIcon,
    },
  }
}

templates.class.PRIEST = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 586, type = "buff", unit = "player"}, -- Fade
        { spell = 17, type = "buff", unit = "target"}, -- Power Word: Shield
        { spell = 21562, type = "buff", unit = "player"}, -- Power Word: Fortitude
        { spell = 2096, type = "buff", unit = "player"}, -- Mind Vision
        { spell = 1706, type = "buff", unit = "player"}, -- Levitate
        { spell = 139, type = "buff", unit = "target"}, -- Renew
        { spell = 588, type = "buff", unit = "player"}, -- Inner Fire
        { spell = 6346, type = "buff", unit = "target"}, -- Fear Ward
        { spell = 10060, type = "buff", unit = "target"}, -- Power Infusion
        { spell = 15286, type = "buff", unit = "player"}, -- Vampiric Embrace
        { spell = 15473, type = "buff", unit = "player"}, -- Shadowform
        { spell = 33206, type = "buff", unit = "target"}, -- Pain Suppression
        { spell = 41635, type = "buff", unit = "target"}, -- Prayer of Mending
        { spell = 47585, type = "buff", unit = "player"}, -- Dispersion
        { spell = 47753, type = "buff", unit = "target"}, -- Divine Aegis
        { spell = 47788, type = "buff", unit = "target"}, -- Guardian Spirit
        { spell = 59889, type = "buff", unit = "player"}, -- Borrowed Time
        { spell = 63735, type = "buff", unit = "player"}, -- Serendipity
        { spell = 64843, type = "buff", unit = "player"}, -- Divine Hymn
        { spell = 64901, type = "buff", unit = "player"}, -- Hymn of Hope
        { spell = 65081, type = "buff", unit = "target"}, -- Body and Soul
      },
      icon = GetSpellIcon(1706)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 8122, type = "debuff", unit = "target"}, -- Psychic Scream
        { spell = 2096, type = "debuff", unit = "target"}, -- Mind Vision
        { spell = 589, type = "debuff", unit = "target"}, -- Shadow Word: Pain
        { spell = 9484, type = "debuff", unit = "multi" }, -- Shackle Undead
        { spell = 34914, type = "debuff", unit = "target", talent = 101}, -- Vampiric Touch
        { spell = 2944, type = "debuff", unit = "target"}, -- Devouring Plague
        { spell = 14914, type = "debuff", unit = "target"}, -- Holy Fire
        { spell = 15407, type = "debuff", unit = "target"}, -- Mind Flay
        { spell = 15487, type = "debuff", unit = "target"}, -- Silence
        { spell = 48045, type = "debuff", unit = "target"}, -- Mind Sear
        { spell = 64044, type = "debuff", unit = "target"}, -- Psychic Horror
      },
      icon = GetSpellIcon(34914)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 17, type = "ability"}, -- Power Word: Shield
        { spell = 527, type = "ability"}, -- Dispel Magic
        { spell = 552, type = "ability"}, -- Abolish Disease
        { spell = 585, type = "ability", requiresTarget = true}, -- Smite
        { spell = 586, type = "ability", buff = true}, -- Fade
        { spell = 589, type = "ability", requiresTarget = true, debuff = true}, -- Shadow Word: Pain
        { spell = 2060, type = "ability"}, -- Greater Heal
        { spell = 2061, type = "ability"}, -- Flash Heal
        { spell = 6064, type = "ability"}, -- Heal
        { spell = 6346, type = "ability", buff = true}, -- Fear Ward
        { spell = 8092, type = "ability", requiresTarget = true}, -- Mind Blast
        { spell = 8122, type = "ability"}, -- Psychic Scream
        { spell = 8129, type = "ability", requiresTarget = true}, -- Mana Burn
        { spell = 10060, type = "ability", buff = true, talent = 19}, -- Power Infusion
        -- { spell = 10876, type = "ability", requireTarget = true}, -- Mana Burn
        { spell = 15407, type = "ability", requiresTarget = true}, -- Mind Flay
        { spell = 10951, type = "ability", buff = true}, -- Inner Fire
        { spell = 14751, type = "ability", buff = true, talent = 8}, -- Inner Focus
        { spell = 14914, type = "ability", debuff = true, requiresTarget = true}, -- Holy Fire
        { spell = 15487, type = "ability", debuff = true, requiresTarget = true, talent = 92}, -- Silence
        { spell = 33206, type = "ability", buff = true, talent = 22}, -- Pain Suppression
        { spell = 32375, type = "ability"}, -- Mass Dispel
        { spell = 32379, type = "ability", requiresTarget = true}, -- Shadow Word: Death
        { spell = 32546, type = "ability"}, -- Binding Heal
        { spell = 33076, type = "ability"}, -- Prayer of Mending
        { spell = 34433, type = "ability", totem = true}, -- Shadowfiend
        { spell = 34861, type = "ability", talent = 61}, -- Circle of Healing
        { spell = 34914, type = "ability", debuff = true, requiresTarget = true, talent = 101}, -- Vampiric Touch
        { spell = 47540, type = "ability", requiresTarget = true, talent = 24}, -- Penance
        { spell = 47585, type = "ability", buff = true, talent = 105}, -- Dispersion
        { spell = 47788, type = "ability", buff = true, talent = 66}, -- Guardian Spirit
        { spell = 64843, type = "ability"}, -- Divine Hymn
        { spell = 64901, type = "ability"}, -- Hymn of Hope
        { spell = 528, type = "ability", requiresTarget = true, usable = true}, -- Cure Disease
        { spell = 2944, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Devouring Plague
        { spell = 15286, type = "ability", buff = true, usable = true}, -- Vampiric Embrace
        { spell = 19236, type = "ability", usable = true}, -- Desperate Prayer
        { spell = 48045, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Mind Sear
        { spell = 64044, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Psychic Horror
      },
      icon = GetSpellIcon(64901)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = manaIcon,
    },
  }
}

templates.class.SHAMAN = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 546, type = "buff", unit = "player"}, -- Water Walking
        { spell = 16256, type = "buff", unit = "player", talent = 51}, -- Flurry
        { spell = 324, type = "buff", unit = "player"}, -- Lightning Shield
        { spell = 974, type = "buff", unit = "target"}, -- Earth Shield
        { spell = 2645, type = "buff", unit = "player"}, -- Ghost Wolf
        { spell = 2825, type = "buff", unit = "player"}, -- Bloodlust
        { spell = 8178, type = "buff", unit = "player"}, -- Grounding Totem Effect
        { spell = 16166, type = "buff", unit = "player"}, -- Elemental Mastery
        { spell = 16188, type = "buff", unit = "player"}, -- Nature's Swiftness
        { spell = 16246, type = "buff", unit = "player"}, -- Clearcasting
        { spell = 30809, type = "buff", unit = "player"}, -- Unleashed Rage
        { spell = 51470, type = "buff", unit = "player"}, -- Elemental Oath
        { spell = 51945, type = "buff", unit = "target"}, -- Earthliving
        { spell = 52127, type = "buff", unit = "player"}, -- Water Shield
        { spell = 53390, type = "buff", unit = "player"}, -- Tidal Waves
        { spell = 53817, type = "buff", unit = "player"}, -- Maelstrom Weapon
        { spell = 61295, type = "buff", unit = "target"}, -- Riptide
      },
      icon = GetSpellIcon(16256)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 3600, type = "debuff", unit = "target"}, -- Earthbind
        { spell = 8034, type = "debuff", unit = "target"}, -- Frostbrand Attack
        { spell = 8050, type = "debuff", unit = "target"}, -- Flame Shock
        { spell = 8056, type = "debuff", unit = "target"}, -- Frost Shock
        { spell = 17364, type = "debuff", unit = "target"}, -- Stormstrike
        { spell = 51490, type = "debuff", unit = "target"}, -- Thunderstorm
        { spell = 63685, type = "debuff", unit = "target"}, -- Freeze
        { spell = 64695, type = "debuff", unit = "target"}, -- Earthgrab
      },
      icon = GetSpellIcon(3600)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 131, type = "ability", buff = true, usable = true}, -- Water Breathing
        { spell = 324, type = "ability", buff = true}, -- Lightning Shield
        { spell = 331, type = "ability", overlayGlow = true}, -- Healing Wave
        { spell = 403, type = "ability", overlayGlow = true, requiresTarget = true}, -- Lightning Bolt
        { spell = 421, type = "ability", overlayGlow = true, requiresTarget = true}, -- Chain Lightning
        { spell = 546, type = "ability", buff = true, usable = true}, -- Water Walking
        { spell = 556, type = "ability"}, -- Astral Recall
        { spell = 974, type = "ability", buff = true, talent = 100}, -- Earth Shield
        { spell = 1064, type = "ability", overlayGlow = true}, -- Chain Heal
        { spell = 1535, type = "ability", totem = true}, -- Fire Nova Totem
        { spell = 2008, type = "ability"}, -- Ancestral Spirit
        { spell = 2062, type = "ability", totem = true}, -- Earth Elemental Totem
        { spell = 2484, type = "ability", totem = true}, -- Earthbind Totem
        { spell = 2645, type = "ability", buff = true}, -- Ghost Wolf
        { spell = 2825, type = "ability", buff = true}, -- Bloodlust
        { spell = 2894, type = "ability", totem = true}, -- Fire Elemental Totem
        { spell = 3599, type = "ability", totem = true}, -- Searing Totem
        { spell = 3738, type = "ability", totem = true}, -- Wrath of Air Totem
        { spell = 5394, type = "ability", totem = true}, -- Healing Stream Totem
        { spell = 5675, type = "ability", totem = true}, -- Mana Spring Totem
        { spell = 5730, type = "ability", totem = true}, -- Stoneclaw Totem
        { spell = 6495, type = "ability", totem = true}, -- Sentry Totem
        { spell = 8042, type = "ability", requiresTarget = true}, -- Earth Shock
        { spell = 8056, type = "ability", requiresTarget = true, debuff = true}, -- Frost Shock
        { spell = 8017, type = "ability", weaponBuff = true}, -- Rockbiter Weapon -- !! weaponBuff is not supported yet
        { spell = 8024, type = "ability", weaponBuff = true}, -- Flametongue Weapon
        { spell = 8033, type = "ability", weaponBuff = true}, -- Frostbrand Weapon
        { spell = 8050, type = "ability", requiresTarget = true, debuff = true}, -- Flame Shock
        { spell = 8071, type = "ability", totem = true}, -- Stoneskin Totem
        { spell = 8075, type = "ability", totem = true}, -- Strength of Earth Totem
        { spell = 8143, type = "ability", totem = true}, -- Tremor Totem
        -- { spell = 8166, type = "ability", totem = true}, -- Poison Cleansing Totem
        { spell = 8170, type = "ability", totem = true}, -- Disease Cleansing Totem
        { spell = 8177, type = "ability", totem = true}, -- Grounding Totem
        { spell = 8181, type = "ability", totem = true}, -- Frost Resistance Totem
        { spell = 8184, type = "ability", totem = true}, -- Fire Resistance Totem
        { spell = 8190, type = "ability", totem = true}, -- Magma Totem
        { spell = 8227, type = "ability", totem = true}, -- Flametongue Totem
        { spell = 8512, type = "ability", totem = true}, -- Windfury Totem
        -- { spell = 8835, type = "ability", totem = true}, -- Grace of Air Totem
        { spell = 10595, type = "ability", totem = true}, -- Nature Resistance Totem
        -- { spell = 15107, type = "ability", totem = true}, -- Windwall Totem
        { spell = 16246, type = "ability", buff = true, talent = 6}, -- Clearcasting
        { spell = 16166, type = "ability", buff = true, talent = 17}, -- Elemental Mastery
        { spell = 16188, type = "ability", buff = true, talent = 93}, -- Nature Swiftness
        { spell = 16190, type = "ability", totem = true, talent = 96}, -- Mana Tide Totem
        { spell = 17364, type = "ability", debuff = true, talent = 59}, -- Stormstrike
        { spell = 20608, type = "ability"}, -- Reincarnation
        { spell = 24398, type = "ability", buff = true}, -- Water Shield
        -- { spell = 25908, type = "ability", totem = true}, -- Tranquil Air Totem
        { spell = 30706, type = "ability", totem = true, talent = 20}, -- Totem of Wrath
        { spell = 30823, type = "buff", talent = 61}, -- Shamanistic Rage
        { spell = 32182, type = "ability", buff = true}, -- Heroism
        { spell = 51514, type = "ability", overlayGlow = true, requiresTarget = true}, -- Hex
        { spell = 51505, type = "ability", requiresTarget = true}, -- Lava Burst
        { spell = 51490, type = "ability", talent = 23}, -- Thunderstorm
        { spell = 51533, type = "ability", buff = true, talent = 65}, -- Feral Spirit
        { spell = 61295, type = "ability", talent = 105}, -- Riptide
        { spell = 370, type = "ability", requiresTarget = true, usable = true}, -- Purge
        { spell = 8004, type = "ability", requiresTarget = true, overlayGlow = true, usable = true}, -- Lesser Healing Wave
        { spell = 51886, type = "ability", requiresTarget = true, usable = true}, -- Cleanse Spirit
        { spell = 57994, type = "ability", requiresTarget = true, usable = true}, -- Wind Shear
        { spell = 60103, type = "ability", requiresTarget = true, usable = true}, -- Lava Lash
      },
      icon = GetSpellIcon(61295)

    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = manaIcon
    },
  }
}

templates.class.MAGE = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 130, type = "buff", unit = "player"}, -- Slow Fall
        { spell = 543, type = "buff", unit = "player"}, -- Fire Ward
        { spell = 604, type = "buff", unit = "player"}, -- Dampen Magic
        { spell = 1008, type = "buff", unit = "player"}, -- Amplify Magic
        { spell = 1459, type = "buff", unit = "player"}, -- Arcane Intellect
        { spell = 1463, type = "buff", unit = "player"}, -- Mana Shield
        { spell = 6143, type = "buff", unit = "player"}, -- Frost Ward
        { spell = 12042, type = "buff", unit = "player"}, -- Arcane Power
        { spell = 12536, type = "buff", unit = "player"}, -- Clearcasting
        { spell = 45438, type = "buff", unit = "player"}, -- Ice Block
        { spell = 66, type = "buff", unit = "player"}, -- Invisibility
        { spell = 6117, type = "buff", unit = "player"}, -- Mage Armor
        { spell = 7302, type = "buff", unit = "player"}, -- Frost Armor
        { spell = 11426, type = "buff", unit = "player"}, -- Ice Barrier
        { spell = 12043, type = "buff", unit = "player"}, -- Presence of Mind
        { spell = 12051, type = "buff", unit = "player"}, -- Evocation
        { spell = 12472, type = "buff", unit = "player"}, -- Icy Veins
        { spell = 30482, type = "buff", unit = "player"}, -- Molten Armor
        { spell = 48108, type = "buff", unit = "player"}, -- Hot Streak
        { spell = 57761, type = "buff", unit = "player"}, -- Brain Freeze
        { spell = 64343, type = "buff", unit = "player"}, -- Impact
        { spell = 74396, type = "buff", unit = "player"}, -- Fingers of Frost
      },
      icon = GetSpellIcon(45438)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 122, type = "debuff", unit = "target"}, -- Frost Nova
        { spell = 118, type = "debuff", unit = "multi" }, -- Polymorph
        { spell = 11071, type = "debuff", unit = "target"}, -- Frostbite
        { spell = 11103, type = "debuff", unit = "target"}, -- Impact
        { spell = 11180, type = "debuff", unit = "target"}, -- Winter's Chill
        { spell = 120, type = "debuff", unit = "target"}, -- Cone of Cold
        { spell = 2120, type = "debuff", unit = "target"}, -- Flamestrike
        { spell = 11113, type = "debuff", unit = "target"}, -- Blast Wave
        { spell = 11366, type = "debuff", unit = "target"}, -- Pyroblast
        { spell = 12486, type = "debuff", unit = "target"}, -- Chilled
        { spell = 12654, type = "debuff", unit = "target"}, -- Ignite
        { spell = 31589, type = "debuff", unit = "target"}, -- Slow
        { spell = 31661, type = "debuff", unit = "target"}, -- Dragon's Breath
        { spell = 33395, type = "debuff", unit = "target"}, -- Freeze
        { spell = 44457, type = "debuff", unit = "target"}, -- Living Bomb
        { spell = 44572, type = "debuff", unit = "target"}, -- Deep Freeze
        { spell = 44614, type = "debuff", unit = "target"}, -- Frostfire Bolt
        { spell = 55021, type = "debuff", unit = "target"}, -- Silenced - Improved Counterspell
      },
      icon = GetSpellIcon(11180)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 66, type = "ability", buff = true, buffId = 32612}, -- Invisibility
        { spell = 116, type = "ability", requiresTarget = true}, -- Frostbolt
        { spell = 118, type = "ability", debuff = true, requiresTarget = true}, -- Polymorph
        { spell = 120, type = "ability"}, -- Cone of Cold
        { spell = 122, type = "ability"}, -- Frost Nova
        { spell = 130, type = "ability", buff = true}, -- Slow Fall
        { spell = 168, type = "ability", buff = true}, -- Frost Armor
        { spell = 475, type = "ability"}, -- Remove Curse
        { spell = 543, type = "ability", buff = true}, -- Fire Ward
        { spell = 1449, type = "ability"}, -- Arcane Explosion
        { spell = 1463, type = "ability", buff = true}, -- Mana Shield
        { spell = 1953, type = "ability"}, -- Blink
        { spell = 2120, type = "ability"}, -- Flamestrike
        { spell = 2136, type = "ability", overlayGlow = true, requiresTarget = true}, -- Fire Blast
        { spell = 2139, type = "ability", requiresTarget = true}, -- Counterspell
        { spell = 2855, type = "ability", debuff = true, requiresTarget = true}, -- Detect Magic
        { spell = 2948, type = "ability", requiresTarget = true}, -- Scorch
        { spell = 5143, type = "ability", requiresTarget = true}, -- Arcane Missiles
        { spell = 6117, type = "ability", buff = true}, -- Mage Armor
        { spell = 6143, type = "ability", buff = true}, -- Frost Ward
        { spell = 10187, type = "ability"}, -- Blizzard
        { spell = 11113, type = "ability", debuff = true, talent = 55}, -- Blast Wave
        { spell = 11129, type = "ability", buff = true, talent = 59}, -- Combustion
        { spell = 11426, type = "ability", buff = true, talent = 99}, -- ice Barrier
        { spell = 11958, type = "ability", talent = 95}, -- Cold Snap
        { spell = 12042, type = "ability", buff = true, talent = 16}, -- Arcane Power
        { spell = 12043, type = "ability", buff = true, talent = 13}, -- Presence of Mind
        { spell = 12051, type = "ability"}, -- Evocation
        -- { spell = 14272, type = "ability", buff = true, talent = 89}, -- Icy Veins
        { spell = 18809, type = "ability", requiresTarget = true}, -- Pyroblast
        { spell = 30449, type = "ability", requiresTarget = true}, -- Spellsteal
        { spell = 30451, type = "ability", requiresTarget = true}, -- Arcane Blast
        { spell = 30482, type = "ability", buff = true}, -- Molten Armor
        { spell = 31661, type = "ability", buff = true}, -- Dragon's Breath
        { spell = 31687, type = "ability", totem = true, talent = 102}, -- Summon Water Elemental
        { spell = 31589, type = "ability", requiresTarget = true, debuff = true, talent = 23}, -- Slow
        { spell = 45438, type = "ability", buff = true}, -- Ice Block
        { spell = 44614, type = "ability", requiresTarget = true, debuff = true}, -- Frostfire Bolt
        { spell = 44457, type = "ability", debuff = true, requiresTarget = true, talent = 67}, -- Living Bomb
        { spell = 44425, type = "ability", requiresTarget = true, talent = 27}, -- Arcane Barrage
        { spell = 44572, type = "ability", requiresTarget = true, debuff = true, usable = true, talent = 107}, -- Deep Freeze
        { spell = 133, type = "ability", requiresTarget = true, overlayGlow = true, usable = true}, -- Fireball
        { spell = 12472, type = "ability", buff = true, usable = true}, -- Icy Veins
        { spell = 30455, type = "ability", requiresTarget = true, overlayGlow = true, usable = true}, -- Ice Lance
        { spell = 33395, type = "ability", debuff = true, usable = true}, -- Freeze
        { spell = 43987, type = "ability", usable = true}, -- Conjure Refreshment Table
        { spell = 55342, type = "ability", usable = true}, -- Mirror Image
      },
      icon = GetSpellIcon(44572)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = manaIcon,
    },
  }
}

templates.class.WARLOCK = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 126, type = "buff", unit = "player"}, -- Eye of Kilrogg
        { spell = 687, type = "buff", unit = "player"}, -- Demon Skin
        { spell = 755, type = "buff", unit = "pet"}, -- Health Funnel
        { spell = 5697, type = "buff", unit = "player"}, -- Unending Breath
        { spell = 6229, type = "buff", unit = "player"}, -- Shadow Ward
        { spell = 7870, type = "buff", unit = "pet"}, -- Lesser Invisibility
        { spell = 18094, type = "buff", unit = "player"}, -- Nightfall
        { spell = 19028, type = "buff", unit = "player", talent = 59}, -- Soul Link
        { spell = 20707, type = "buff", unit = "group"}, -- Soulstone
        { spell = 1949, type = "buff", unit = "player"}, -- Hellfire
        { spell = 17941, type = "buff", unit = "player"}, -- Shadow Trance
        { spell = 48018, type = "buff", unit = "player"}, -- Demonic Circle: Summon
      },
      icon = GetSpellIcon(20707)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 172, type = "debuff", unit = "target"}, -- Corruption
        { spell = 348, type = "debuff", unit = "target"}, -- Immolate
        { spell = 603, type = "debuff", unit = "target"}, -- Curse of Doom
        { spell = 702, type = "debuff", unit = "target"}, -- Curse of Weakness
        -- { spell = 704, type = "debuff", unit = "target"}, -- Curse of Recklessness
        { spell = 710, type = "debuff", unit = "multi"}, -- Banish
        { spell = 980, type = "debuff", unit = "target"}, -- Curse of Agony
        { spell = 1098, type = "debuff", unit = "multi"}, -- Enslave Demon
        { spell = 1490, type = "debuff", unit = "target"}, -- Curse of the Elements
        { spell = 1714, type = "debuff", unit = "target"}, -- Curse of Tongues
        { spell = 6358, type = "debuff", unit = "target"}, -- Seduction
        { spell = 6789, type = "debuff", unit = "target" }, -- Death Coil
        { spell = 6360, type = "debuff", unit = "target"}, -- Whiplash
        -- { spell = 17862, type = "debuff", unit = "target"}, -- Curse of Shadow
        { spell = 18223, type = "debuff", unit = "target", talent = 15}, -- Curse of Exhaustion
        -- { spell = 18265, type = "debuff", unit = "target", talent = 14}, -- Siphon Life
        { spell = 30108, type = "debuff", unit = "target", talent = 21}, -- Unstable Affliction
        { spell = 48181, type = "debuff", unit = "target", talent = 26}, -- Haunt
        { spell = 689, type = "debuff", unit = "target"}, -- Drain Life
        { spell = 1120, type = "debuff", unit = "target"}, -- Drain Soul
        { spell = 5484, type = "debuff", unit = "target"}, -- Howl of Terror
        { spell = 17962, type = "debuff", unit = "target"}, -- Conflagrate
        { spell = 22703, type = "debuff", unit = "target"}, -- Infernal Awakening
        { spell = 27243, type = "debuff", unit = "target"}, -- Seed of Corruption
        { spell = 30283, type = "debuff", unit = "target"}, -- Shadowfury
        { spell = 47960, type = "debuff", unit = "target"}, -- Shadowflame
      },
      icon = GetSpellIcon(48181)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 172, type = "ability", requiresTarget = true, debuff = true}, -- Corruption
        { spell = 348, type = "ability", requiresTarget = true, debuff = true}, -- Immolate
        { spell = 686, type = "ability", requiresTarget = true}, -- Shadow Bolt
        { spell = 698, type = "ability"}, -- Ritual of Summoning
        { spell = 710, type = "ability", requiresTarget = true, debuff = true}, -- Banish
        { spell = 980, type = "ability", requiresTarget = true, debuff = true}, -- Agony
        { spell = 1120, type = "ability", requiresTarget = true}, -- Drain Soul
        { spell = 3110, type = "ability", requiresTarget = true}, -- Firebolt
        { spell = 3716, type = "ability", requiresTarget = true}, -- Consuming Shadows
        { spell = 5138, type = "ability", requiresTarget = true}, -- Drain Mana
        { spell = 5484, type = "ability"}, -- Howl of Terror
        { spell = 5676, type = "ability", requiresTarget = true}, -- Searing Pain
        { spell = 5740, type = "ability"}, -- Rain of Fire
        { spell = 5782, type = "ability", requiresTarget = true, debuff = true}, -- Fear
        { spell = 6353, type = "ability", requiresTarget = true}, -- Soul Fire
        { spell = 6358, type = "ability", requiresTarget = true}, -- Seduction
        { spell = 6360, type = "ability", requiresTarget = true}, -- Whiplash
        { spell = 6789, type = "ability", requiresTarget = true}, -- Death Coil
        { spell = 7814, type = "ability", requiresTarget = true}, -- Lash of Pain
        { spell = 7870, type = "ability"}, -- Lesser Invisibility
        { spell = 17962, type = "ability", requiresTarget = true, usable = true, talent = 98}, -- Conflagrate
        { spell = 18288, type = "ability", buff = true, talent = 9}, -- Amplify Curse
        { spell = 18708, type = "ability", talent = 28}, -- Fel Domination
        { spell = 17877, type = "ability", requiresTarget = true, debuff = true, load = { use_spellknown = true, spellknown = 17877 }}, -- Shadowburn
        { spell = 30108, type = "ability", debuff = true, requiresTarget = true, usable = true, talent = 21}, -- Unstable Affliction
        { spell = 30283, type = "ability", debuff = true, talent = 101}, -- Shadowfury
        { spell = 48181, type = "ability", requiresTarget = true, debuff = true, talent = 26}, -- Haunt
        { spell = 59672, type = "ability", buff = true, talent = 66}, -- Metamorphosis
        { spell = 50796, type = "ability", requiresTarget = true, talent = 105}, -- Chaos Bolt
        { spell = 47897, type = "ability"}, -- Shadowflame
        { spell = 48020, type = "ability"}, -- Demonic Circle: Teleport
        { spell = 689, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Drain Life
        { spell = 1122, type = "ability", usable = true}, -- Summon Infernal
        { spell = 18540, type = "ability", usable = true}, -- Summon Doomguard
        { spell = 27243, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Seed of Corruption
        { spell = 29858, type = "ability", usable = true}, -- Soulshatter
        { spell = 29893, type = "ability", usable = true}, -- Create Soulwell
      },
      icon = GetSpellIcon(48020)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = "Interface\\Icons\\inv_misc_gem_amethyst_02",
    },
  }
}

templates.class.DRUID = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 774, type = "buff", unit = "player", talent = 9 }, -- Rejuvenation
        { spell = 5487, type = "buff", unit = "player"}, -- Bear Form
        { spell = 8936, type = "buff", unit = "player"}, -- Regrowth
        { spell = 783, type = "buff", unit = "player"}, -- Travel Form
        { spell = 768, type = "buff", unit = "player"}, -- Cat Form
        { spell = 22812, type = "buff", unit = "player"}, -- Barkskin
        { spell = 1850, type = "buff", unit = "player"}, -- Dash
        { spell = 5215, type = "buff", unit = "player"}, -- Prowl
        { spell = 29166, type = "buff", unit = "group"}, -- Innervate
        { spell = 33763, type = "buff", unit = "player"}, -- Lifebloom
        { spell = 1126, type = "buff", unit = "player"}, -- Mark of the Wild
        { spell = 5217, type = "buff", unit = "player"}, -- Tiger's Fury
        { spell = 5229, type = "buff", unit = "player"}, -- Enrage
        { spell = 16689, type = "buff", unit = "player"}, -- Nature's Grasp
        { spell = 16886, type = "buff", unit = "player"}, -- Nature's Grace
        { spell = 24858, type = "buff", unit = "player"}, -- Moonkin Form
        { spell = 24907, type = "buff", unit = "player"}, -- Moonkin Aura
        { spell = 24932, type = "buff", unit = "player"}, -- Leader of the Pack
        { spell = 33891, type = "buff", unit = "player"}, -- Tree of Life
        { spell = 40120, type = "buff", unit = "player"}, -- Swift Flight Form
        { spell = 44203, type = "buff", unit = "player"}, -- Tranquility
        { spell = 48438, type = "buff", unit = "target"}, -- Wild Growth
        { spell = 48504, type = "buff", unit = "target"}, -- Living Seed
        { spell = 48505, type = "buff", unit = "player"}, -- Starfall
        { spell = 48517, type = "buff", unit = "player"}, -- Eclipse (Solar)
        { spell = 48518, type = "buff", unit = "player"}, -- Eclipse (Lunar)
        { spell = 50334, type = "buff", unit = "player"}, -- Berserk
        { spell = 52610, type = "buff", unit = "player"}, -- Savage Roar
        { spell = 61336, type = "buff", unit = "player"}, -- Survival Instincts
        { spell = 62606, type = "buff", unit = "player"}, -- Savage Defense
        { spell = 69369, type = "buff", unit = "player"}, -- Predatory Swiftness
      },
      icon = GetSpellIcon(33763)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 339, type = "debuff", unit = "multi"}, -- Entangling Roots
        { spell = 770, type = "debuff", unit = "target"}, -- Faerie Fire
        { spell = 5211, type = "debuff", unit = "target", talent = 10 }, -- Mighty Bash
        { spell = 1079, type = "debuff", unit = "target", talent = 7 }, -- Rip
        { spell = 6795, type = "debuff", unit = "target"}, -- Growl
        { spell = 2637, type = "debuff", unit = "multi"}, -- Hibernate
        { spell = 5570, type = "debuff", unit = "target", talent = 8}, -- Insect Swarm
        { spell = 8921, type = "debuff", unit = "target"}, -- Moonfire
        { spell = 99, type = "debuff", unit = "target"}, -- Demoralizing Roar
        { spell = 1822, type = "debuff", unit = "target"}, -- Rake
        { spell = 9005, type = "debuff", unit = "target"}, -- Pounce
        { spell = 9007, type = "debuff", unit = "target"}, -- Pounce Bleed
        { spell = 16914, type = "debuff", unit = "target"}, -- Hurricane
        { spell = 22570, type = "debuff", unit = "target"}, -- Maim
        { spell = 33745, type = "debuff", unit = "target"}, -- Lacerate
        { spell = 45334, type = "debuff", unit = "target"}, -- Immobilized
        { spell = 58180, type = "debuff", unit = "target"}, -- Infected Wounds
        { spell = 61391, type = "debuff", unit = "target"}, -- Typhoon
      },
      icon = GetSpellIcon(8921)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 99, type = "ability", debuff = true}, -- Demoralizing Roar
        { spell = 339, type = "ability", requiresTarget = true, debuff = true}, -- Entangling Roots
        { spell = 740, type = "ability", duration = 10}, -- Tranquility
        { spell = 768, type = "ability"}, -- Cat Form
        { spell = 770, type = "ability", requiresTarget = true, debuff = true}, -- Faerie Fire
        { spell = 783, type = "ability"}, -- Travel Form
        { spell = 1066, type = "ability"}, -- Aquatic Form
        { spell = 1079, type = "ability", requiresTarget = true, form = 3}, -- Rip
        { spell = 1082, type = "ability", requiresTarget = true, form = 3}, -- Claw
        { spell = 1822, type = "ability", requiresTarget = true, debuff = true, form = 3}, -- Rake
        { spell = 1850, type = "ability", buff = true}, -- Dash
        { spell = 2637, type = "ability", requiresTarget = true, debuff = true}, -- Hibernate
        { spell = 2782, type = "ability"}, -- Remove Curse
        { spell = 2893, type = "ability"}, -- Abolish Poison
        { spell = 2908, type = "ability", requiresTarget = true}, -- Soothe
        { spell = 2912, type = "ability", overlayGlow = true, requiresTarget = true}, -- Starfire
        { spell = 5176, type = "ability", overlayGlow = true, requiresTarget = true}, -- Wrath
        { spell = 5209, type = "ability", form = 1}, -- Challenging Roar
        { spell = 5211, type = "ability", requiresTarget = true, talent = 6, form = 1}, -- Mighty Bash
        { spell = 5215, type = "ability", buff = true}, -- Prowl
        { spell = 5221, type = "ability", requiresTarget = true, form = 3}, -- Shred
        { spell = 5229, type = "ability", buff = true, form = 1}, -- Enrage
        { spell = 5487, type = "ability"}, -- Bear Form
        { spell = 5570, type = "ability", requiresTarget = true, debuff = true, talent = 8}, -- Insect Swarm
        { spell = 6785, type = "ability", overlayGlow = true, requiresTarget = true, form = 3}, -- Ravage
        { spell = 6795, type = "ability", debuff = true, requiresTarget = true, form = 1}, -- Growl
        { spell = 6807, type = "ability", queued = true, form = 1}, -- Maul
        { spell = 8921, type = "ability", requiresTarget = true, debuff = true}, -- Moonfire
        { spell = 8946, type = "ability"}, -- Cure Poison
        { spell = 9634, type = "ability"}, -- Dire Bear Form
        { spell = 9846, type = "ability", buff = true, form = 3}, -- Tiger's Fury
        { spell = 16689, type = "ability", buff = true, talent = 2}, -- Nature's Grasp
        { spell = 16914, type = "ability"}, -- Hurricane
        { spell = 16979, type = "ability", form = 1, talent = 47}, -- Feral Charge
        { spell = 17116, type = "ability", buff = true, talent = 91}, -- Nature's Swiftness
        { spell = 18562, type = "ability", talent = 97}, -- Swiftmend
        { spell = 20484, type = "ability"}, -- Rebirth
        { spell = 22568, type = "ability", form = 3}, -- Ferocious Bite
        { spell = 22570, type = "ability", debuff = true, form = 3}, -- Maim
        { spell = 22812, type = "ability", buff = true}, -- Barkskin
        { spell = 22842, type = "ability", buff = true, form = 1}, -- Frenzied Regeneration
        { spell = 24858, type = "ability", talent = 18}, -- Moonkin Form
        { spell = 26997, type = "ability", form = 1}, -- Swipe
        { spell = 27006, type = "ability", requiresTarget = true, debuff = true, form = 3}, -- Pounce
        { spell = 33831, type = "ability", talent = 21}, -- Force of Nature
        { spell = 42389, type = "ability", talent = 61, form = {1, 3}}, -- Mangle
        { spell = 48438, type = "ability", talent = 103}, -- Wild Growth
        { spell = 50464, type = "ability"}, -- Nourish
        { spell = 48505, type = "ability", talent = 24}, -- Starfall
        { spell = 50334, type = "ability", buff = true, talent = 67}, -- Berserk
        { spell = 29166, type = "ability", requiresTarget = true, buff = true, unit = "target", usable = true}, -- Innervate
        { spell = 33745, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Lacerate
        { spell = 33786, type = "ability", requiresTarget = true, debuff = true, usable = true}, -- Cyclone
        { spell = 33891, type = "ability", buff = true, usable = true}, -- Tree of Life
        { spell = 61336, type = "ability", buff = true, usable = true}, -- Survival Instincts
      },
      icon = GetSpellIcon(50334)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources and Shapeshift Form"],
      args = {
      },
      icon = manaIcon,
    },
  },
}

templates.class.DEATHKNIGHT = {
  [1] = {
    [1] = {
      title = L["Buffs"],
      args = {
        { spell = 3714, type = "buff", unit = "player"}, -- Path of Frost
        { spell = 48707, type = "buff", unit = "player"}, -- Anti-Magic Shell
        { spell = 48792, type = "buff", unit = "player"}, -- Icebound Fortitude
        { spell = 49039, type = "buff", unit = "player"}, -- Lichborne
        { spell = 49182, type = "buff", unit = "player", talent = 3}, -- Blade Barrier
        { spell = 49188, type = "buff", unit = "player", talent = 47}, -- Rime
        { spell = 49200, type = "buff", unit = "player", talent = 54}, -- Acclimation
        { spell = 50421, type = "buff", unit = "player", talent = 5}, -- Scent of Blood
        { spell = 50447, type = "buff", unit = "player", talent = 17}, -- Bloody Vengeance
        { spell = 50880, type = "buff", unit = "player", talent = 37}, -- Icy Talons
        { spell = 51124, type = "buff", unit = "player"}, -- Killing Machine
        { spell = 53365, type = "buff", unit = "player"}, -- Unholy Strength
        { spell = 55233, type = "buff", unit = "player"}, -- Vampiric Blood
        { spell = 57330, type = "buff", unit = "player"}, -- Horn of Winter
        { spell = 59052, type = "buff", unit = "player"}, -- Freezing Fog
        { spell = 66799, type = "buff", unit = "player", talent = 79}, -- Desolation
        { spell = 42650, type = "buff", unit = "player"}, -- Army of the Dead
        { spell = 48263, type = "buff", unit = "player"}, -- Frost Presence
        { spell = 48265, type = "buff", unit = "player"}, -- Unholy Presence
        { spell = 48266, type = "buff", unit = "player"}, -- Blood Presence
        { spell = 49016, type = "buff", unit = "target"}, -- Hysteria
        { spell = 49222, type = "buff", unit = "player"}, -- Bone Shield
        { spell = 51271, type = "buff", unit = "player"}, -- Unbreakable Armor
        { spell = 55610, type = "buff", unit = "player"}, -- Improved Icy Talons
      },
      icon = GetSpellIcon(66799)
    },
    [2] = {
      title = L["Debuffs"],
      args = {
        { spell = 45524, type = "debuff", unit = "target"}, -- Chains of Ice
        { spell = 48743, type = "debuff", unit = "player"}, -- Death Pact
        { spell = 49194, type = "debuff", unit = "target", talent = 88}, -- Unholy Blight
        { spell = 50040, type = "debuff", unit = "target", buffId = 50436, talent = 68}, -- Chilblains
        { spell = 51099, type = "debuff", unit = "target", buffId = 51726, talent = 102}, -- Ebon Plaguebringer
        { spell = 51399, type = "debuff", unit = "target"}, -- Death Grip
        { spell = 55095, type = "debuff", unit = "target"}, -- Frost Fever
        { spell = 55666 , type = "debuff", unit = "target", talent = 110}, -- Desecration
        { spell = 56222, type = "debuff", unit = "target"}, -- Dark Command
        { spell = 59879, type = "debuff", unit = "target"}, -- Blood Plague
        { spell = 43265, type = "debuff", unit = "target"}, -- Death and Decay
      },
      icon = GetSpellIcon(59879)
    },
    [3] = {
      title = L["Abilities"],
      args = {
        { spell = 3714, type = "ability", buff = true}, -- Path of Frost
        { spell = 42650, type = "ability"}, -- Army of the Dead
        { spell = 43265, type = "ability", debuff = true}, -- Death and Decay
        { spell = 45462, type = "ability", requiresTarget = true, debuff = true, buffId = 59879}, -- Plague Strike
        { spell = 45524, type = "ability", debuff = true, requiresTarget = true}, -- Chains of Ice
        { spell = 45529, type = "ability", buff = true}, -- Blood Tap
        { spell = 45902, type = "ability", requiresTarget = true}, -- Blood Strike
        { spell = 46585, type = "ability"}, -- Raise Dead
        { spell = 47476, type = "ability", debuff = true,requiresTarget = true}, -- Strangulate
        { spell = 47528, type = "ability", requiresTarget = true}, -- Mind Freeze
        { spell = 47541, type = "ability", requiresTarget = true}, -- Death Coil
        { spell = 48707, type = "ability", buff = true}, -- Anti-Magic Shell
        { spell = 48743, type = "ability"}, -- Death Pact
        { spell = 48792, type = "ability", buff = true}, -- Icebound Fortitude
        { spell = 48982, type = "ability", talent = 7}, -- Rune Tap
        { spell = 49005, type = "ability", debuff = true, requiresTarget = true, talent = 15}, -- Mark of Blood
        { spell = 49016, type = "ability", buff = true, requiresTarget = true, talent = 20}, -- Unholy Frenzy
        { spell = 49028, type = "ability", buff = true, requiresTarget = true, talent = 29}, -- Dancing Rune Weapon
        { spell = 49039, type = "ability", buff = true, talent = 37}, -- Lichborne
        { spell = 49143, type = "ability", overlayGlow = true, requiresTarget = true, talent = 55}, -- Frost Strike
        { spell = 49158, type = "ability", talent = 87}, -- Corpse Explosion
        { spell = 49184, type = "ability", overlayGlow = true, requiresTarget = true, talent = 48}, -- Howling Blast
        { spell = 49203, type = "ability", debuff = true, talent = 54}, -- Hungering Cold
        { spell = 57330, type = "ability", buff = true}, -- Horn of Winter
        { spell = 61999, type = "ability"}, -- Raise Ally
        { spell = 63560, type = "ability", unit = "pet", buff = true, talent = 105}, -- Ghoul Frenzy
        { spell = 49020, type = "ability", requiresTarget = true}, -- Obliterate
        { spell = 322772, type = "ability",requiresTarget = true, talent = 16}, -- sirus new bdk spell
        { spell = 45477, type = "ability", requiresTarget = true, overlayGlow = true, usable = true}, -- Icy Touch
        { spell = 47568, type = "ability", usable = true}, -- Empower Rune Weapon
        { spell = 48721, type = "ability", usable = true}, -- Blood Boil
        { spell = 49206, type = "ability", requiresTarget = true, usable = true}, -- Summon Gargoyle
        { spell = 49222, type = "ability", buff = true, usable = true}, -- Bone Shield
        { spell = 49576, type = "ability", requiresTarget = true, usable = true}, -- Death Grip
        { spell = 49998, type = "ability", requiresTarget = true, usable = true}, -- Death Strike
        { spell = 50842, type = "ability", requiresTarget = true, usable = true}, -- Pestilence
        { spell = 50977, type = "ability", usable = true}, -- Death Gate
        { spell = 51052, type = "ability", usable = true}, -- Anti-Magic Zone
        { spell = 51271, type = "ability", buff = true, usable = true}, -- Unbreakable Armor
        { spell = 55050, type = "ability", requiresTarget = true, usable = true}, -- Heart Strike
        { spell = 55090, type = "ability", requiresTarget = true, usable = true}, -- Scourge Strike
        { spell = 56815, type = "ability", requiresTarget = true, overlayGlow = true, usable = true}, -- Rune Strike
      },
      icon = GetSpellIcon(49020)
    },
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {
      title = L["Resources"],
      args = {
      },
      icon = "Interface\\PlayerFrame\\UI-PlayerFrame-Deathknight-SingleRune",
    },
  }
}

-- General Section
tinsert(templates.general.args, {
	title = L["Health"],
	icon = "Interface\\Icons\\inv_potion_54",
	type = "health"
});
tinsert(templates.general.args, {
  title = L["Cast"],
  icon = GetSpellIcon((131)),
  type = "cast"
});
tinsert(templates.general.args, {
	title = L["Always Active"],
	icon = "Interface\\Addons\\WeakAuras\\PowerAurasMedia\\Auras\\Aura78",
	triggers = {
		[1] = {
			trigger = {
				type = WeakAuras.GetTriggerCategoryFor("Conditions"),
				event = "Conditions",
				use_alwaystrue = true
			}
		}
	}
});

tinsert(templates.general.args, {
	title = L["Pet alive"],
	icon = "Interface\\Icons\\ability_hunter_pet_raptor",
	triggers = {
		[1] = {
			trigger = {
				type = WeakAuras.GetTriggerCategoryFor("Conditions"),
				event = "Conditions",
				use_HasPet = true
			}
		}
	}
});

tinsert(templates.general.args, {
	title = L["Pet Behavior"],
	icon = "Interface\\Icons\\ability_defend.blp",
	triggers = {
		[1] = {
			trigger = {
				type = WeakAuras.GetTriggerCategoryFor("Pet Behavior"),
				event = "Pet Behavior",
				use_behavior = true,
				behavior = "assist"
			}
		}
	}
});

tinsert(templates.general.args, {
	spell = 2825,
	type = "buff",
	unit = "player",
	forceOwnOnly = true,
	ownOnly = nil,
	overideTitle = L["Bloodlust/Heroism"],
	spellIds = { 2825, 32182 }
}
);

-- Meta template for Power triggers
local function createSimplePowerTemplate(powertype)
	local power = {
		title = powerTypes[powertype].name,
		icon = powerTypes[powertype].icon,
		type = "power",
		powertype = powertype,
	}
	return power;
end

-------------------------------
-- Hardcoded trigger templates
-------------------------------

-- Warrior
tinsert(templates.class.WARRIOR[1][8].args, {
  title = L["Stance"],
  icon = rageIcon,
  triggers = {[1] = { trigger = {
    type = WeakAuras.GetTriggerCategoryFor("Stance/Form/Aura"),
    event = "Stance/Form/Aura"}}}
})
for j, id in ipairs({2457, 71, 2458}) do
  local title, _, icon = GetSpellInfo(id)
  if title and icon then
    tinsert(templates.class.WARRIOR[1][8].args, {
      title = title,
      icon = icon,
      triggers = {
        [1] = {
          trigger = {
            type = WeakAuras.GetTriggerCategoryFor("Stance/Form/Aura"),
            event = "Stance/Form/Aura",
            use_form = true,
            form = { single = j }
          }
        }
      }
    });
  end
end

tinsert(templates.class.WARRIOR[1][8].args, createSimplePowerTemplate(1));
tinsert(templates.class.PALADIN[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.HUNTER[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.ROGUE[1][8].args, createSimplePowerTemplate(3));
tinsert(templates.class.ROGUE[1][8].args, createSimplePowerTemplate(4));
tinsert(templates.class.PRIEST[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.SHAMAN[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.MAGE[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.WARLOCK[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.DRUID[1][8].args, createSimplePowerTemplate(0));
tinsert(templates.class.DRUID[1][8].args, createSimplePowerTemplate(1));
tinsert(templates.class.DRUID[1][8].args, createSimplePowerTemplate(3));
tinsert(templates.class.DRUID[1][8].args, createSimplePowerTemplate(4));
tinsert(templates.class.DEATHKNIGHT[1][8].args, createSimplePowerTemplate(SPELL_POWER_RUNIC_POWER))

-- Reborn uses three talent trees. Only specialization-specific entries get
-- a specialization filter. Shared spells also work before any points are spent.
local monkSpecs = {
  { -- Brewmaster
    buffs = {
      { spell = 115213 }, -- Avert Harm
      { spell = 115295 }, -- Guard
      { spell = 115307 }, -- Shuffle
      { spell = 115308, exactSpellId = true }, -- Elusive Brew
      { spell = 128939, exactSpellId = true, titleSuffix = L["Stacks"] }, -- Elusive Brew
      { spell = 118636 }, -- Power Guard
    },
    debuffs = {
      { spell = 115798 }, -- Weakened Blows
      { spell = 116330 }, -- Dizzying Haze
      { spell = 123725 }, -- Breath of Fire
      { spell = 124275, unit = "player", forceOwnOnly = true }, -- Light Stagger
      { spell = 124274, unit = "player", forceOwnOnly = true }, -- Moderate Stagger
      { spell = 124273, unit = "player", forceOwnOnly = true }, -- Heavy Stagger
    },
    abilities = {
      { spell = 121253, requiresTarget = true }, -- Keg Smash
      { spell = 115180, debuff = true, buffId = 116330 }, -- Dizzying Haze
      { spell = 115181, debuff = true, buffId = 123725 }, -- Breath of Fire
      { spell = 115213, buff = true }, -- Avert Harm
      { spell = 115295, buff = true }, -- Guard
      { spell = 115308, buff = true, exactSpellId = true }, -- Elusive Brew
      { spell = 115315, totem = true }, -- Summon Black Ox Statue
      { spell = 119582 }, -- Purifying Brew
      { spell = 122057, requiresTarget = true }, -- Clash
    },
  },
  { -- Mistweaver
    buffs = {
      { spell = 115175 }, -- Soothing Mist
      { spell = 115867, titleSuffix = L["Stacks"] }, -- Mana Tea
      { spell = 116680 }, -- Thunder Focus Tea
      { spell = 116849, unit = "target" }, -- Life Cocoon
      { spell = 118674 }, -- Vital Mists
      { spell = 119611, unit = "target" }, -- Renewing Mist
      { spell = 127722 }, -- Serpent's Zeal
      { spell = 132120, unit = "target" }, -- Enveloping Mist
      { spell = 139597 }, -- Muscle Memory
    },
    debuffs = {},
    abilities = {
      { spell = 115175, requiresTarget = true }, -- Soothing Mist
      { spell = 115151, requiresTarget = true, buff = true, buffId = 119611, unit = "target" }, -- Renewing Mist
      { spell = 115294 }, -- Mana Tea
      { spell = 115310 }, -- Revival
      { spell = 115313, totem = true }, -- Summon Jade Serpent Statue
      { spell = 116670 }, -- Uplift
      { spell = 116680, buff = true }, -- Thunder Focus Tea
      { spell = 116694, requiresTarget = true }, -- Surging Mist
      { spell = 116849, requiresTarget = true, buff = true, unit = "target" }, -- Life Cocoon
      { spell = 124682, requiresTarget = true, buff = true, buffId = 132120, unit = "target" }, -- Enveloping Mist
    },
  },
  { -- Windwalker
    buffs = {
      { spell = 113656 }, -- Fists of Fury
      { spell = 115288 }, -- Energizing Brew
      { spell = 116740, exactSpellId = true }, -- Tigereye Brew
      { spell = 125195, exactSpellId = true, titleSuffix = L["Stacks"] }, -- Tigereye Brew
      { spell = 116768 }, -- Combo Breaker: Blackout Kick
      { spell = 116781, forceOwnOnly = true }, -- Legacy of the White Tiger
      { spell = 118864 }, -- Combo Breaker: Tiger Palm
      { spell = 120273 }, -- Tiger Strikes
      { spell = 125174 }, -- Touch of Karma
      { spell = 137639 }, -- Storm, Earth, and Fire
    },
    debuffs = {
      { spell = 120086 }, -- Fists of Fury
      { spell = 122470 }, -- Touch of Karma
      { spell = 130320, spellIds = { 130320, 115804 }, exactSpellId = true }, -- Rising Sun Kick
    },
    abilities = {
      { spell = 107428, requiresTarget = true, debuff = true, spellIds = { 130320, 115804 }, exactSpellId = true }, -- Rising Sun Kick
      { spell = 101545 }, -- Flying Serpent Kick
      { spell = 113656, requiresTarget = true, buff = true }, -- Fists of Fury
      { spell = 115288, buff = true }, -- Energizing Brew
      { spell = 116740, buff = true, exactSpellId = true }, -- Tigereye Brew
      { spell = 116781, buff = true }, -- Legacy of the White Tiger
      { spell = 122470, requiresTarget = true, debuff = true }, -- Touch of Karma
      { spell = 137639, requiresTarget = true, buff = true }, -- Storm, Earth, and Fire
    },
  },
}

local function monkSection(title, icon, kind, specIndex, entries, shared)
  for _, item in ipairs(entries) do
    item.specIndex = specIndex
  end
  for _, item in ipairs(shared) do
    tinsert(entries, item)
  end
  for _, item in ipairs(entries) do
    item.type = kind
    if kind == "ability" then
      item.usable = true
    elseif not item.unit then
      item.unit = kind == "buff" and "player" or "target"
    end
  end
  return { title = title, icon = GetSpellIcon(icon), args = entries }
end

templates.class.MONK = {}
for specIndex, spec in ipairs(monkSpecs) do
  local resources = { createSimplePowerTemplate(SPELL_POWER_CHI), createSimplePowerTemplate(SPELL_POWER_ENERGY) }
  if specIndex == SPEC_MONK_BREWMASTER or specIndex == SPEC_MONK_MISTWEAVER then
    local resource = createSimplePowerTemplate(specIndex == SPEC_MONK_BREWMASTER and 99 or SPELL_POWER_MANA)
    resource.specIndex = specIndex
    tinsert(resources, resource)
  end
  templates.class.MONK[specIndex] = {
    monkSection(L["Buffs"], 115203, "buff", specIndex, spec.buffs, {
      { spell = 101546 }, -- Spinning Crane Kick
      { spell = 101643 }, -- Transcendence
      { spell = 115203 }, -- Fortifying Brew
      { spell = 115921, forceOwnOnly = true }, -- Legacy of the Emperor
      { spell = 116841 }, -- Tiger's Lust
      { spell = 116844 }, -- Ring of Peace
      { spell = 116847 }, -- Rushing Jade Wind
      { spell = 119085 }, -- Momentum
      { spell = 121125 }, -- Death Note
      { spell = 122278 }, -- Dampen Harm
      { spell = 122783 }, -- Diffuse Magic
      { spell = 124081 }, -- Zen Sphere
      { spell = 124458 }, -- Healing Sphere
      { spell = 125359 }, -- Tiger Power
      { spell = 129914 }, -- Power Strikes
      { spell = 131523 }, -- Zen Meditation
      { spell = 134563 }, -- Healing Elixirs
      { spell = 137562 }, -- Nimble Brew
    }),
    monkSection(L["Debuffs"], 115078, "debuff", specIndex, spec.debuffs, {
      { spell = 115078 }, -- Paralysis
      { spell = 116095 }, -- Disable
      { spell = 116189 }, -- Provoke
      { spell = 116709 }, -- Spear Hand Strike
      { spell = 117952 }, -- Crackling Jade Lightning
      { spell = 119381 }, -- Leg Sweep
      { spell = 119392 }, -- Charging Ox Wave
      { spell = 137460 }, -- Silenced
      { spell = 140023 }, -- Ring of Peace
    }),
    monkSection(L["Abilities"], spec.abilities[1].spell, "ability", specIndex, spec.abilities, {
      { spell = 100780, requiresTarget = true }, -- Jab
      { spell = 100784, requiresTarget = true, overlayGlow = true }, -- Blackout Kick
      { spell = 100787, requiresTarget = true, overlayGlow = true }, -- Tiger Palm
      { spell = 101546, buff = true }, -- Spinning Crane Kick
      { spell = 101643, buff = true }, -- Transcendence
      { spell = 109132, charges = true }, -- Roll
      { spell = 115008, charges = true }, -- Chi Torpedo
      { spell = 115072 }, -- Expel Harm
      { spell = 115078, requiresTarget = true, debuff = true }, -- Paralysis
      { spell = 115080, requiresTarget = true, overlayGlow = true }, -- Touch of Death
      { spell = 115098 }, -- Chi Wave
      { spell = 115176, buff = true, buffId = 131523 }, -- Zen Meditation
      { spell = 115203, buff = true, buffId = 120954 }, -- Fortifying Brew
      { spell = 115399, charges = true }, -- Chi Brew
      { spell = 115450, requiresTarget = true }, -- Detox
      { spell = 115460 }, -- Healing Sphere
      { spell = 115546, requiresTarget = true, debuff = true, buffId = 116189 }, -- Provoke
      { spell = 115921, buff = true, buffId = 117666 }, -- Legacy of the Emperor
      { spell = 116095, requiresTarget = true, debuff = true }, -- Disable
      { spell = 116705, requiresTarget = true, debuff = true, buffId = 116709 }, -- Spear Hand Strike
      { spell = 116841, requiresTarget = true, buff = true, unit = "target" }, -- Tiger's Lust
      { spell = 116844, buff = true }, -- Ring of Peace
      { spell = 116847, buff = true }, -- Rushing Jade Wind
      { spell = 117368, requiresTarget = true }, -- Grapple Weapon
      { spell = 117952, requiresTarget = true, debuff = true }, -- Crackling Jade Lightning
      { spell = 119381, debuff = true }, -- Leg Sweep
      { spell = 119392, debuff = true }, -- Charging Ox Wave
      { spell = 119996 }, -- Transcendence: Transfer
      { spell = 122278, buff = true }, -- Dampen Harm
      { spell = 122783, buff = true }, -- Diffuse Magic
      { spell = 123904 }, -- Invoke Xuen, the White Tiger
      { spell = 123986 }, -- Chi Burst
      { spell = 124081, buff = true }, -- Zen Sphere
      { spell = 126892 }, -- Zen Pilgrimage
      { spell = 137562, buff = true }, -- Nimble Brew
    }),
    { title = L["Resources"], icon = powerTypes[SPELL_POWER_CHI].icon, args = resources },
  }
end

-- Shapeshift Form
tinsert(templates.class.DRUID[1][8].args, {
  title = L["Shapeshift Form"],
  icon = manaIcon,
  triggers = {[1] = { trigger = {
    type = WeakAuras.GetTriggerCategoryFor("Stance/Form/Aura"),
    event = "Stance/Form/Aura"}}}
});
for j, id in ipairs({5487, 768, 783}) do
  local title, _, icon = GetSpellInfo(id)
  if title then
    tinsert(templates.class.DRUID[1][8].args, {
      title = title,
      icon = icon,
      triggers = {
        [1] = {
          trigger = {
            type = WeakAuras.GetTriggerCategoryFor("Stance/Form/Aura"),
            event = "Stance/Form/Aura",
            use_form = true,
            form = { single = j }
          }
        }
      }
    });
  end
end


TemplatePrivate.signByRace = {}
for sign, raceID in pairs(ZODIAC_DEBUFFS) do
  local _, race = C_CreatureInfo.GetRaceInfoEx(raceID)
  local activeSpells = C_ZodiacSign.GetZodiacSignSpells(raceID)
  if race and activeSpells then
    TemplatePrivate.signByRace[race] = sign
    local abilities = {}
    templates.constellation[sign] = abilities
    for _, spell in ipairs(activeSpells) do
      tinsert(abilities, { spell = spell, type = "ability", buff = true, titleSuffix = L["Cooldown"] })
    end
  end
end

------------------------------
-- Helper code for options
-------------------------------

-- Enrich items from spell, set title
local function handleItem(item)
  local waitingForItemInfo = false;
  if (item.spell) then
    local name, icon, _;
    if (item.type == "item") then
      name, _, _, _, _, _, _, _, _, icon = GetItemInfo(item.spell);
      if (name == nil) then
        name = L["Unknown Item"] .. " " .. tostring(item.spell);
        waitingForItemInfo = true;
      end
    else
      name, _, icon = GetSpellInfo(item.spell);
      if (name == nil) then
        name = L["Unknown Spell"] .. " " .. tostring(item.spell);
      end
    end
    if (icon and not item.icon) then
      item.icon = icon;
    end

    item.title = item.overideTitle or name or "";
    if (item.titleSuffix) then
      item.title = item.title .. " " .. item.titleSuffix;
    end
    if (item.titlePrefix) then
      item.title = item.titlePrefix .. item.title;
    end
    if (item.titleItemPrefix) then
      local prefix = GetItemInfo(item.titleItemPrefix);
      if (prefix) then
        item.title = prefix .. "-" .. item.title;
      else
        waitingForItemInfo = true;
      end
    end
    if (item.type ~= "item") then
      item.description = "";
    end
  end
  if (item.talent) then
    item.load = item.load or {};
    if type(item.talent) == "table" then
      item.load.talent = { multi = {} };
      for _,v in pairs(item.talent) do
        item.load.talent.multi[v] = true;
      end
      item.load.use_talent = false;
    else
      item.load.talent = {
        single = item.talent,
        multi = {};
      };
      item.load.use_talent = true;
    end
  end
  if (item.pvptalent) then
    item.load = item.load or {};
    item.load.use_pvptalent = true;
    item.load.pvptalent = {
      single = item.pvptalent,
      multi = {};
    }
  end
  if (item.covenant) then
    item.load = item.load or {}
    item.load.use_covenant = true
    item.load.covenant = {
      single = item.covenant,
      multi = {}
    }
  end
  if (item.bonusItemId) then
    item.load = item.load or {}
    item.load.use_item_bonusid_equipped = true
    item.load.item_bonusid_equipped = tostring(item.bonusItemId)
  end
  -- form field is lazy handled by a usable condition
  if item.form then
    item.usable = true
  end
  -- print(waitingForItemInfo)
  return waitingForItemInfo;
end

local function addLoadCondition(item, loadCondition)
	-- No need to deep copy here, templates are read-only
	item.load = item.load or {};
	for k, v in pairs(loadCondition) do
		item.load[k] = v;
	end
end

local delayedEnrichDatabase = false;
local itemInfoReceived = CreateFrame("Frame")

local enrichTries = 0;
local function enrichDatabase()
  if (enrichTries > 3) then
    return;
  end
  enrichTries = enrichTries + 1;

  local waitingForItemInfo = false;
  for className, class in pairs(templates.class) do
    for specIndex, spec in pairs(class) do
      for _, section in pairs(spec) do
        local loadCondition = {
          use_class = true, class = { single = className, multi = {} },
        };
        for itemIndex, item in pairs(section.args or {}) do
          local handle = handleItem(item)
          if(handle) then
            waitingForItemInfo = true;
          end
          addLoadCondition(item, loadCondition);
        end
      end
    end
  end

  for sign, abilities in pairs(templates.constellation) do
    local loadCondition = {
      use_constellation = true, constellation = { single = sign, multi = {} }
    };
    for _, item in pairs(abilities) do
      local handle = handleItem(item)
      if handle then
        waitingForItemInfo = true;
      end
      if handle ~= nil then
        addLoadCondition(item, loadCondition);
      end
    end
  end

  for _, item in pairs(templates.general.args) do
    if (handleItem(item)) then
      waitingForItemInfo = true;
    end
  end

  if (waitingForItemInfo) then
    itemInfoReceived:RegisterEvent("GET_ITEM_INFO_RECEIVED")
  else
    itemInfoReceived:UnregisterEvent("GET_ITEM_INFO_RECEIVED")
  end
end

local function removeUnknownSpells(list)
  for i = #list, 1, -1 do
    local item = list[i]
    if item.spell and item.type ~= "item" and not GetSpellInfo(item.spell) then
      table.remove(list, i)
    end
  end
end

for _, class in pairs(templates.class) do
  for _, spec in pairs(class) do
    for _, section in pairs(spec) do
      if section.args then
        removeUnknownSpells(section.args)
      end
    end
  end
end
for _, abilities in pairs(templates.constellation) do
  removeUnknownSpells(abilities)
end
removeUnknownSpells(templates.general.args)

enrichDatabase();

itemInfoReceived:SetScript("OnEvent", function()
  if (not delayedEnrichDatabase) then
    delayedEnrichDatabase = true;
    C_Timer.After(2, function()
      enrichDatabase();
      delayedEnrichDatabase = false;
    end)
  end
end);


TemplatePrivate.triggerTemplates = templates
