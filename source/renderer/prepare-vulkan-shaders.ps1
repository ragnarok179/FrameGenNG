# Both Vulkan kernels are supplied by vulkan-native-fsr-repair.patch.
param([Parameter(Mandatory)][string]$EngineRoot)
$ErrorActionPreference = 'Stop'
$root = Join-Path $EngineRoot 'framegen/ffx'
$dxc = Join-Path $EngineRoot 'shaders/shader_tools/dxc.exe'
function Write-Shader([string]$name) {
    $file = Join-Path $root "$name.hlsl"
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing Vulkan shader: $file" }
    & $dxc -spirv -T cs_6_0 -E CSMain -O3 -HV 2018 -fvk-u-shift 7 0 -Fo "$file.spv" $file
    if ($LASTEXITCODE) { throw "Failed to compile $name" }
    $bytes = [IO.File]::ReadAllBytes("$file.spv")
    $words = [uint32[]]::new($bytes.Length / 4)
    [Buffer]::BlockCopy($bytes,0,$words,0,$bytes.Length)
    $lines = for ($i=0; $i -lt $words.Length; $i+=12) {
        ($words[$i..([Math]::Min($i+11,$words.Length-1))] -join 'u,') + 'u,'
    }
    [IO.File]::WriteAllLines("$file.h", @("static constexpr uint32_t $name[] = {") + $lines + @('};'))
}

Write-Shader BeamSceneVk
Write-Shader BeamMotionVk
