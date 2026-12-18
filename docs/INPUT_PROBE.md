# CR3D-011 — ручная проверка слоя ввода

Сцена `Assets/Scenes/InputProbe.unity` служит только для проверки Unity Input System в Editor. Она не добавлена в build settings, не содержит геймплея и не измеряет FPS или input latency.

1. Откройте ветку PR #50 в Unity 6000.7.0f1, затем сцену `Assets/Scenes/InputProbe.unity`.
2. Включите Play Mode и один раз щёлкните внутри Game view, чтобы окно получило фокус. На тёмном фоне должна появиться панель **CR3D-011 — Input System manual probe**.
3. Нажмите WASD: `Move` меняется по двум осям и возвращается к `(0, 0)` после отпускания. Двигайте мышь: меняется `Aim screen position`. Удерживайте LMB/RMB, E и Space: соответственно меняются `Fire`, `Alt`, `Interact`, `Dodge` и возвращаются в `False` после отпускания. Клавиши 1 и 2 обновляют `Last weapon event`.
4. Удерживая W, нажмите **UI map (neutral input)**: `Active map` становится `UI`, а все gameplay-поля — нейтральными. Отпустите W, нажмите **Gameplay map**: `Move` остаётся `(0, 0)`; залипшего действия нет.
5. Нажмите **Bind Dodge to Left Shift**. Проверьте строку `Dodge binding` и работу Left Shift. Остановите Play Mode и запустите снова: строка и действие должны сохраниться. Нажмите **Reset bindings** и проверьте возврат к Space, в том числе после повторного запуска.

Если индикатор не меняется, проверьте фокус Game view и отсутствие ошибок в Unity Console. Зафиксируйте версию Editor, ОС, результат каждого пункта и ссылку на коммит PR в [CR3D-011](https://github.com/Kufaga/Crusader3D/issues/12). Результат ручной проверки не заменяется автоматическими тестами и пока не заявлен как пройденный.
