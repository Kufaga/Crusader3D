# Матрица ответственности CR3D-001–090

Основание — [CR3D-081](https://github.com/Kufaga/Crusader3D/issues/70), [утверждённый Task Contract](CR3D-081_TASK_CONTRACT.md), [план AgentWork](../AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md), [CR-2026-002](CR-2026-002_M05_AGENTWORK.md) и [CR-2026-003](CR-2026-003_HYBRID_AGENTWORK.md). База реализации main `308312feab25e53e28c164e1f30fabee9777b828`, develop `26e4e773f97a86c2c7601945a9d775a5c0dc7401`; одинаковый tree `c5f2b4420d7649d9a13c7c8381918e25aa3b5f06`. Документ представлен владельцу на приёмку O-03 (2026-12-24).

## 1. Правила назначения

Одна строка соответствует одной карточке канонической [матрицы зависимостей](DEPENDENCY_MATRIX.md). Stream, Milestone и зависимости сохранены, добавлена одна ответственная функциональная роль. Конкретный исполнитель, сроки и приоритет согласуются при DoR. Исторические закрытые задачи отражены для трассировки без назначения новой работы.

Роли, применённые в матрице, используют существующие IDs плана AgentWork: A01 Coordinator, A02 Architect, A03 Researcher, A04 Developer, A05 QA Engineer, A07 DevOps, A08 Documentation, A09 Level Designer, A10 Asset Developer, A11 Game AI Developer, A12 Security & License Auditor. A06 Code Reviewer осуществляет независимое ревью; ведущая роль карточки не является собственной утверждающей ролью.

При архитектурных и исследовательских работах роль определяется типом результата, при реализации — предметной компетенцией. Например CR3D-007 ведёт A02, CR3D-027/028 — A03, CR3D-020/021 — A11, CR3D-088 — A12. S3 сохраняет плановое распределение с A09/A10, A05 консультирует по проверке качества. При проверке ресурсов в CR3D-050 A04 отвечает за качество результата инструментальной команды; независимое QA остаётся отдельной проверкой.

## 2. Полное распределение

Входные зависимости приведены короткими числовыми окончаниями существующих CR3D-ID; например 006 означает CR3D-006. Каждый результат описывает передаваемый артефакт, конкретные критерии находятся в связанной Issue и Backlog. Для CR3D-002 дополнительно сохраняется историческое внешнее условие утверждения документа согласно канонической матрице.

| ID / Issue | Stream | Ответственная роль | M | Результат | Прямые входы (CR3D) |
| --- | --- | --- | --- | --- | --- |
| [CR3D-001](https://github.com/Kufaga/Crusader3D/issues/2) | S5 | A08 | M0 | Принятый комплект 14 документов и индекс | — |
| [CR3D-002](https://github.com/Kufaga/Crusader3D/issues/3) | S5 | A01 | M0 | Импортированный Backlog 26 исторических карточек и связи | 001 |
| [CR3D-003](https://github.com/Kufaga/Crusader3D/issues/4) | S5 | A07 | M0 | Правила ветвления, PR и review | 001 |
| [CR3D-004](https://github.com/Kufaga/Crusader3D/issues/5) | S5 | A07 | M0 | Подтверждённые rulesets и отрицательный тест прямого push | 003, 008, 009 |
| [CR3D-005](https://github.com/Kufaga/Crusader3D/issues/6) | S5 | A07 | M0 | Ignore, LFS, IP policy и реестр происхождения | 001 |
| [CR3D-006](https://github.com/Kufaga/Crusader3D/issues/7) | S5 | A07 | M0 | Unity 6 URP-проект с закреплёнными пакетами | 005 |
| [CR3D-007](https://github.com/Kufaga/Crusader3D/issues/8) | S2 | A02 | M0 | Принятый ADR по .NET solution | 006 |
| [CR3D-008](https://github.com/Kufaga/Crusader3D/issues/9) | S5 | A07 | M0 | Documentation CI и repository guard | 001, 005 |
| [CR3D-009](https://github.com/Kufaga/Crusader3D/issues/10) | S5 | A07 | M0 | Применимые EditMode/PlayMode CI и результаты | 006, 008 |
| [CR3D-010](https://github.com/Kufaga/Crusader3D/issues/11) | S4 | A05 | M0 | Принятые измеримые референсные показатели | 001 |
| [CR3D-011](https://github.com/Kufaga/Crusader3D/issues/12) | S1 | A04 | M1 | Переназначаемый слой gameplay-ввода | 006, 010 |
| [CR3D-012](https://github.com/Kufaga/Crusader3D/issues/13) | S1 | A04 | M1 | Движение относительно камеры с проверками | 011, 013 |
| [CR3D-013](https://github.com/Kufaga/Crusader3D/issues/14) | S1 | A04 | M1 | Изометрическая камера и world aim с проверками | 006, 010, 011 |
| [CR3D-014](https://github.com/Kufaga/Crusader3D/issues/15) | S1 | A04 | M1 | Тестовая арена для движения, камеры и оружия | 006, 012, 013 |
| [CR3D-015](https://github.com/Kufaga/Crusader3D/issues/16) | S1 | A04 | M1 | Hitscan-оружие с проверкой попаданий | 013, 014 |
| [CR3D-016](https://github.com/Kufaga/Crusader3D/issues/17) | S1 | A04 | M1 | Projectile-оружие с проверкой траектории | 013, 014 |
| [CR3D-017](https://github.com/Kufaga/Crusader3D/issues/18) | S4 | A05 | M1 | Протокол цепочки input → movement/camera → aim → weapons | 011, 012, 013, 014, 015, 016 |
| [CR3D-018](https://github.com/Kufaga/Crusader3D/issues/19) | S1 | A04 | M2 | Модель здоровья, урона и смерти с тестами | 015, 016 |
| [CR3D-019](https://github.com/Kufaga/Crusader3D/issues/20) | S1 | A04 | M2 | Data-driven конфигурации оружия и тесты | 015, 016, 018 |
| [CR3D-020](https://github.com/Kufaga/Crusader3D/issues/21) | S1 | A11 | M2 | Первый противник с наблюдаемым FSM | 014, 018 |
| [CR3D-021](https://github.com/Kufaga/Crusader3D/issues/22) | S1 | A11 | M2 | Второй тип AI и проверяемая навигация | 020 |
| [CR3D-022](https://github.com/Kufaga/Crusader3D/issues/23) | S1 | A04 | M2 | Общий interaction contract и проверяемые объекты | 011, 018 |
| [CR3D-023](https://github.com/Kufaga/Crusader3D/issues/24) | S4 | A05 | M2 | Повторяемая боевая встреча, Windows build и smoke evidence | 018, 019, 020, 021, 022, 009 |
| [CR3D-024](https://github.com/Kufaga/Crusader3D/issues/25) | S1 | A04 | M3 | Сквозной путь menu → mission → results | 023 |
| [CR3D-025](https://github.com/Kufaga/Crusader3D/issues/26) | S3 | A09 | M3 | Checkpoint, settings и разрешённый audiovisual pass | 024, 005 |
| [CR3D-026](https://github.com/Kufaga/Crusader3D/issues/27) | S4 | A05 | M4 | Аудит готовности Alpha и решение по следующему Backlog | 025 |
| [CR3D-027](https://github.com/Kufaga/Crusader3D/issues/56) | S2 | A03 | M5 | Сводная записка по динамике управления, камеры и боя в жанре. | 071 |
| [CR3D-028](https://github.com/Kufaga/Crusader3D/issues/57) | S2 | A03 | M5 | Сравнение публично описанных архитектур редакторов и импорта. | 071, 088 |
| [CR3D-029](https://github.com/Kufaga/Crusader3D/issues/62) | S2 | A02 | M5 | Спецификация версии собственного контейнера. | 028 |
| [CR3D-030](https://github.com/Kufaga/Crusader3D/issues/63) | S2 | A02 | M5 | Схема собственных текстур и палитр. | 028 |
| [CR3D-031](https://github.com/Kufaga/Crusader3D/issues/61) | S2 | A02 | M5 | Версионированное представление новых уровней. | 028 |
| [CR3D-032](https://github.com/Kufaga/Crusader3D/issues/67) | S2 | A02 | M5 | Документ преобразований координат. | 031 |
| [CR3D-033](https://github.com/Kufaga/Crusader3D/issues/65) | S2 | A02 | M5 | Схема объектов собственных уровней. | 031 |
| [CR3D-034](https://github.com/Kufaga/Crusader3D/issues/64) | S2 | A02 | M5 | Контракт для разрешённых WAV и метаданных. | 028 |
| [CR3D-035](https://github.com/Kufaga/Crusader3D/issues/69) | S2 | A02 | M5 | Описание событий новых миссий. | 033 |
| [CR3D-036](https://github.com/Kufaga/Crusader3D/issues/59) | S2 | A02 | M5 | Матрица целей, темпа, сложности и разнообразия. | 071, 027, 088 |
| [CR3D-037](https://github.com/Kufaga/Crusader3D/issues/78) | S2 | A04 | M6 | Библиотека чтения собственного тестового формата. | 029, 073, 074, 075 |
| [CR3D-038](https://github.com/Kufaga/Crusader3D/issues/82) | S2 | A04 | M6 | Чтение индекса и разрешённых записей. | 037 |
| [CR3D-039](https://github.com/Kufaga/Crusader3D/issues/84) | S2 | A04 | M6 | Преобразование индексированных собственных изображений. | 030, 037 |
| [CR3D-040](https://github.com/Kufaga/Crusader3D/issues/87) | S2 | A04 | M6 | Декодирование разрешённой графики. | 030, 038, 039 |
| [CR3D-041](https://github.com/Kufaga/Crusader3D/issues/85) | S2 | A04 | M6 | Загрузка собственных карт в память. | 031, 032, 038 |
| [CR3D-042](https://github.com/Kufaga/Crusader3D/issues/88) | S2 | A04 | M6 | Загрузка списка объектов и свойств. | 033, 038 |
| [CR3D-043](https://github.com/Kufaga/Crusader3D/issues/86) | S2 | A04 | M6 | Чтение звуковых метаданных и разрешённого PCM. | 034, 038 |
| [CR3D-044](https://github.com/Kufaga/Crusader3D/issues/83) | S2 | A04 | M6 | Парсер декларативных событий новой игры. | 035, 037, 077 |
| [CR3D-045](https://github.com/Kufaga/Crusader3D/issues/81) | S2 | A04 | M6 | Независимые DTO и валидатор версий. | 075, 037 |
| [CR3D-046](https://github.com/Kufaga/Crusader3D/issues/91) | S2 | A04 | M6 | Автономный инструмент импорта собственных данных. | 038, 040, 041, 042, 043, 044, 045 |
| [CR3D-047](https://github.com/Kufaga/Crusader3D/issues/93) | S2 | A04 | M6 | Версионированные JSON-манифесты. | 045, 046 |
| [CR3D-048](https://github.com/Kufaga/Crusader3D/issues/94) | S2 | A04 | M6 | Экспорт PNG/WAV с метаданными. | 040, 043, 046 |
| [CR3D-049](https://github.com/Kufaga/Crusader3D/issues/95) | S2 | A04 | M6 | Воспроизводимый batch import. | 047, 048 |
| [CR3D-050](https://github.com/Kufaga/Crusader3D/issues/96) | S2 | A04 | M6 | Отчёт о стабильности конвертера. | 049 |
| [CR3D-051](https://github.com/Kufaga/Crusader3D/issues/97) | S2 | A04 | M7 | Просмотр собственной карты по JSON. | 047, 050, 076 |
| [CR3D-052](https://github.com/Kufaga/Crusader3D/issues/99) | S2 | A04 | M7 | Инспектор объектов уровня. | 051, 042 |
| [CR3D-053](https://github.com/Kufaga/Crusader3D/issues/98) | S2 | A04 | M7 | Единый сервис пространства. | 032, 051 |
| [CR3D-054](https://github.com/Kufaga/Crusader3D/issues/90) | S2 | A04 | M7 | Версионированная связь типа и разрешённого prefab. | 033, 045, 076 |
| [CR3D-055](https://github.com/Kufaga/Crusader3D/issues/100) | S2 | A04 | M7 | Unity Editor tool с dry run. | 050, 053, 054 |
| [CR3D-056](https://github.com/Kufaga/Crusader3D/issues/102) | S2 | A04 | M7 | Геометрия пола, стен и перепадов высоты. | 055 |
| [CR3D-057](https://github.com/Kufaga/Crusader3D/issues/104) | S2 | A04 | M7 | Согласованные colliders. | 056 |
| [CR3D-058](https://github.com/Kufaga/Crusader3D/issues/105) | S2 | A04 | M7 | Проверяемая NavMesh. | 057, 021 |
| [CR3D-059](https://github.com/Kufaga/Crusader3D/issues/101) | S2 | A04 | M7 | Сопоставление дверей, терминалов и собственных объектов. | 055, 054, 022 |
| [CR3D-060](https://github.com/Kufaga/Crusader3D/issues/103) | S2 | A04 | M7 | Сценарные триггеры с устойчивыми ID. | 055, 059, 035 |
| [CR3D-061](https://github.com/Kufaga/Crusader3D/issues/92) | S3 | A10 | M8 | Модульные модели, материалы и звук для новых уровней. | 079, 054, 088 |
| [CR3D-062](https://github.com/Kufaga/Crusader3D/issues/106) | S1 | A04 | M8 | Исполнение декларативных условий и действий. | 044, 060, 024, 077 |
| [CR3D-063](https://github.com/Kufaga/Crusader3D/issues/107) | S1 | A04 | M8 | Оригинальный уровень от старта до завершения. | 056, 057, 058, 059, 060, 061, 062, 087 |
| [CR3D-064](https://github.com/Kufaga/Crusader3D/issues/108) | S4 | A05 | M8 | Отчёт о качестве пилота и инструментария. | 063, 078 |
| [CR3D-065](https://github.com/Kufaga/Crusader3D/issues/110) | S3 | A09 | M9 | Комплект оригинальных миссий кампании A. | 064, 067, 087 |
| [CR3D-066](https://github.com/Kufaga/Crusader3D/issues/111) | S3 | A09 | M10 | Комплект отличающихся оригинальных миссий кампании B. | 065, 087 |
| [CR3D-067](https://github.com/Kufaga/Crusader3D/issues/109) | S4 | A05 | M8 | Сводный протокол испытаний управления, боёв и UX. | 064, 078 |
| [CR3D-068](https://github.com/Kufaga/Crusader3D/issues/112) | S4 | A05 | M11 | Регрессионная матрица игровых путей. | 065, 066 |
| [CR3D-069](https://github.com/Kufaga/Crusader3D/issues/114) | S4 | A05 | M11 | Оптимизированная проверенная Windows-сборка. | 068, 078 |
| [CR3D-070](https://github.com/Kufaga/Crusader3D/issues/116) | S4 | A07 | M12 | Проверяемый release candidate и решение владельца. | 068, 069, 089, 090, 085 |
| [CR3D-071](https://github.com/Kufaga/Crusader3D/issues/53) | S5 | A01 | M5 | Предложение обновления Product Vision и Scope. | 001 |
| [CR3D-072](https://github.com/Kufaga/Crusader3D/issues/54) | S5 | A01 | M5 | Отдельный проект Roadmap за пределы Alpha. | 071 |
| [CR3D-073](https://github.com/Kufaga/Crusader3D/issues/68) | S2 | A02 | M5 | ADR границ reader, модели, CLI и Editor. | 028, 071 |
| [CR3D-074](https://github.com/Kufaga/Crusader3D/issues/71) | S2 | A02 | M5 | ADR о внешнем SDK и границе Unity. | 073 |
| [CR3D-075](https://github.com/Kufaga/Crusader3D/issues/72) | S2 | A02 | M5 | Схемы и migration policy. | 029, 030, 031, 032, 033, 034, 035, 073 |
| [CR3D-076](https://github.com/Kufaga/Crusader3D/issues/76) | S2 | A02 | M5 | ADR жизненного цикла Unity Editor importer. | 075, 073 |
| [CR3D-077](https://github.com/Kufaga/Crusader3D/issues/77) | S2 | A02 | M5 | ADR событий и состояний миссий. | 035, 075 |
| [CR3D-078](https://github.com/Kufaga/Crusader3D/issues/66) | S4 | A05 | M5 | Измеримые критерии уровней и кампаний. | 071, 036, 010 |
| [CR3D-079](https://github.com/Kufaga/Crusader3D/issues/58) | S3 | A10 | M5 | Art guide самостоятельного визуального стиля. | 071, 088 |
| [CR3D-080](https://github.com/Kufaga/Crusader3D/issues/60) | S5 | A01 | M5 | Рабочие правила требований и scope changes. | 071, 072 |
| [CR3D-081](https://github.com/Kufaga/Crusader3D/issues/70) | S5 | A01 | M5 | Распределение задач и ответственности по пяти потокам. | 072, 080 |
| [CR3D-082](https://github.com/Kufaga/Crusader3D/issues/73) | S5 | A01 | M5 | Матрица RACI и разрешений. | 081 |
| [CR3D-083](https://github.com/Kufaga/Crusader3D/issues/74) | S5 | A01 | M5 | Workflow параллельной работы и handoff. | 082 |
| [CR3D-084](https://github.com/Kufaga/Crusader3D/issues/80) | S5 | A08 | M5 | Репозиторные инструкции на основе утверждённых правил. | 083, 088 |
| [CR3D-085](https://github.com/Kufaga/Crusader3D/issues/75) | S5 | A01 | M5 | Gate checklist и журнал решений. | 072, 078, 082 |
| [CR3D-086](https://github.com/Kufaga/Crusader3D/issues/79) | S5 | A01 | M5 | Оценки, риски и план мощности команды. | 081, 085 |
| [CR3D-087](https://github.com/Kufaga/Crusader3D/issues/89) | S3 | A09 | M8 | Брифы новых миссий A/B и план производства. | 036, 078, 079, 086 |
| [CR3D-088](https://github.com/Kufaga/Crusader3D/issues/55) | S5 | A12 | M5 | Актуализированная политика и реестр источников. | 071 |
| [CR3D-089](https://github.com/Kufaga/Crusader3D/issues/113) | S5 | A07 | M11 | Актуальное доказательство build, CI и protection. | 004, 023, 026, 068 |
| [CR3D-090](https://github.com/Kufaga/Crusader3D/issues/115) | S5 | A01 | M11 | Реестр долга и решения по устаревшим PR. | 068, 089 |

## 3. Контроль полноты

| Stream | Количество ID |
| --- | ---: |
| S1 | 14 |
| S2 | 40 |
| S3 | 6 |
| S4 | 10 |
| S5 | 20 |
| Всего | 90 |

Количество уникальных ID — 90, ведущих потоков на карточку — 1, ответственных ролей на карточку — 1, прямых входов — 205. Все связи между различными потоками перечислены в [межпоточном handoff](CROSS_STREAM_HANDOFF.md).

Версия документа: v1.0.
