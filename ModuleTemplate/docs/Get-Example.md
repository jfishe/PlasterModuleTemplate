<%
    # HelpSource Markdown: this page is the source of the help; edit it freely.
    # HelpSource CommentAndMarkdown: this page must match what UpdateHelp generates
    # from the comment-based help in functions/Get-Example.ps1, or the generated
    # project's CI reports stale docs. Regenerate it after changing that help.
    $header = @'
---
document type: cmdlet
external help file: <%= $PLASTER_PARAM_ModuleName %>-Help.xml
HelpUri: ''
Locale: en-US
Module Name: <%= $PLASTER_PARAM_ModuleName %>
ms.date: <%= [datetime]::Now.ToString('MM-dd-yyyy', [cultureinfo]::InvariantCulture) %>
PlatyPS schema version: 2024-05-01
title: Get-Example
---

# Get-Example

## SYNOPSIS

Returns a greeting for each name given.

## SYNTAX

### __AllParameterSets

```
Get-Example [-Name] <string[]> [<CommonParameters>]
```
'@
    $parameters = @'
## PARAMETERS

### -Name

One or more names to greet.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).
'@
    if ($PLASTER_PARAM_HelpSource -eq 'Markdown') {
        $header
        @'

## ALIASES

This cmdlet has no aliases.

## DESCRIPTION

An example public function. Replace it with your own.
It shows the shape a public function should have: an approved verb, a typed and validated parameter that takes pipeline input, an output type, and complete help.

## EXAMPLES

### Example 1: Greet one name

```powershell
Get-Example -Name 'World'
```

Returns 'Hello, World!'.

### Example 2: Greet names from the pipeline

```powershell
'Ada', 'Grace' | Get-Example
```

Returns one greeting for each name on the pipeline.

'@
        $parameters
        @'

## INPUTS

### System.String

You can pipe names, or objects with a Name property, to this function.

## OUTPUTS

### System.String

One greeting for each name.

## NOTES

## RELATED LINKS

- [about_Functions_Advanced](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_functions_advanced)
'@
    }
    else {
        $header
        @'

## ALIASES

This cmdlet has the following aliases,
  {{Insert list of aliases}}

## DESCRIPTION

An example public function.
Replace it with your own.
It shows the shape a public function should have: an approved verb, a typed and validated parameter that takes pipeline input, an output type, and complete help.

## EXAMPLES

### EXAMPLE 1

Get-Example -Name 'World'

Returns 'Hello, World!'.

### EXAMPLE 2

'Ada', 'Grace' | Get-Example

Returns one greeting for each name on the pipeline.

'@
        $parameters
        @'

## INPUTS

### System.String

{{ Fill in the Description }}

### System.String[]

{{ Fill in the Description }}

## OUTPUTS

### System.String

{{ Fill in the Description }}

## NOTES

## RELATED LINKS

- [about_Functions_Advanced]()
'@
    }
%>