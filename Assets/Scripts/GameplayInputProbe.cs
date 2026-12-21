using UnityEngine;

namespace Crusader3D.Input
{
    /// <summary>Manual input check only. No gameplay or original game assets are required.</summary>
    public sealed class GameplayInputProbe : MonoBehaviour
    {
        private const string OverridesKey = "Crusader3D.InputProbe.BindingOverrides";
        private GameplayInput input;
        private GameplayInputState state;
        private string lastWeaponEvent = "none";
        private string message = "Ready";

        private void OnEnable()
        {
            input = new GameplayInput();
            var saved = PlayerPrefs.GetString(OverridesKey, string.Empty);
            if (string.IsNullOrEmpty(saved))
                return;

            try
            {
                input.LoadBindingOverrides(saved);
                message = "Saved bindings loaded";
            }
            catch (System.Exception exception)
            {
                message = "Saved bindings invalid: " + exception.Message;
            }
        }

        private void Update()
        {
            state = input.ReadGameplay();
            if (state.WeaponChange != 0)
                lastWeaponEvent = state.WeaponChange > 0 ? "Next (2)" : "Previous (1)";
        }

        private void OnDisable()
        {
            input?.Dispose();
            input = null;
        }

        private void OnGUI()
        {
            if (input == null)
                return;

            GUILayout.BeginArea(new Rect(20, 20, 600, 450), GUI.skin.box);
            GUILayout.Label("CR3D-011 — Input System manual probe");
            GUILayout.Label("Click Game view once to give it focus. No movement or firing gameplay is present.");
            GUILayout.Label("WASD: Move | mouse: Aim | LMB: Fire | RMB: Alt | E: Interact");
            GUILayout.Label("Space: Dodge | 1: Previous weapon | 2: Next weapon");
            GUILayout.Space(8);

            GUILayout.Label("Active map: " + input.Mode);
            GUILayout.BeginHorizontal();
            if (GUILayout.Button("Gameplay map"))
                input.SetMode(InputMode.Gameplay);
            if (GUILayout.Button("UI map (neutral input)"))
                input.SetMode(InputMode.UI);
            GUILayout.EndHorizontal();

            GUILayout.Label("Move: " + state.Move.ToString("F2"));
            GUILayout.Label("Aim screen position: " + state.AimScreenPosition.ToString("F0"));
            GUILayout.Label("Fire: " + state.Fire + " | Alt: " + state.AltAction);
            GUILayout.Label("Interact: " + state.Interact + " | Dodge: " + state.Dodge);
            GUILayout.Label("Last weapon event: " + lastWeaponEvent);
            GUILayout.Space(8);

            var dodgePath = input.GameplayMap.FindAction("Dodge").bindings[0].effectivePath;
            GUILayout.Label("Dodge binding: " + dodgePath);
            GUILayout.BeginHorizontal();
            if (GUILayout.Button("Bind Dodge to Left Shift"))
                SaveDodgeBinding("<Keyboard>/leftShift");
            if (GUILayout.Button("Reset bindings"))
            {
                input.LoadBindingOverrides("{\"bindings\":[]}");
                PlayerPrefs.DeleteKey(OverridesKey);
                PlayerPrefs.Save();
                message = "Bindings reset";
            }
            GUILayout.EndHorizontal();
            GUILayout.Label("Status: " + message);
            GUILayout.Label("Exit and re-enter Play Mode to verify that the Dodge override persists.");
            GUILayout.EndArea();
        }

        private void SaveDodgeBinding(string path)
        {
            input.RebindKeyboardOrMouse("Dodge", 0, path);
            PlayerPrefs.SetString(OverridesKey, input.SaveBindingOverrides());
            PlayerPrefs.Save();
            message = "Dodge override saved";
        }
    }
}
