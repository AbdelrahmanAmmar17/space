$ErrorActionPreference = 'Stop'
$path = Join-Path $PSScriptRoot 'android\app\src\main\AndroidManifest.xml'
$xml = [IO.File]::ReadAllText($path)
if ($xml -notmatch 'usesCleartextTraffic') {
    $xml = $xml.Replace('<application', '<application android:usesCleartextTraffic="true"')
}
if ($xml -notmatch 'android\.permission\.INTERNET') {
    $xml = $xml.Replace('<application', "<uses-permission android:name=`"android.permission.INTERNET`"/>`r`n    <application")
}
[IO.File]::WriteAllText($path, $xml)
