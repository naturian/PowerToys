// Copyright (c) Microsoft Corporation
// The Microsoft Corporation licenses this file to you under the MIT license.
// See the LICENSE file in the project root for more information.

#if POWERTOYS_NO_AI
using System;
using System.Threading;
using System.Threading.Tasks;

using AdvancedPaste.Services.CustomActions;
using Windows.ApplicationModel.DataTransfer;

namespace AdvancedPaste.Services;

/// <summary>
/// Refuses every AI request in builds that contain no AI providers.
/// </summary>
internal sealed class NoAiTransformService : IKernelService, ICustomActionTransformService
{
    public Task<DataPackage> TransformClipboardAsync(string prompt, DataPackageView clipboardData, bool isSavedQuery, CancellationToken cancellationToken, IProgress<double> progress, string providerIdOverride = null)
        => Refuse<DataPackage>(cancellationToken);

    public Task<CustomActionTransformResult> TransformAsync(string prompt, string inputText, byte[] imageBytes, CancellationToken cancellationToken, IProgress<double> progress, string systemPromptOverride = null, string providerIdOverride = null)
        => Refuse<CustomActionTransformResult>(cancellationToken);

    private static Task<T> Refuse<T>(CancellationToken cancellationToken)
        => cancellationToken.IsCancellationRequested
            ? Task.FromCanceled<T>(cancellationToken)
            : Task.FromException<T>(new ProviderPolicyDisabledException());
}
#endif
