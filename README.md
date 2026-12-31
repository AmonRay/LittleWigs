# LittleWigs для Sirus Reborn

Ветка `master` содержит адаптацию `sirus-reborn` для MoP 5.4.8 с интерфейсом 50400. Основа — [LittleWigs f8a003fb](https://github.com/AmonRay/LittleWigs/commit/f8a003fbdda1e8ce5ff197d90f8038f8701795ce).

Установите [BigWigs из master](https://github.com/AmonRay/BigWigs/tree/master), [!InnK-Libs из sirus-reborn](https://github.com/AmonRay/InnK-Libs/tree/sirus-reborn) и этот аддон. В папке `Interface\AddOns\LittleWigs` должен лежать файл `LittleWigs.toc`. Отдельная установка DBM не требуется.

## Подземелья и события

В сборку входят пять пакетов из [InnK-Addons/DBM_For_Sirus](https://github.com/InnK-Addons/DBM_For_Sirus). Полный хеш снимка хранится в поле `X-DBM-Source` в TOC. Для сверки исходников используется `DBM-sources.sha256`. Условия использования кода DBM см. в [DBM-license.txt](DBM-license.txt).

- `Party-WotLK`, `Party-BC`, `Party-Classic` содержат подземелья из активных списков Sirus.
- `SirusKeys` переключает сценарии для семи подземелий с ключами. Для выбора используются сложность, карта испытания при наличии API Sirus и идентификатор инстанса MoP.
- `WorldEvents` содержит сезонных боссов, включая Снеговика.

На русском и английском клиентах есть резервный поиск по названию зоны. В обычном режиме и с ключом для одного босса выбирается один сценарий. Настройки открываются командой `/lw`, диагностика зоны доступна через `/bw status`.

[Инструкции по импорту из GitHub, сборке и тестам](https://github.com/AmonRay/BigWigs/blob/master/README.md).
