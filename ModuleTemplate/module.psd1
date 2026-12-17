@{
    RootModule           = '<%= $PLASTER_PARAM_ModuleName %>.psm1'
    ModuleVersion        = '<%= $PLASTER_PARAM_ModuleVersion %>'
    CompatiblePSEditions = @('Desktop', 'Core')
    GUID                 = '<%= $PLASTER_Guid1 %>'
    Author               = '<%= $PLASTER_PARAM_ModuleAuthor %>'
    CompanyName          = '<%= $PLASTER_PARAM_CompanyName %>'
    Copyright            = '(c) <%= $PLASTER_Year %> <%= $PLASTER_PARAM_ModuleAuthor %>. All rights reserved.'
    Description          = '<%= $PLASTER_PARAM_ModuleDesc %>'
    PowerShellVersion    = '<%= $PLASTER_PARAM_MinimumPowerShellVersion %>'

    # The build writes the real export list from the public folder. Never use '*'.
    FunctionsToExport    = @()
    CmdletsToExport      = @()
    VariablesToExport    = @()
    AliasesToExport      = @()

    PrivateData          = @{
        PSData = @{
            Tags         = @(<%= if ($PLASTER_PARAM_ModuleTags.Trim()) { "'" + (($PLASTER_PARAM_ModuleTags.Trim() -split '\s*,\s*') -join "', '") + "'" } %>)
            ProjectUri   = '<%= $PLASTER_PARAM_ProjectUri %>'
<%
    if ($PLASTER_PARAM_License -eq 'MIT') {
        "            LicenseUri   = '$PLASTER_PARAM_ProjectUri/blob/main/LICENSE'"
    }
%>
            ReleaseNotes = '<%= $PLASTER_PARAM_ProjectUri %>/blob/main/CHANGELOG.md'
        }
    }
}
