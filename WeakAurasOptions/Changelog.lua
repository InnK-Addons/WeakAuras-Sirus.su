if not WeakAuras.IsLibsOK() then return end
---@type string
local AddonName = ...
---@class OptionsPrivate
local OptionsPrivate = select(2, ...)
OptionsPrivate.changelog = {
  versionString = '5.22.4',
  dateString = '2026-12-07',
  fullChangeLogUrl = 'https://github.com/InnK-Addons/WeakAuras-Sirus.su/commits/5.22.4',
  highlightText = [==[
- Shift-клик по предмету или заклинанию вставляет ссылку в многострочное поле один раз, а не дважды]==],
  commitText = [==[Accidev (3):

- Fix double link insert into multi-line fields
- Discord link: discord.gg/innk
- Update and website links point at InnK-Addons
]==]
}
