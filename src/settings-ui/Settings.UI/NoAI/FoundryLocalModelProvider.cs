// Copyright (c) Microsoft Corporation
// The Microsoft Corporation licenses this file to you under the MIT license.
// See the LICENSE file in the project root for more information.

#if POWERTOYS_NO_AI
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace LanguageModelProvider;

/// <summary>
/// Reports Foundry Local as unavailable in builds without AI libraries.
/// </summary>
public sealed class FoundryLocalModelProvider
{
    public static FoundryLocalModelProvider Instance { get; } = new();

    public Task<bool> IsAvailable() => Task.FromResult(false);

    public Task<IEnumerable<ModelDetails>> GetModelsAsync(CancellationToken cancelationToken = default) => Task.FromResult<IEnumerable<ModelDetails>>([]);
}
#endif
