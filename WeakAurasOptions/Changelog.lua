if not WeakAuras.IsLibsOK() then return end
---@type string
local AddonName = ...
---@class OptionsPrivate
local OptionsPrivate = select(2, ...)
OptionsPrivate.changelog = {
  versionString = '5.22.6',
  dateString = '2026-12-12',
  fullChangeLogUrl = 'https://github.com/InnK-Addons/WeakAuras-Sirus.su/commits/5.22.6',
  highlightText = [==[
- Если в бою требуется заново привязать защищённый элемент ауры, WeakAuras откладывает привязку до выхода из боя. Повторные запросы для одного элемента объединяются.]==],
  commitText = [==[Accidev (1):

- Defer protected aura anchoring until combat ends
]==]
}
