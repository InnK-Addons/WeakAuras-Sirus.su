if not WeakAuras.IsLibsOK() then return end
---@type string
local AddonName = ...
---@class OptionsPrivate
local OptionsPrivate = select(2, ...)
OptionsPrivate.changelog = {
  versionString = '5.22.7',
  dateString = '2026-12-16',
  fullChangeLogUrl = 'https://github.com/InnK-Addons/WeakAuras-Sirus.su/commits/5.22.7',
  highlightText = [==[
- Для работы WeakAuras и окна настроек теперь нужен !InnK-Libs версии 1.3.0 или новее. Установите пакет рядом с WeakAuras, включите его в списке модификаций и полностью перезапустите игру.]==],
  commitText = [==[Accidev (1):

- Require !InnK-Libs for WeakAuras and its options window
]==]
}
