# CI/CD

## Проверки Pull Request

1. `Documentation CI / markdown`: Markdownlint для документов и шаблона PR.
2. `Documentation CI / links`: существование файлов в относительных Markdown-ссылках. Внешние URL и якоря этим шагом не проверяются.
3. `Documentation CI / secrets`: Gitleaks для коммитов PR/пуша. Комментарии, отчёт-артефакт и summary отключены, чтобы находки не публиковались отдельно; вывод сканера редактирует значения секретов.
4. `Repository Guard / guard`: запрещённые tracked paths, Unity-кэши и расширения, ignore и LFS-правила. Guard проверяет имена файлов, а не содержимое секретов или лицензию ресурсов.
5. `Unity CI / tests (editmode)` и `tests (playmode)`: фактически запускают тесты с ненулевым числом и проверяют XML. На [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [успешный прогон](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) подтвердил EditMode 6/6 (пять тестов ввода и smoke test) и PlayMode 1/1. Workflow запускается для PR с изменениями Unity и push в `develop`, но не для обычного push в `main`. На текущем head `main` успешны [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50306526843) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50306526872). Windows x64 build пока не реализован и не заявляется как успешный.

Markdownlint сохраняет действующий стиль документации: правила MD012 (пустые строки в конце), MD013 (длина строки для русскоязычных абзацев) и MD060 (выравнивание таблиц) отключены в `.markdownlint.json`. Остальные правила активны.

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
npx --yes markdownlint-cli2@0.24.0 'README.md' 'CONTRIBUTING.md' 'docs/*.md' '.github/*.md'
node .github/scripts/check-relative-links.mjs
git ls-files -z | bash .github/scripts/repository-guard.sh
gitleaks git --redact=100 --no-banner
```

Для последних двух команд нужны Bash и установленный Gitleaks; `gitleaks git` проверяет историю и не должен выполняться без `--redact=100` в общем журнале. Локальные команды не заменяют проверки в Actions. Изменение workflow проходит review как код с повышенным риском.
