#################################################################
# HelloID-Conn-Prov-Target-KPN-BART-RevokePermission-FunctionGroup
# PowerShell V2
#################################################################

# Enable TLS1.2
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12

# Begin
try {
    # Verify if [aRef] has a value
    if ([string]::IsNullOrEmpty($($actionContext.References.Account.id))) {
        throw 'The account reference could not be found'
    }

    Write-Information "Import module $($actionContext.Configuration.ModuleLocation) and initialize KPN WSDL Services"
    Import-Module $actionContext.Configuration.ModuleLocation -Force
    Initialize-KPNBartServiceClients -Username $actionContext.Configuration.UserName -Password $actionContext.Configuration.password -BaseUrl $actionContext.Configuration.BaseUrl

    Write-Information "Verifying if a KPN-BART account for [$($personContext.Person.DisplayName)] exists"
    $correlatedAccount = Get-BartUserByIdentityType -attribute 'Guid' -value $actionContext.References.Account.Id
    if ($correlatedAccount) {
        $action = 'RevokePermission'
        $dryRunMessage = "Revoke KPN-BART permission: [$($actionContext.References.Permission.DisplayName)] will be executed during enforcement"
    } else {
        $action = 'NotFound'
        $dryRunMessage = "KPN-BART account: [$($actionContext.References.Account.Id)] for person: [$($personContext.Person.DisplayName)] could not be found, possibly indicating that it could be deleted, or the account is not correlated. Revoke is skipped"
    }

    # Add a message and the result of each of the validations showing what will happen during enforcement
    if ($actionContext.DryRun -eq $true) {
        Write-Information "[DryRun] $dryRunMessage"
    }

    # Process
    if (-not($actionContext.DryRun -eq $true)) {
        switch ($action) {
            'RevokePermission' {
                $resourceGuid = [guid]::Empty
                if (-not [guid]::TryParse([string]$actionContext.References.Permission.Reference, [ref]$resourceGuid)) {
                    throw 'The function group permission reference does not contain a valid GUID.'
                }
                Write-Information "Revoking KPN-BART permission: [$($actionContext.References.Permission.DisplayName)] - [$resourceGuid]"

                $userIdentity = [KPNBartConnectedServices.CommandService.ObjectIdentity]::new()
                $userIdentity.IdentityType = 'GUID'
                $userIdentity.Value = $actionContext.References.Account.id
            
                $resourceIdentity = [KPNBartConnectedServices.CommandService.ObjectIdentity]::new()
                $resourceIdentity.IdentityType = 'guid'
                $resourceIdentity.Value = $resourceGuid.ToString()
                $ResourceAuthorization = [KPNBartConnectedServices.CommandService.ResourceAuthorizationEnum]::Access

                Set-KPNBartResourceAccess -ResourceAuthorization $ResourceAuthorization -Identity $userIdentity -Add $false -ResourceIdentity $resourceIdentity

                $outputContext.Success = $true
                $outputContext.AuditLogs.Add([PSCustomObject]@{
                        Message = "Revoke permission [$($actionContext.References.Permission.DisplayName)] was successful"
                        IsError = $false
                    })
                break
            }

            'NotFound' {
                $outputContext.Success = $true
                $outputContext.AuditLogs.Add([PSCustomObject]@{
                        Message = $dryRunMessage
                        IsError = $false
                    })
                break
            }
        }
    }
} catch {
    $outputContext.success = $false
    $ex = $PSItem

    # TEMP code
    Write-Warning "$($ex.Exception.message)"
    Write-Warning "$($ex.Exception.InnerException.message)"
    Write-Warning "$($ex.Exception.InnerException.InnerException.message)"

    $auditMessage = "Could not create or correlate KPN-Bart account. Error: $($ex.Exception.Message)"
    Write-Warning "Error at Line '$($ex.InvocationInfo.ScriptLineNumber)': $($ex.InvocationInfo.Line). Error: $($ex.Exception.Message)"

    $outputContext.AuditLogs.Add([PSCustomObject]@{
            Message = $auditMessage
            IsError = $true
        })
}