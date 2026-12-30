<p align="center">
  <img src="https://raw.githubusercontent.com/InnK-Addons/.github/main/banners/WeakAuras-Sirus.su.webp" alt="WeakAuras" width="100%">
</p>

<p align="center">
  <a href="https://github.com/InnK-Addons/WeakAuras-Sirus.su/releases/download/reborn-latest/WeakAuras-reborn-latest.zip"><img src="https://img.shields.io/badge/Reborn-ZIP-ffb31a?style=for-the-badge&labelColor=0a0d1c" alt="Скачать последнюю сборку для Reborn"></a>
  <a href="https://discord.gg/innk"><img src="https://img.shields.io/badge/Discord-InnK_Addons-b46bff?style=for-the-badge&logo=discord&logoColor=white&labelColor=0a0d1c" alt="Discord"></a>
</p>

# WeakAuras для Sirus Reborn

Настройте иконки, полосы и подсказки для эффектов, перезарядок и ресурсов персонажа. Откройте редактор командой `/wa` или `/weakauras`.

Эта версия рассчитана только на **Sirus Reborn 5.4.8 x64**. Для Sirus 3.3.5a используйте [ветку master](https://github.com/InnK-Addons/WeakAuras-Sirus.su/tree/master).

## Установка

Скачайте оба архива. Ссылки ведут на последние сборки для Reborn.

| Компонент | Скачать ZIP |
| --- | --- |
| WeakAuras | [WeakAuras-reborn-latest.zip](https://github.com/InnK-Addons/WeakAuras-Sirus.su/releases/download/reborn-latest/WeakAuras-reborn-latest.zip) |
| Обязательные библиотеки !InnK-Libs | [InnK-Libs-reborn-latest.zip](https://github.com/InnK-Addons/InnK-Libs/releases/download/reborn-latest/InnK-Libs-reborn-latest.zip) |

1. Закройте игру и распакуйте оба архива в `Interface\AddOns` клиента Reborn.
2. Убедитесь, что папки `!InnK-Libs`, `WeakAuras`, `WeakAurasOptions` и остальные модули лежат прямо в `AddOns`. Сохраните восклицательный знак в имени библиотеки.
3. Запустите игру, включите библиотеки и модули WeakAuras в списке модификаций. Войдите в мир и введите `/wa`.

## Возможности

- Отслеживайте усиления, ослабления, здоровье, ресурсы, применение заклинаний и время до повторного использования способностей.
- Создавайте ауры из шаблонов. Для монаха можно выбрать специализацию и настроить индикаторы Ци, энергии, пошатывания хмелевара и маны ткача туманов.
- В фильтре зон укажите номер зоны или ID подземелья с префиксом i. Например, `i777, -123` включает подземелье 777 и исключает зону 123.
- Копируйте отдельные триггеры, условия, подэлементы и настройки между аурами.
- Объединяйте индикаторы в группы, выбирайте анимацию, звук и условия показа по классу, специализации и созвездию.
- Импортируйте и экспортируйте ауры. При переносе из 3.3.5a проверьте заклинания, таланты и пользовательский Lua-код в редакторе.

## Ошибки и предложения

Если включён Bugsworth, введите `/bugs` или нажмите правой кнопкой на значок ошибки в редакторе WeakAuras. В журнале откроется поиск по названию ауры за текущую сессию.

Напишите в [Discord InnK Addons](https://discord.gg/innk). Укажите версию WeakAuras, класс и специализацию персонажа, шаги для повторения и текст ошибки. Если проблема возникает с конкретной аурой, приложите её экспорт.

## Авторы и лицензия

Команда InnK Addons адаптировала для Reborn [WeakAuras WotLK](https://github.com/NoM0Re/WeakAuras-WotLK) от NoM0Re и участников проекта. В основе лежит WeakAuras2 от The WeakAuras Team. Изменения для Sirus доступны в исходниках этой ветки.

[Документация WotLK](https://github.com/NoM0Re/WeakAuras-WotLK/wiki) · [Поддержать NoM0Re](https://streamelements.com/nom0ree/tip) · [Участие в проекте](CONTRIBUTING.md)

### Оригинальное уведомление WeakAuras WotLK

> This is the official WeakAuras WotLK 3.3.5a port maintained at [NoM0Re/WeakAuras-WotLK](https://github.com/NoM0Re/WeakAuras-WotLK).
>
> WeakAuras WotLK is derived from WeakAuras2 and is distributed under the GNU General Public License version 2, as included in [LICENSE](LICENSE). Forks, copies, modified versions, and redistributions are permitted under the GPL, but redistributors must preserve the applicable copyright and license notices, keep source code available as required by the GPL, and clearly mark modified versions so they are not confused with the official release from this repository.
>
> This Reborn version also incorporates code and assets adapted from [WeakAuras MoP 5.22.1](https://github.com/NoM0Re/WeakAuras-MoP).
>
> Additional attribution and redistribution notes are available in [NOTICE](NOTICE).

[Полная история изменений](CHANGELOG.md)
