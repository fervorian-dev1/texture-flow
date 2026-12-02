param([string]$UnityExe='C:/Program Files/Unity/Hub/Editor/2022.3.22f1/Editor/Unity.exe')
$ErrorActionPreference='Stop'
$testRoot=Join-Path (Split-Path $PSScriptRoot -Parent) 'build/gif-test'
if(-not(Test-Path "$testRoot/Assets/GifTest.unity")){throw 'Run Run-Unity.ps1 first.'}
Copy-Item "$PSScriptRoot/Unity/GifLive.cs" "$testRoot/Assets/TextureFlowTests/Editor/GifLive.cs" -Force
$ready=Join-Path $testRoot 'Library/TextureFlow/live-ready.txt'
$stop=Join-Path $testRoot 'Library/TextureFlow/live-stop.txt'
foreach($file in @($ready,$stop)){if(Test-Path -LiteralPath $file){Remove-Item -LiteralPath $file}}
$log=Join-Path $testRoot 'live-unity.log'
$proc=Start-Process -FilePath $UnityExe -ArgumentList @('-batchmode','-projectPath',('"'+$testRoot+'"'),'-executeMethod','GifLive.Run','-logFile',('"'+$log+'"')) -WindowStyle Hidden -PassThru
try{
 dotnet run --project "$PSScriptRoot/TextureFlow.Gif.Tests.csproj" -c Release -- $testRoot --live
 if($LASTEXITCODE -ne 0){throw "Live apply test failed; inspect $log and live-apply-result.txt"}
}finally{
 New-Item -ItemType Directory -Force (Split-Path $stop -Parent) | Out-Null
 'stop' | Set-Content -LiteralPath $stop
 if(-not $proc.WaitForExit(20000)){Stop-Process -Id $proc.Id}
}
Get-Content "$testRoot/live-apply-result.txt"
