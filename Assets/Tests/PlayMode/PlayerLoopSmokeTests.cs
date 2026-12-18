using System.Collections;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.TestTools;

namespace Crusader3D.Tests.PlayMode
{
    public sealed class PlayerLoopSmokeTests
    {
        [UnityTest]
        public IEnumerator PlayerLoopAdvancesAFrame()
        {
            var firstFrame = Time.frameCount;
            yield return null;
            Assert.That(Time.frameCount, Is.GreaterThan(firstFrame));
        }
    }
}
