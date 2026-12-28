$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$tools = "C:\Users\Richa\.gemini\antigravity\scratch\prism-bastion\tools"
$rdir = "$tools\rattle\rattle-x86_64-windows"
$mirDir = "$tools\rattle_mir"
$yggRt = "$tools\ygg-rattle-wasm\runtime\ygg_runtime.rt"
$wasmOpt = "$tools\binaryen\bin\wasm-opt.exe"

$sw = [System.Diagnostics.Stopwatch]::StartNew()
$commonArgs = @(
  "--library-crates", "core,os,access,heap,global,alloc,std",
  "--interface", "$rdir\std\core.rti", "--codegen-interface", "$rdir\std\core.rtc",
  "--interface", "$rdir\std\os.rti", "--codegen-interface", "$rdir\std\os.rtc",
  "--interface", "$rdir\std\access.rti", "--codegen-interface", "$rdir\std\access.rtc",
  "--interface", "$rdir\std\heap.rti", "--codegen-interface", "$rdir\std\heap.rtc",
  "--interface", "$rdir\std\global.rti", "--codegen-interface", "$rdir\std\global.rtc",
  "--interface", "$rdir\std\alloc.rti", "--codegen-interface", "$rdir\std\alloc.rtc",
  "--interface", "$rdir\std\std.rti", "--codegen-interface", "$rdir\std\std.rtc"
)

if (-not (Test-Path "$mirDir\ygg_runtime.rtm")) {
  & "$rdir\rattle.exe" mir @commonArgs --crate-name ygg_runtime --output "$mirDir\ygg_runtime.rtm" $yggRt
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

& "$rdir\rattle.exe" mir @commonArgs --crate-name rattlegig --output "$here\rattlegig.mir" "$here\src\main.rt"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

node --experimental-strip-types --no-warnings -e "
import { readFileSync, writeFileSync } from 'node:fs';
import { readMir } from 'file:///C:/Users/Richa/.gemini/antigravity/scratch/prism-bastion/tools/ygg-rattle-wasm/src/mir.ts';
import { compile } from 'file:///C:/Users/Richa/.gemini/antigravity/scratch/prism-bastion/tools/ygg-rattle-wasm/src/link.ts';
const mdir = 'C:/Users/Richa/.gemini/antigravity/scratch/prism-bastion/tools/rattle_mir';
const libs = ['core', 'os', 'access', 'heap', 'global', 'alloc', 'std', 'ygg_runtime'];
const mirs = libs.map(l => readMir(readFileSync(mdir + '/' + l + '.rtm')));
mirs.push(readMir(readFileSync('$($here.Replace('\','/'))/rattlegig.mir')));
const out = compile(mirs, { names: false });
if (out.missing.length) console.log('Missing:', out.missing);
writeFileSync('$($here.Replace('\','/'))/docs/rattlegig_raw.wasm', out.bytes);
console.log('ygg-rattle-wasm raw bytes:', out.bytes.length);
"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$rawBytes = (Get-Item "$here\docs\rattlegig_raw.wasm").Length

Copy-Item "$here\docs\rattlegig_raw.wasm" "$here\docs\rattlegig.wasm" -Force
if (Test-Path $wasmOpt) {
  & $wasmOpt -O3 --enable-bulk-memory --enable-bulk-memory-opt --enable-mutable-globals `
    --enable-nontrapping-float-to-int --enable-sign-ext --enable-simd --enable-multivalue `
    "$here\docs\rattlegig_raw.wasm" -o "$here\docs\rattlegig.wasm"
}
$optBytes = (Get-Item "$here\docs\rattlegig.wasm").Length
Remove-Item "$here\docs\rattlegig_raw.wasm", "$here\rattlegig.mir" -Force -ErrorAction SilentlyContinue
$sw.Stop()
Write-Output ("RattleGIG built in {0:N2}s | raw={1} B | opt={2} B" -f $sw.Elapsed.TotalSeconds, $rawBytes, $optBytes)
