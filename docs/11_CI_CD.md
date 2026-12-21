# CI/CD

## Проверки Pull Request

1. `Documentation CI / markdown`: Markdownlint для всех Git-tracked Markdown-файлов (`.md` и `.markdown`, без учёта регистра), включая корневые документы, скрытые и вложенные каталоги и шаблон PR. Проверка не считается успешной при нулевом или неполном охвате.
2. `Documentation CI / links`: существование файлов в относительных Markdown-ссылках. Внешние URL и якоря этим шагом не проверяются.
3. `Documentation CI / secrets`: Gitleaks для коммитов PR/пуша. Комментарии, отчёт-артефакт и summary отключены, чтобы находки не публиковались отдельно; вывод сканера редактирует значения секретов.
4. `Repository Guard / guard`: запрещённые tracked paths, Unity-кэши и расширения, ignore и LFS-правила. Guard проверяет имена файлов, а не содержимое секретов или лицензию ресурсов.
5. `Unity CI / tests (editmode)` и `tests (playmode)`: фактически запускают тесты с ненулевым числом и проверяют XML. На [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [успешный прогон](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) подтвердил EditMode 6/6 (пять тестов ввода и smoke test) и PlayMode 1/1. Workflow запускается для PR с изменениями Unity и push в `develop`, но не для обычного push в `main`. На снимке этапа 0 успешны [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50306526843) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50306526872). Windows x64 build пока не реализован и не заявляется как успешный.

Markdownlint сохраняет действующий стиль документации: правила MD012 (несколько пустых строк подряд), MD013 (длина строки для русскоязычных абзацев) и MD060 (выравнивание таблиц) отключены в `.markdownlint.json`. Остальные правила активны.

### Охват Markdownlint

Скрипт `.github/scripts/check-markdown.sh` получает список из Git с NUL-разделителем, передаёт каждый путь в зафиксированный `markdownlint-cli2@0.24.0` и сравнивает фактическое число `Linting` с числом tracked файлов. Пустой список, несовпадение числа или ошибка линтера приводят к отказу job. Не добавлять исключения для Backlog или вложенных документов. На CI используется `--self-test`: после успешной основной проверки временная Markdown-фикстура с нарушением MD001 добавляется в отдельную копию Git index во вложенной папке. Тест требует ненулевого exit code линтера (1) и диагностику именно для фикстуры; временные данные удаляются. Основной индекс не меняется.

[Исторический прогон PR #117](https://github.com/Kufaga/Crusader3D/actions/runs/50540059563/job/155945634506) показал `Linting: 0 files` несмотря на успешный статус markdown: прежняя строка `globs` интерпретировалась не как список путей. Прежние зелёные статусы не являются доказательством lint всех документов; другие проверки CI не отменяются этим уточнением.

## Секреты

Unity license/serial, credentials подписи и токены хранятся только в GitHub Environments/Actions Secrets. Они не печатаются в логах, не помещаются в `.env` под Git и не передаются в PR из fork без отдельной политики.

## Артефакты

- отчёты тестов и build хранятся ограниченное время;
- артефакты именуются с commit SHA;
- публичный релиз требует ручного подтверждения и аудита ресурсов;
- CI не скачивает и не упаковывает оригинальные игровые данные.

## CD

Планируемый CD на tag `v*` должен повторять тесты, собирать Windows x64, формировать checksums и draft release. Сейчас этот pipeline не реализован. Публикация остаётся ручным действием до формального определения лицензий, подписи и каналов распространения.

## Локальная воспроизводимость

Из корня репозитория:

```sh
bash .github/scripts/check-markdown.sh
# Контрольный отрицательный тест (тот же режим, что в CI):
bash .github/scripts/check-markdown.sh --self-test
node .github/scripts/check-relative-links.mjs
git ls-files -z | bash .github/scripts/repository-guard.sh
gitleaks git --redact=100 --no-banner
```

Для Markdownlint требуются Bash, Node.js 24 и npm (первый запуск загружает закреплённый CLI); для Windows используйте Bash/WSL. Для Guard нужен Bash, для сканирования истории — установленный Gitleaks; `gitleaks git` проверяет историю и не должен выполняться без `--redact=100` в общем журнале. Локальные команды не заменяют проверки в Actions. Изменение workflow проходит review как код с повышенным риском.
