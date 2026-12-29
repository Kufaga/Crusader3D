# ENVIRONMENT_SETUP — паспорта сред AgentWork

Дата проверки 2026-12-29. Основание: [AGT-007](AGT-007_TASK_CONTRACT.md), [Result Contract](AGT-007_RESULT_CONTRACT.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md). Снимок диагностики принят в PR #177 с согласованными ограничениями 2026-12-29. Local trusted config и Architect discovery подтверждены в AGT-008; AGT-009 дополнительно подтверждает Local discovery Researcher/Developer и последовательные синтетические smoke; AGT-009 принята через PR #187. AGT-010 дополнительно подтверждает Local discovery всех специализированных ролей и шести Skills; AGT-010 принята через PR #191. Техническое принуждение полномочий и лимитов, Cloud discovery предстоят.

## 1. Паспорта

| Параметр | LOCAL-01 | CLOUD-01 | CI-01 |
| --- | --- | --- | --- |
| Исполнитель | A07, текущая сессия Codex Windows | Диагностические setup и свежий Cloud-сеанс по поручению владельца | GitHub Actions |
| Доступность | PASS для диагностики | PASS: частная сохранённая Crusader3D, Ready/runnable; Kufaga/Crusader3D, main | PASS для существующих runs |
| ОС | Windows NT 10.0.26120.0 x64, 8 логических процессоров по .NET Environment | Debian 13 Linux x86_64, 4 vCPU / 32 GiB по setup | ubuntu-latest по workflow |
| Codex | CLI 0.180.0-alpha.5.1; текущий Desktop-контекст | CLI 0.172.0-alpha.2 | N/A: CI runner выполняет проверки, не агент |
| Git / LFS | 2.56.0.windows.4 / 3.8.1 | Git 2.56.1 / LFS 3.6.1 | checkout workflow; версии Git/LFS runner отдельно не измерены |
| Node / Python / Bash | Node 24.14.0, Python 3.12.16; Bash в PATH и проверенных путях не найден | Node 24.22.3, Python 3.12.14, Bash 5.2.37, npm 11.19.1 | Node 24 по workflow, bash используется preflight; точные версии runtime не извлечены |
| Unity | Editor binary 6000.7.0f1 (ea2b73bb28cf); лицензия Local не подтверждена | Unity/Unity Hub не обнаружены в PATH; маршрут Unity CI | GameCI runner v4.4.0, Ubuntu; лицензирование и тесты подтверждены workflow на текущем develop (EditMode 6/6, PlayMode 1/1) |
| Данные и права | Managed workspace-write; .git/.codex/.agents защищены; доступ к репозиторию проверен, специфические ACL TBD | Видимость «Только я», сеть ограничена, Git/GitHub metadata read PASS; workspace-write, read-only выполнено по заданию, технические ACL отдельно | Workflow и permissions репозитория; значения секретов не извлекаются |
| Лимиты | Утверждённый организационный бюджет 10 часов, до 3 rework; один writer, фактическое техническое ограничение subagents отдельно | Организационный предел один writer; Cloud квоты/actual enforcement не проверены | Доступные CI runs по SHA, лимиты квоты не подтверждены |

LOCAL-02 — второй ПК не назначен. N/A для текущей диагностики по контракту; при подключении повторить весь паспорт и сверку SHA, Unity, package lock, разрешений и затрат. Никаких переносов кэшей или лицензий.

## 2. Общая база и воспроизводимость

