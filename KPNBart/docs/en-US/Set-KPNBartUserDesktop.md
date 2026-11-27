---
external help file: KPNBart-help.xml
Module Name: KPNBart
online version:
schema: 2.0.0
---

# Set-KPNBartUserDesktop

## SYNOPSIS
Set the desktops of a user

## SYNTAX

```
Set-KPNBartUserDesktop [-Identity] <ObjectIdentity> [-Desktop] <String[]> [<CommonParameters>]
```

## DESCRIPTION
Replaces the list of desktops (werkplekprofielen) for the specified user in KPN Bart

## EXAMPLES

### Example 1
```powershell
PS C:\> $identity = [KPNBartConnectedServices.CommandService.ObjectIdentity]::new()
PS C:\> $identity.IdentityType = 'GUID'
PS C:\> $identity.Value = '00000000-0000-0000-0000-000000000000'
PS C:\> Set-KPNBartUserDesktop -Identity $identity -Desktop 'Standaard'
```

Replaces the desktops of the user with the desktop `Standaard`.

## PARAMETERS

### -Identity
The Identity of the user for whom you want to set the desktops.
This is the Identity in Active Directory

```yaml
Type: ObjectIdentity
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Desktop
The desktops to set for the user. The existing list is replaced

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
