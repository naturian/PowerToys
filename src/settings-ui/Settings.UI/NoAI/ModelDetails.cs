// Copyright (c) Microsoft Corporation
// The Microsoft Corporation licenses this file to you under the MIT license.
// See the LICENSE file in the project root for more information.

#if POWERTOYS_NO_AI
using System.Collections.Generic;

namespace LanguageModelProvider;

/// <summary>
/// The members of the upstream type that the Foundry Local picker binds to.
/// </summary>
public class ModelDetails
{
    public string Name { get; set; } = string.Empty;

    public string Url { get; set; } = string.Empty;

    public string Description { get; set; } = string.Empty;

    public long Size { get; set; }

    public List<HardwareAccelerator> HardwareAccelerators { get; init; } = [];

    public string License { get; set; } = string.Empty;
}
#endif
