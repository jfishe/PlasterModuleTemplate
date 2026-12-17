function Get-ExampleHelper {
    <#
    .SYNOPSIS
    Formats a greeting. Private: not exported from the module.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(Mandatory)]
        [string]
        $Name
    )

    "Hello, $Name!"
}
