# Shared check for the packaging scripts: builds without PowerToysEnableAI (src\NoAI.targets) must not
# ship machine-learning libraries or models. Dot-source this file.
$AiPayloadPatterns = @(
    # Advanced Paste providers
    'OpenAI*.dll', 'LanguageModelProvider*', 'Microsoft.SemanticKernel*', 'Microsoft.Extensions.AI*', 'Microsoft.Extensions.VectorData*',
    'Microsoft.AI.*', 'Azure.AI.*', 'OllamaSharp*', 'System.ClientModel.dll',
    # Windows App SDK components AI, ML and Search
    'Microsoft.Windows.AI.*', 'Microsoft.Windows.Workloads*', 'Microsoft.Windows.Search.*', 'Microsoft.Asg.SemanticIndex*',
    '*.SemanticSearch*', 'Microsoft.Graphics.Imaging.*', 'Microsoft.Graphics.ImagingInternal*', 'NPUDetect*', 'PerceptiveStreaming*',
    'SessionHandleIPCProxyStub*', 'workloads*.json',
    # Runtimes and models
    'onnxruntime*', 'DirectML*', 'Microsoft.ML.*', '*.onnx', '*.onnxe', 'ggml*', '*whisper*'
)

function Test-AiPayloadName([string]$Name)
{
    foreach ($pattern in $AiPayloadPatterns)
    {
        if ($Name -like $pattern) { return $true }
    }

    return $false
}

# Returns one line per AI file, per deps.json entry that names one, and per AI component inside ZoomIt.
function Get-AiPayload([Parameter(Mandatory)][string]$Root)
{
    foreach ($file in Get-ChildItem -LiteralPath $Root -Recurse -File)
    {
        if (Test-AiPayloadName $file.Name) { $file.FullName; continue }
        if ($file.Name -like '*.deps.json')
        {
            $names = [regex]::Matches([IO.File]::ReadAllText($file.FullName), '([^"/\\]+\.(?:dll|exe|winmd))"') |
                ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
            foreach ($name in $names)
            {
                if (Test-AiPayloadName $name) { "$($file.FullName): $name" }
            }
        }
        elseif ($file.Name -eq 'PowerToys.ZoomIt.exe')
        {
            $content = [Text.Encoding]::GetEncoding(28591).GetString([IO.File]::ReadAllBytes($file.FullName)).Replace("`0", '')
            foreach ($marker in @('ggml_', 'whisper_', 'selfie_segmentation', 'conv1_weights'))
            {
                if ($content.IndexOf($marker, [StringComparison]::OrdinalIgnoreCase) -ge 0) { "$($file.FullName): $marker" }
            }
        }
    }
}
