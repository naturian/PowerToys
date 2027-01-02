// Copyright (c) Microsoft Corporation
// The Microsoft Corporation licenses this file to you under the MIT license.
// See the LICENSE file in the project root for more information.

#if POWERTOYS_NO_AI
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

using AdvancedPaste.Helpers;
using AdvancedPaste.Services;
using AdvancedPaste.Services.CustomActions;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.VisualStudio.TestTools.UnitTesting;

namespace AdvancedPaste.UnitTests.ServicesTests;

[TestClass]
public sealed class NoAiTransformServiceTests
{
    private static readonly string[] AiAssemblyPrefixes = ["OpenAI", "Microsoft.SemanticKernel", "Microsoft.Extensions.AI", "Microsoft.Windows.AI", "LanguageModelProvider"];

    [TestMethod]
    public async Task Engine_RefusesAiRequests()
    {
        var services = new ServiceCollection().AddAdvancedPasteEngine(watchSettings: false);
        Assert.AreEqual(typeof(NoAiTransformService), services.Single(service => service.ServiceType == typeof(ICustomActionTransformService)).ImplementationType);
        Assert.AreEqual(typeof(NoAiTransformService), services.Single(service => service.ServiceType == typeof(IKernelService)).ImplementationType);

        var service = new NoAiTransformService();
        await Assert.ThrowsExceptionAsync<ProviderPolicyDisabledException>(() =>
            service.TransformAsync("prompt", "input", null, CancellationToken.None, null));
        await Assert.ThrowsExceptionAsync<ProviderPolicyDisabledException>(() =>
            service.TransformClipboardAsync("prompt", DataPackageHelpers.CreateFromText("input").GetView(), false, CancellationToken.None, null));
    }

    [TestMethod]
    public async Task CancelledRequest_ReportsCancellation()
    {
        var service = new NoAiTransformService();

        await Assert.ThrowsExceptionAsync<TaskCanceledException>(() =>
            service.TransformAsync("prompt", "input", null, new CancellationToken(canceled: true), null));
    }

    [TestMethod]
    public void Engine_ReferencesNoAiLibrary()
    {
        var references = typeof(NoAiTransformService).Assembly.GetReferencedAssemblies().Select(reference => reference.Name);

        Assert.IsFalse(references.Any(name => AiAssemblyPrefixes.Any(prefix => name.StartsWith(prefix, StringComparison.OrdinalIgnoreCase))));
    }
}
#endif
