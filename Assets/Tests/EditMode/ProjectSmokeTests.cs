using NUnit.Framework;
using UnityEngine;

namespace Crusader3D.Tests.EditMode
{
    public sealed class ProjectSmokeTests
    {
        [Test]
        public void EditorUsesPinnedUnityMinorVersion()
        {
            Assert.That(Application.unityVersion, Does.StartWith("6000.7."));
        }
    }
}