После [PR #175](https://github.com/Kufaga/Crusader3D/pull/175) / [PR #176](https://github.com/Kufaga/Crusader3D/pull/176):

- Main `dfd1d37937fd6f4cfbb4c86c3e20b624f90eeefe`, develop `2f66e65dfedee3a702e06f303006a1ee0001f68b`, tree `0af403a24ca74ba9abfcb77482aa5bbcfb984712`; чистый локальный main, diff и fsck exit 0.
- Git origin соответствует Kufaga/Crusader3D. AGENTS.md blob `06188130d8b1b661e51194e7d6e4f4e855f5c2e8`; packages-lock.json blob `f3f3a7374fc38a152021edc9e2fccdcde47319a7`; ProjectVersion.txt blob `26b1d1b764120c7cd7c61815074e99941a14836e`.
- SHA-256 packages-lock.json (локальный файл) `384ef11c9e2412d6db6fa5d2281b5d4430d54d9b349c7b8790652d570bf434a3`. ProjectVersion.txt — 6000.7.0f1.
- Cloud setup (сеанс `6b33a09f-122c-83eb-acd4-ffcb4976707a`) и отдельный свежий CLI Cloud-сеанс подтвердили HEAD, общий tree, clean status, версии и SHA-256 трёх файлов; локальная повторная сверка совпала 3/3. Cloud AGENTS.md `36a42ba161045ac99017e8f993fffe2eb047fccfec7428be2fb6c6a7295594f0`, ProjectVersion.txt `77126327fffc1d484742fe0fb23d05bc8a9cccd30b8950231f554e7200ba5536`, packages-lock.json указан выше. Независимое ревью результата предстоит.

После PR #177/#178 новая Cloud-сессия восстановила предыдущий снимок. В отдельном чистом временном checkout проверены origin и remote main, выполнены `git fetch origin main`, сверка FETCH_HEAD и `git switch --detach` на принятый SHA. Итоговый HEAD `4145a1052bc715c4026279f7019b2770eeea4056`, tree `2b49ee734a94c61073ff21b27b1f921f72a31062`, clean, команды exit 0. Сохранённая конфигурация не изменена, push не выполнялся. Перед каждым новым Cloud-заданием проверять remote и pinned SHA, обновлять только чистый выделенный checkout. AGENTS.md на диске присутствует, первоначальное обнаружение Cloud требует дополнительной проверки AGT-008.

Перед новой задачей в каждом ПК/окружении проверить `git rev-parse --show-toplevel`, `git status --short --branch`, актуальные refs и `git rev-parse HEAD`, tree, AGENTS.md и package lock. При несовпадении остановиться, сохранить уникальные правки, передать Coordinator. Передача через согласованный PR/commit SHA; не копировать Unity Library, IDE state или credential-файлы.

## 3. Codex и кандидаты конфигурации

В установленном CLI доступны флаги --strict-config, --sandbox, --cloud, --env и --no-subagents по help. Глобальный TOML читается парсером Python 3.12, проект trusted; корневые и глобальные AGENTS.md уже присутствуют в текущем контексте. Проектные .codex/config.toml и .codex/agents отсутствуют, .agents/skills отсутствует. CLI features list при разрешённой диагностике возвращает признаки поддержки multi-agent, однако multi_agent_v2 выключен; реальные лимиты и возможности задач требуют smoke.

Официальные источники проверены 2026-12-29:

- [Configuration Reference](https://developers.openai.com/codex/config-reference/) — trusted project, sandbox_mode, agents.max_concurrent_threads_per_session и legacy agents.max_threads.
- [Subagents](https://developers.openai.com/codex/multi-agent/) — проектные TOML ролей и настройки параллелизма.
- [AGENTS.md discovery](https://developers.openai.com/codex/guides/agents-md/) — глобальные и проектные инструкции.

Для AGT-008/009/010 предлагается проверить лимит двух специалистов (актуальное имя параметра max_concurrent_threads_per_session, legacy max_threads) и возможность ограничения глубины. Подкоманда features не поддерживает --strict-config. Исправленная проверка через codex exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox read-only прошла exit 0. Вторая сессия с одноразовыми overrides agents.max_concurrent_threads_per_session=2 и agents.max_depth=1 также прошла exit 0, ответ ACK. Это свидетельство принятия синтаксиса CLI, фактическое принуждение предела и глубины требует отдельного smoke. Конфигурации не изменялись. Организационный предел один уровень остаётся обязательным. В AGT-008 подготовлены проектные config.toml и architect.toml; Local linked checkout успешно обнаружил роль, строгий CLI запустил один синтетический subtask. Cloud-кандидат загружен и проверен в отдельном setup checkout по точному SHA PR #181; обычный Cloud exec блокирует запись, nested CLI в setup блокируется read-only app-server и доверенностью. Отдельная приватная Crusader3D-AGT008-Smoke опубликована по разрешению владельца с фиксированным commit `a8d5537f112b1658a030a2f17805b628f9a9869b`, Ready/runnable; новый Cloud-сеанс подтвердил точные HEAD/tree и blob конфигураций. Начальный Cloud контекст не содержал проектных AGENTS и named Architect недоступен. При явном чтении канонических инструкций Coordinator 4/4 синтетических решений PASS. Основная Crusader3D/main сохранена. Автоматический runtime discovery Cloud FAIL, фактическое принуждение пределов не подтверждено. [Отчёт AGT-008](AGT-008_RESULT_CONTRACT.md). AGT-008 закрыта в согласованном объёме через [PR #181](https://github.com/Kufaga/Crusader3D/pull/181) с последовательным Local fallback; [PR #184](https://github.com/Kufaga/Crusader3D/pull/184) синхронизировал develop. Для следующего smoke сверять полный pinned SHA, использовать последовательные Local сессии из доверенного checkout; при отсутствии named role или полномочий — BLOCKED. Cloud read-only проверка допускается по явному контексту после SHA-проверки. [AGT-009](AGT-009_RESULT_CONTRACT.md): CLI 0.180.0-alpha.5.1 в trusted linked checkout, strict-config и обычные отдельные сессии, Researcher read-only exit 0 и Developer workspace-write exit 0. Единственный разрешённый синтетический fixture проверен по байтам и SHA-256, tracked diff пуст, тестовый checkout удалён после clean-проверки. Не считать этот smoke техническим принуждением ACL; Cloud A03/A04 discovery не проверялся. PR #187/#188 слиты, последовательный Local маршрут завершён для AGT-009. [AGT-010](AGT-010_RESULT_CONTRACT.md): CLI 0.180.0-alpha.5.1, strict-config в trusted linked checkout, все шесть специализированных ролей и шесть проектных Skills в initial inventory. Три обычные Local read-only сессии по очереди, один named spawn в каждой, 6/6 skill reads exit 0. Synthetic QA/Reviewer/DevOps и Skills smoke PASS по ожидаемому поведению, 12/12 гипотетических negative решений. Cloud discovery новых ролей не выполнялся. Проверка не доказывает принуждение ACL/лимитов/R12; временный checkout clean и штатно удалён. PR #191/#192 слиты. [AGT-011](AGT-011_RESULT_CONTRACT.md): после PR #193/#194 Git 2.56.0.windows.4, Git LFS 3.8.1; два новых linked worktree от одного pinned base, физически разные корни и index, общий Git metadata. Tabletop 14/14, 2/2 sequential synthetic commit, неизменные main/develop и основной index; локальный bundle и отдельный bare restore дали 2/2 восстановление. Worktree A/B, local refs и evidence сохранены без удаления; AGT-011 принята через PR #195/#196. [AGT-015](AGT-015_RESULT_CONTRACT.md): после PR #197/#198 CLI 0.180.0-alpha.5.1 strict-config, штатный read-only сеанс с двумя одновременно активными named specialist, и отдельный one-off override 1: второй spawn rejected с agent thread limit reached. Exact limit 2 и depth 1 enforcement BLOCKED; вложенный/третий spawn не выполнялся. T11: один новый worktree и 30-byte незакоммиченный fixture, claim frozen/handoff_pending, 3/3 hash совпали, новый read-only receiver принял evidence. Main, архивные A/B сохранены; W/evidence retained, ограниченный результат принят через PR #199/#200. [AGT-016](AGT-016_TASK_CONTRACT.md) подготовлен для фактического независимого Local read-only named A06 review/re-review T09; отдельное назначение и отсутствие участия в авторстве обязательны. Рабочие каталоги и Git metadata не считать ACL, полный Hybrid отдельно.

## 4. Порядок работы и fallback

| Тип | Допустимый маршрут при подтверждённых возможностях |
| --- | --- |
| Docs, review, планирование | Cloud, если назначена; иначе Local по согласованию |
| C# и автоматические тесты | Cloud/CI при подтверждении доступа; текущий fallback — разрешённый CI для проверок, Local при доступном scope |
| Editor/3D | Local с подтверждённой лицензией; иначе BLOCKED. Для автоматических проверок принят CI. Ручная работа в Editor требует подтверждённой лицензии |
| Windows build | По отдельным CR3D-023/026/089 |
| Запрещённые данные | DENY/STOP |
| Отсутствие среды или лимита | STOP/BLOCKED; смена маршрута по решению владельца |

Cloud-среда Crusader3D опубликована и подтверждена новым сеансом; при каждой задаче оператор выбирает сохранённую конфигурацию, проверяет runtime, repository access, pinned SHA и паспорт. Полный Hybrid требует самостоятельных проверок. CI-runner не заменяет Cloud writer/reviewer. Оператор подтверждает новый Handoff и один writer; независимый review и отдельный owner approval обязательны.

Версия документа: v1.14
