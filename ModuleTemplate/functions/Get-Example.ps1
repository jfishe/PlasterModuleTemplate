function Get-Example {
<%
    if ($PLASTER_PARAM_HelpSource -eq 'Markdown') {
        "    # .EXTERNALHELP $PLASTER_PARAM_ModuleName-Help.xml"
    }
    else {
        @'
    <#
    .SYNOPSIS
    Returns a greeting for each name given.

    .DESCRIPTION
    An example public function. Replace it with your own.
    It shows the shape a public function should have: an approved verb, a typed and validated parameter that takes pipeline input, an output type, and complete help.

    .PARAMETER Name
    One or more names to greet.

    .INPUTS
    System.String

    .OUTPUTS
    System.String

    .EXAMPLE
    Get-Example -Name 'World'

    Returns 'Hello, World!'.

    .EXAMPLE
    'Ada', 'Grace' | Get-Example

    Returns one greeting for each name on the pipeline.

    .LINK
    about_Functions_Advanced
    #>
'@
    }
%>
    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(Mandatory, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string[]]
        $Name
    )

    process {
        foreach ($item in $Name) {
            Get-ExampleHelper -Name $item
        }
    }
}
