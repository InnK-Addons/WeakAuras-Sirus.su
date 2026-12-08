if not WeakAuras.IsLibsOK() then return end
---@type string
local AddonName = ...
---@class OptionsPrivate
local OptionsPrivate = select(2, ...)
OptionsPrivate.changelog = {
  versionString = '5.22.5',
  dateString = '2026-12-08',
  fullChangeLogUrl = 'https://github.com/InnK-Addons/WeakAuras-Sirus.su/commits/5.22.5',
  highlightText = [==[
- Строки выпадающих списков текстур полосы того же размера, что и текст в самом поле
- WeakAuras загружается после общего пакета библиотек !InnK-Libs, если он установлен, и пользуется его библиотеками]==],
  commitText = [==[Accidev (1):

- Load after !InnK-Libs when installed, fix StatusbarAtlas row font size
]==]
}
