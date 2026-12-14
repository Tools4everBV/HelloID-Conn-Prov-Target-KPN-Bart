function Set-KPNBartUserDesktop {
    <#
    .SYNOPSIS
    Set the desktops of a user

    .DESCRIPTION
    Replaces the list of desktops (werkplekprofielen) for the specified user in KPN Bart

    .PARAMETER Identity
    The Identity of the user for whom you want to set the desktops. This is the Identity in Active Directory

    .PARAMETER Desktop
    The desktops to set for the user. The existing list is replaced
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [KPNBartConnectedServices.CommandService.ObjectIdentity]
        $Identity,

        [Parameter(Mandatory)]
        [String[]]
        $Desktop
    )

    try {
        $setDesktopsCommand = [KPNBartConnectedServices.CommandService.SetDesktopsCommand]::new()
        $setDesktopsCommand.ObjectIdentity = $Identity
        $setDesktopsCommand.Desktops = $Desktop
        $null = $Script:CommandService.Execute($setDesktopsCommand)
    } catch {
        $PSCmdlet.ThrowTerminatingError($_)
    }
}
