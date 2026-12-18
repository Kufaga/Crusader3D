using System;
using UnityEngine;
using UnityEngine.InputSystem;

namespace Crusader3D.Input
{
    public enum InputMode
    {
        Gameplay,
        UI
    }

    // Gameplay consumes this value object; it never needs to know which device produced it.
    public readonly struct GameplayInputState
    {
        public readonly Vector2 Move;
        public readonly Vector2 AimScreenPosition;
        public readonly bool Fire;
        public readonly bool AltAction;
        public readonly bool Interact;
        public readonly bool Dodge;
        public readonly int WeaponChange;

        private GameplayInputState(Vector2 move, Vector2 aimScreenPosition, bool fire,
            bool altAction, bool interact, bool dodge, int weaponChange)
        {
            Move = move;
            AimScreenPosition = aimScreenPosition;
            Fire = fire;
            AltAction = altAction;
            Interact = interact;
            Dodge = dodge;
            WeaponChange = weaponChange;
        }

        public static GameplayInputState FromRaw(Vector2 move, Vector2 aimScreenPosition,
            float fire, float altAction, float interact, float dodge,
            bool previousWeapon, bool nextWeapon)
        {
            // A 2D composite can exceed unit length when both axes are held.
            return new GameplayInputState(Vector2.ClampMagnitude(move, 1f), aimScreenPosition,
                fire >= 0.5f, altAction >= 0.5f, interact >= 0.5f, dodge >= 0.5f,
                (nextWeapon ? 1 : 0) - (previousWeapon ? 1 : 0));
        }
    }

    /// <summary>Device-independent Input System adapter for the M1 gameplay prototype.</summary>
    public sealed class GameplayInput : IDisposable
    {
        [Serializable]
        private sealed class BindingOverrideRecord
        {
            public string action;
            public int index;
            public string path;
        }

        [Serializable]
        private sealed class BindingOverrides
        {
            public BindingOverrideRecord[] bindings;
        }

        private readonly InputActionAsset asset;
        private readonly InputAction move;
        private readonly InputAction aim;
        private readonly InputAction fire;
        private readonly InputAction altAction;
        private readonly InputAction interact;
        private readonly InputAction dodge;
        private readonly InputAction previousWeapon;
        private readonly InputAction nextWeapon;
        private bool disposed;

        public InputActionMap GameplayMap { get; }
        public InputActionMap UiMap { get; }
        public InputMode Mode { get; private set; }

        public GameplayInput()
        {
            asset = ScriptableObject.CreateInstance<InputActionAsset>();
            GameplayMap = new InputActionMap("Gameplay");
            UiMap = new InputActionMap("UI");
            asset.AddActionMap(GameplayMap);
            asset.AddActionMap(UiMap);

            move = GameplayMap.AddAction("Move", InputActionType.Value);
            move.expectedControlType = "Vector2";
            move.AddCompositeBinding("2DVector")
                .With("Up", "<Keyboard>/w")
                .With("Down", "<Keyboard>/s")
                .With("Left", "<Keyboard>/a")
                .With("Right", "<Keyboard>/d");
            aim = GameplayMap.AddAction("Aim", InputActionType.Value, "<Mouse>/position");
            aim.expectedControlType = "Vector2";
            fire = GameplayMap.AddAction("Fire", InputActionType.Button, "<Mouse>/leftButton");
            altAction = GameplayMap.AddAction("AltAction", InputActionType.Button, "<Mouse>/rightButton");
            interact = GameplayMap.AddAction("Interact", InputActionType.Button, "<Keyboard>/e");
            dodge = GameplayMap.AddAction("Dodge", InputActionType.Button, "<Keyboard>/space");
            previousWeapon = GameplayMap.AddAction("PreviousWeapon", InputActionType.Button, "<Keyboard>/1");
            nextWeapon = GameplayMap.AddAction("NextWeapon", InputActionType.Button, "<Keyboard>/2");
            UiMap.AddAction("Cancel", InputActionType.Button, "<Keyboard>/escape");

            SetMode(InputMode.Gameplay);
        }

        public GameplayInputState ReadGameplay()
        {
            ThrowIfDisposed();
            if (Mode != InputMode.Gameplay)
                return default;

            return GameplayInputState.FromRaw(move.ReadValue<Vector2>(), aim.ReadValue<Vector2>(),
                fire.ReadValue<float>(), altAction.ReadValue<float>(), interact.ReadValue<float>(),
                dodge.ReadValue<float>(), previousWeapon.WasPressedThisFrame(),
                nextWeapon.WasPressedThisFrame());
        }

        public void SetMode(InputMode mode)
        {
            ThrowIfDisposed();
            if (mode != InputMode.Gameplay && mode != InputMode.UI)
                throw new ArgumentOutOfRangeException(nameof(mode));

            // Disabling a map cancels in-progress actions; no stale gameplay value survives.
            GameplayMap.Disable();
            UiMap.Disable();
            Mode = mode;
            (mode == InputMode.Gameplay ? GameplayMap : UiMap).Enable();
        }

        public void RebindKeyboardOrMouse(string actionName, int bindingIndex, string controlPath)
        {
            ThrowIfDisposed();
            if (string.IsNullOrWhiteSpace(controlPath) ||
                (!controlPath.StartsWith("<Keyboard>/", StringComparison.Ordinal) &&
                 !controlPath.StartsWith("<Mouse>/", StringComparison.Ordinal)))
                throw new ArgumentException("Only keyboard or mouse control paths are supported.", nameof(controlPath));

            var action = GameplayMap.FindAction(actionName, throwIfNotFound: true);
            if (bindingIndex < 0 || bindingIndex >= action.bindings.Count ||
                action.bindings[bindingIndex].isComposite)
                throw new ArgumentOutOfRangeException(nameof(bindingIndex));
            action.ApplyBindingOverride(bindingIndex, controlPath);
        }

        public string SaveBindingOverrides()
        {
            ThrowIfDisposed();
            var records = new System.Collections.Generic.List<BindingOverrideRecord>();
            foreach (var action in GameplayMap.actions)
            {
                for (var index = 0; index < action.bindings.Count; index++)
                {
                    var path = action.bindings[index].overridePath;
                    if (!string.IsNullOrEmpty(path))
                        records.Add(new BindingOverrideRecord { action = action.name, index = index, path = path });
                }
            }
            return JsonUtility.ToJson(new BindingOverrides { bindings = records.ToArray() });
        }

        public void LoadBindingOverrides(string json)
        {
            ThrowIfDisposed();
            if (string.IsNullOrWhiteSpace(json))
                throw new ArgumentException("Binding override JSON is required.", nameof(json));
            var saved = JsonUtility.FromJson<BindingOverrides>(json);
            if (saved?.bindings == null)
                throw new ArgumentException("Binding override JSON has no bindings array.", nameof(json));

            foreach (var action in GameplayMap.actions)
                action.RemoveAllBindingOverrides();
            foreach (var record in saved.bindings)
                RebindKeyboardOrMouse(record.action, record.index, record.path);
        }

        public void Dispose()
        {
            if (disposed)
                return;
            GameplayMap.Disable();
            UiMap.Disable();
            if (Application.isPlaying)
                UnityEngine.Object.Destroy(asset);
            else
                UnityEngine.Object.DestroyImmediate(asset);
            disposed = true;
        }

        private void ThrowIfDisposed()
        {
            if (disposed)
                throw new ObjectDisposedException(nameof(GameplayInput));
        }
    }
}
