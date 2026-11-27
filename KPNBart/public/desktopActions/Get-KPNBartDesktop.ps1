function Get-KPNBartDesktop {
    <#
    .SYNOPSIS
    Retrieves the desktops

    .DESCRIPTION
    Retrieves the list of desktops (werkplekprofielen) available in KPN Bart
    #>
    [CmdletBinding()]
    param ()

    try {
        $desktopQuery = [KPNBartConnectedServices.QueryService.DesktopQuery]::new()
        $returnObject = $script:QueryService.Execute($desktopQuery)

        Write-Output $returnObject
    } catch {
        $PSCmdlet.ThrowTerminatingError($_)
    }
}
