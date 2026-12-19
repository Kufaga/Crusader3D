# Матрица зависимостей CR3D-001–090

Снимок GitHub на 2026-12-19: main `2a3ab57e5b09122809e6f525059a9669646d8404`, develop `5deedd7673224e77e0d40d0c7f0811a6a8bda4b3`. Реальные номера Issues фиксируются только для имеющихся карточек. Состояние «предложена» означает отсутствие Issue; не трактовать как backlog item GitHub.

Связи — finish-to-start по результату и evidence. Milestone gates — отдельное условие, не дублированное искусственными рёбрами; последующие карточки не обходят утверждение M0–M4 и последовательность организационных решений. Для CR3D-002 также сохраняется внешний блокер «утверждение первоначального документа».

| ID | GitHub Issue / статус | M | Epic | Stream | Прямые зависимости |
|---|---|---|---|---|---|
| CR3D-001 | [#2](https://github.com/Kufaga/Crusader3D/issues/2) / closed | M0 | EP-01 | S5 | — |
| CR3D-002 | [#3](https://github.com/Kufaga/Crusader3D/issues/3) / closed | M0 | EP-01 | S5 | CR3D-001 |
| CR3D-003 | [#4](https://github.com/Kufaga/Crusader3D/issues/4) / closed | M0 | EP-01 | S5 | CR3D-001 |
| CR3D-004 | [#5](https://github.com/Kufaga/Crusader3D/issues/5) / open | M0 | EP-01 | S5 | CR3D-003, CR3D-008, CR3D-009 |
| CR3D-005 | [#6](https://github.com/Kufaga/Crusader3D/issues/6) / closed | M0 | EP-01 | S5 | CR3D-001 |
| CR3D-006 | [#7](https://github.com/Kufaga/Crusader3D/issues/7) / closed | M0 | EP-01 | S5 | CR3D-005 |
| CR3D-007 | [#8](https://github.com/Kufaga/Crusader3D/issues/8) / closed | M0 | EP-07 | S2 | CR3D-006 |
| CR3D-008 | [#9](https://github.com/Kufaga/Crusader3D/issues/9) / closed | M0 | EP-01 | S5 | CR3D-001, CR3D-005 |
| CR3D-009 | [#10](https://github.com/Kufaga/Crusader3D/issues/10) / closed | M0 | EP-01 | S5 | CR3D-006, CR3D-008 |
| CR3D-010 | [#11](https://github.com/Kufaga/Crusader3D/issues/11) / closed | M0 | EP-10 | S4 | CR3D-001 |
| CR3D-011 | [#12](https://github.com/Kufaga/Crusader3D/issues/12) / closed | M1 | EP-02 | S1 | CR3D-006, CR3D-010 |
| CR3D-012 | [#13](https://github.com/Kufaga/Crusader3D/issues/13) / open | M1 | EP-02 | S1 | CR3D-011, CR3D-013 |
| CR3D-013 | [#14](https://github.com/Kufaga/Crusader3D/issues/14) / open | M1 | EP-02 | S1 | CR3D-006, CR3D-010, CR3D-011 |
| CR3D-014 | [#15](https://github.com/Kufaga/Crusader3D/issues/15) / open | M1 | EP-02 | S1 | CR3D-006, CR3D-012, CR3D-013 |
| CR3D-015 | [#16](https://github.com/Kufaga/Crusader3D/issues/16) / open | M1 | EP-02 | S1 | CR3D-013, CR3D-014 |
| CR3D-016 | [#17](https://github.com/Kufaga/Crusader3D/issues/17) / open | M1 | EP-02 | S1 | CR3D-013, CR3D-014 |
| CR3D-017 | [#18](https://github.com/Kufaga/Crusader3D/issues/18) / open | M1 | EP-10 | S4 | CR3D-011, CR3D-012, CR3D-013, CR3D-014, CR3D-015, CR3D-016 |
| CR3D-018 | [#19](https://github.com/Kufaga/Crusader3D/issues/19) / open | M2 | EP-09 | S1 | CR3D-015, CR3D-016 |
| CR3D-019 | [#20](https://github.com/Kufaga/Crusader3D/issues/20) / open | M2 | EP-09 | S1 | CR3D-015, CR3D-016, CR3D-018 |
| CR3D-020 | [#21](https://github.com/Kufaga/Crusader3D/issues/21) / open | M2 | EP-09 | S1 | CR3D-014, CR3D-018 |
| CR3D-021 | [#22](https://github.com/Kufaga/Crusader3D/issues/22) / open | M2 | EP-09 | S1 | CR3D-020 |
| CR3D-022 | [#23](https://github.com/Kufaga/Crusader3D/issues/23) / open | M2 | EP-09 | S1 | CR3D-011, CR3D-018 |
| CR3D-023 | [#24](https://github.com/Kufaga/Crusader3D/issues/24) / open | M2 | EP-10 | S4 | CR3D-018, CR3D-019, CR3D-020, CR3D-021, CR3D-022, CR3D-009 |
| CR3D-024 | [#25](https://github.com/Kufaga/Crusader3D/issues/25) / open | M3 | EP-09 | S1 | CR3D-023 |
| CR3D-025 | [#26](https://github.com/Kufaga/Crusader3D/issues/26) / open | M3 | EP-11 | S3 | CR3D-024, CR3D-005 |
| CR3D-026 | [#27](https://github.com/Kufaga/Crusader3D/issues/27) / open | M4 | EP-15 | S4 | CR3D-025 |
| CR3D-027 | предложена | M5 | EP-03 | S2 | CR3D-071 |
| CR3D-028 | предложена | M5 | EP-03 | S2 | CR3D-071, CR3D-088 |
| CR3D-029 | предложена | M5 | EP-03 | S2 | CR3D-028 |
| CR3D-030 | предложена | M5 | EP-03 | S2 | CR3D-028 |
| CR3D-031 | предложена | M5 | EP-03 | S2 | CR3D-028 |
| CR3D-032 | предложена | M5 | EP-03 | S2 | CR3D-031 |
| CR3D-033 | предложена | M5 | EP-03 | S2 | CR3D-031 |
| CR3D-034 | предложена | M5 | EP-03 | S2 | CR3D-028 |
| CR3D-035 | предложена | M5 | EP-03 | S2 | CR3D-033 |
| CR3D-036 | предложена | M5 | EP-03 | S2 | CR3D-071, CR3D-027, CR3D-088 |
| CR3D-037 | предложена | M6 | EP-04 | S2 | CR3D-029, CR3D-073, CR3D-074, CR3D-075 |
| CR3D-038 | предложена | M6 | EP-04 | S2 | CR3D-037 |
| CR3D-039 | предложена | M6 | EP-04 | S2 | CR3D-030, CR3D-037 |
| CR3D-040 | предложена | M6 | EP-04 | S2 | CR3D-030, CR3D-038, CR3D-039 |
| CR3D-041 | предложена | M6 | EP-04 | S2 | CR3D-031, CR3D-032, CR3D-038 |
| CR3D-042 | предложена | M6 | EP-04 | S2 | CR3D-033, CR3D-038 |
| CR3D-043 | предложена | M6 | EP-04 | S2 | CR3D-034, CR3D-038 |
| CR3D-044 | предложена | M6 | EP-04 | S2 | CR3D-035, CR3D-037, CR3D-077 |
| CR3D-045 | предложена | M6 | EP-04 | S2 | CR3D-075, CR3D-037 |
| CR3D-046 | предложена | M6 | EP-04 | S2 | CR3D-038, CR3D-040, CR3D-041, CR3D-042, CR3D-043, CR3D-044, CR3D-045 |
| CR3D-047 | предложена | M6 | EP-04 | S2 | CR3D-045, CR3D-046 |
| CR3D-048 | предложена | M6 | EP-04 | S2 | CR3D-040, CR3D-043, CR3D-046 |
| CR3D-049 | предложена | M6 | EP-04 | S2 | CR3D-047, CR3D-048 |
| CR3D-050 | предложена | M6 | EP-04 | S2 | CR3D-049 |
| CR3D-051 | предложена | M7 | EP-05 | S2 | CR3D-047, CR3D-050, CR3D-076 |
| CR3D-052 | предложена | M7 | EP-05 | S2 | CR3D-051, CR3D-042 |
| CR3D-053 | предложена | M7 | EP-05 | S2 | CR3D-032, CR3D-051 |
| CR3D-054 | предложена | M7 | EP-06 | S2 | CR3D-033, CR3D-045, CR3D-076 |
| CR3D-055 | предложена | M7 | EP-06 | S2 | CR3D-050, CR3D-053, CR3D-054 |
| CR3D-056 | предложена | M7 | EP-06 | S2 | CR3D-055 |
| CR3D-057 | предложена | M7 | EP-06 | S2 | CR3D-056 |
| CR3D-058 | предложена | M7 | EP-06 | S2 | CR3D-057, CR3D-021 |
| CR3D-059 | предложена | M7 | EP-06 | S2 | CR3D-055, CR3D-054, CR3D-022 |
| CR3D-060 | предложена | M7 | EP-06 | S2 | CR3D-055, CR3D-059, CR3D-035 |
| CR3D-061 | предложена | M8 | EP-11 | S3 | CR3D-079, CR3D-054, CR3D-088 |
| CR3D-062 | предложена | M8 | EP-09 | S1 | CR3D-044, CR3D-060, CR3D-024, CR3D-077 |
| CR3D-063 | предложена | M8 | EP-09 | S1 | CR3D-056, CR3D-057, CR3D-058, CR3D-059, CR3D-060, CR3D-061, CR3D-062, CR3D-087 |
| CR3D-064 | предложена | M8 | EP-10 | S4 | CR3D-063, CR3D-078 |
| CR3D-065 | предложена | M9 | EP-12 | S3 | CR3D-064, CR3D-067, CR3D-087 |
| CR3D-066 | предложена | M10 | EP-13 | S3 | CR3D-065, CR3D-087 |
| CR3D-067 | предложена | M8 | EP-10 | S4 | CR3D-064, CR3D-078 |
| CR3D-068 | предложена | M11 | EP-14 | S4 | CR3D-065, CR3D-066 |
| CR3D-069 | предложена | M11 | EP-14 | S4 | CR3D-068, CR3D-078 |
| CR3D-070 | предложена | M12 | EP-15 | S4 | CR3D-068, CR3D-069, CR3D-089, CR3D-090, CR3D-085 |
| CR3D-071 | предложена | M5 | EP-16 | S5 | CR3D-026 |
| CR3D-072 | предложена | M5 | EP-16 | S5 | CR3D-071 |
| CR3D-073 | предложена | M5 | EP-07 | S2 | CR3D-028, CR3D-071 |
| CR3D-074 | предложена | M5 | EP-07 | S2 | CR3D-073 |
| CR3D-075 | предложена | M5 | EP-07 | S2 | CR3D-029, CR3D-030, CR3D-031, CR3D-032, CR3D-033, CR3D-034, CR3D-035, CR3D-073 |
| CR3D-076 | предложена | M5 | EP-07 | S2 | CR3D-075, CR3D-073 |
| CR3D-077 | предложена | M5 | EP-07 | S2 | CR3D-035, CR3D-075 |
| CR3D-078 | предложена | M5 | EP-10 | S4 | CR3D-071, CR3D-036, CR3D-010 |
| CR3D-079 | предложена | M5 | EP-11 | S3 | CR3D-071, CR3D-088 |
| CR3D-080 | предложена | M5 | EP-16 | S5 | CR3D-071, CR3D-072 |
| CR3D-081 | предложена | M5 | EP-17 | S5 | CR3D-072, CR3D-080 |
| CR3D-082 | предложена | M5 | EP-17 | S5 | CR3D-081 |
| CR3D-083 | предложена | M5 | EP-17 | S5 | CR3D-082 |
| CR3D-084 | предложена | M5 | EP-17 | S5 | CR3D-083, CR3D-088 |
| CR3D-085 | предложена | M5 | EP-17 | S5 | CR3D-072, CR3D-078, CR3D-082 |
| CR3D-086 | предложена | M5 | EP-17 | S5 | CR3D-081, CR3D-085 |
| CR3D-087 | предложена | M8 | EP-08 | S3 | CR3D-036, CR3D-078, CR3D-079, CR3D-086 |
| CR3D-088 | предложена | M5 | EP-18 | S5 | CR3D-071 |
| CR3D-089 | предложена | M11 | EP-18 | S5 | CR3D-004, CR3D-023, CR3D-026, CR3D-068 |
| CR3D-090 | предложена | M11 | EP-18 | S5 | CR3D-068, CR3D-089 |

## Проверка графа

- Всего 90 уникальных вершин, 205 прямых рёбер; 26 старых и 64 новых. Нет неизвестных/самозависимых ID, циклов и зависимостей на более поздний Milestone.
- Зависимость не требует, чтобы ID был меньше: например, CR3D-012 ждёт CR3D-013, CR3D-027 ждёт CR3D-071. Нумерация не является порядком исполнения.
- Один допустимый топологический порядок (без дополнительных gate-ограничений): CR3D-001, CR3D-002, CR3D-003, CR3D-005, CR3D-008, CR3D-006, CR3D-009, CR3D-004, CR3D-007, CR3D-010, CR3D-011, CR3D-013, CR3D-012, CR3D-014, CR3D-015, CR3D-016, CR3D-017, CR3D-018, CR3D-019, CR3D-020, CR3D-021, CR3D-022, CR3D-023, CR3D-024, CR3D-025, CR3D-026, CR3D-071, CR3D-027, CR3D-088, CR3D-028, CR3D-029, CR3D-030, CR3D-031, CR3D-032, CR3D-033, CR3D-034, CR3D-035, CR3D-036, CR3D-073, CR3D-074, CR3D-075, CR3D-037, CR3D-038, CR3D-039, CR3D-040, CR3D-041, CR3D-042, CR3D-043, CR3D-077, CR3D-044, CR3D-045, CR3D-046, CR3D-047, CR3D-048, CR3D-049, CR3D-050, CR3D-076, CR3D-051, CR3D-052, CR3D-053, CR3D-054, CR3D-055, CR3D-056, CR3D-057, CR3D-058, CR3D-059, CR3D-060, CR3D-079, CR3D-061, CR3D-062, CR3D-078, CR3D-072, CR3D-080, CR3D-081, CR3D-082, CR3D-085, CR3D-086, CR3D-087, CR3D-063, CR3D-064, CR3D-067, CR3D-065, CR3D-066, CR3D-068, CR3D-069, CR3D-089, CR3D-090, CR3D-070, CR3D-083, CR3D-084.
- Ключевые маршруты: M0 → CR3D-017 → CR3D-023 → CR3D-025 → CR3D-026; CR3D-071 → CR3D-073 → CR3D-075 → CR3D-037/045 → CR3D-050 → CR3D-055–060 → CR3D-063 → CR3D-064/067 → CR3D-065 → CR3D-066 → CR3D-068/069 → CR3D-070. Это примеры связей и gates, а не расчёт календарного critical path; он возможен только после оценок.

## Применение

При изменении критериев или зависимости проводится [change review](CHANGE_MANAGEMENT.md), повторная проверка циклов и связи с этапом. При реальном импорте дополняются ссылки на серверные номера новых Issues, baseline старых ID сохраняется.
