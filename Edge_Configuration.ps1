Import-Module ($Env:SMS_ADMIN_UI_PATH + "\..\ConfigurationManager.psd1") -ErrorAction Stop

$edgePath = @(
'C:\Program Files (x86)\Microsoft\Edge',
'C:\Program Files (x86)\Microsoft\EdgeCore',
'C:\Program Files (x86)\Microsoft\EdgeUpdate',
'C:\Program Files (x86)\Microsoft\EdgeWebView',
'C:\Program Files (x86)\Microsoft\Temp'
)

foreach ($path in $edgePath){
    if (!(Test-Path -Path $path)) {
        Write-Host "Path Does not exist: $path"
    }
}

Try {
    Start-Process -FilePath "C:\Program Files (x86)\Microsoft\EdgeUpdate\MicrosoftEdgeUpdate.exe" `
     -ArgumentList '/silent, /install, appguid={56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}&appname=Microsoft%20Edge&needsadmin=True' `
     -Wait
} Catch {
    Write-Host "Update Failed: $($_.Exception.Message)"
}

$params = @{
    AllowAddressBarDropDown = "NotConfigured" 
    AllowAutoFill = "NotConfigured" 
    AllowCookies = "Allow"
    AllowDeveloperTools = "Allow"
    AllowDoNotTrack = "Allow"
    AllowExtensions = "Allow" 
    AllowPasswordManager = "Allow" 
    AllowPopups = "NotConfigured" 
    AllowSearchSuggestions = "Allow" 
    AllowSmartScreen = "NotConfigured"
    ClearBrowsingDataOnExit = "NotConfigured"
    Description = "Edge" 
    PreventOverrideFiles = "NotConfigured" 
    PreventPromptOverride = "NotConfigured" 
    SendIntranetTrafficToIE = "NotConfigured" 
    SetEdgeBrowserAsDefault = "Configured" 
    SyncFavoritesIEAndEdge = "NotAllow" 
     
}

Set-CMMicrosoftEdgeBrowserProfiles @params


