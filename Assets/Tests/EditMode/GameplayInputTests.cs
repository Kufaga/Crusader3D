using Crusader3D.Input;
using NUnit.Framework;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace Crusader3D.Tests.EditMode
{
    public sealed class GameplayInputTests
    {
        [Test]
        public void RawValuesBecomeTypedAndDiagonalMovementIsClamped()
        {
            var state = GameplayInputState.FromRaw(new Vector2(1f, 1f), new Vector2(640f, 360f),
                1f, 0f, 0.6f, 0.49f, false, true);

            Assert.That(state.Move.magnitude, Is.EqualTo(1f).Within(0.0001f));
            Assert.That(state.AimScreenPosition, Is.EqualTo(new Vector2(640f, 360f)));
            Assert.That(state.Fire, Is.True);
            Assert.That(state.AltAction, Is.False);
            Assert.That(state.Interact, Is.True);
            Assert.That(state.Dodge, Is.False);
            Assert.That(state.WeaponChange, Is.EqualTo(1));
        }

        [Test]
        public void OpposingWeaponSwitchCommandsCancelEachOther()
        {
            var state = GameplayInputState.FromRaw(Vector2.zero, Vector2.zero,
                0f, 0f, 0f, 0f, true, true);
            Assert.That(state.WeaponChange, Is.Zero);
        }

        [Test]
        public void SwitchingMapsDisablesGameplayAndReturnsNeutralState()
        {
            using (var input = new GameplayInput())
            {
                Assert.That(input.GameplayMap.enabled, Is.True);
                input.SetMode(InputMode.UI);
                Assert.That(input.GameplayMap.enabled, Is.False);
                Assert.That(input.UiMap.enabled, Is.True);
                Assert.That(input.ReadGameplay().Move, Is.EqualTo(Vector2.zero));
                Assert.That(input.ReadGameplay().Fire, Is.False);
                input.SetMode(InputMode.Gameplay);
                Assert.That(input.UiMap.enabled, Is.False);
                Assert.That(input.GameplayMap.enabled, Is.True);
            }
        }

        [Test]
        public void KeyboardBindingCanBeOverriddenAndRestored()
        {
            using (var input = new GameplayInput())
            {
                input.RebindKeyboardOrMouse("Dodge", 0, "<Keyboard>/leftShift");
                var json = input.SaveBindingOverrides();
                Assert.That(input.GameplayMap.FindAction("Dodge").bindings[0].effectivePath,
                    Is.EqualTo("<Keyboard>/leftShift"));

                using (var restored = new GameplayInput())
                {
                    restored.LoadBindingOverrides(json);
                    Assert.That(restored.GameplayMap.FindAction("Dodge").bindings[0].effectivePath,
                        Is.EqualTo("<Keyboard>/leftShift"));
                }
            }
        }

        [Test]
        public void InputProbeSceneContainsCameraAndProbe()
        {
            var scene = EditorSceneManager.OpenScene("Assets/Scenes/InputProbe.unity",
                OpenSceneMode.Additive);
            try
            {
                Assert.That(scene.isLoaded, Is.True);
                GameplayInputProbe probe = null;
                Camera camera = null;
                foreach (var root in scene.GetRootGameObjects())
                {
                    probe ??= root.GetComponentInChildren<GameplayInputProbe>();
                    camera ??= root.GetComponentInChildren<Camera>();
                }
                Assert.That(probe, Is.Not.Null);
                Assert.That(camera, Is.Not.Null);
            }
            finally
            {
                EditorSceneManager.CloseScene(scene, true);
            }
        }
    }
}
