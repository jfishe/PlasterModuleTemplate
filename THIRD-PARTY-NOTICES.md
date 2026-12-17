# Third-Party Notices

This project includes material from the projects and authors listed below.

## PlasterModuleTemplate by Matthew Bobke

This repository is a fork of Matthew Bobke's PlasterModuleTemplate, formerly
at `https://github.com/mcbobke/PlasterModuleTemplate`. That repository and
account are no longer available. The original work, commits `e14d0cd` through
`85ff3f1` (May 2018 to May 2019), is preserved in this repository's Git history.

The following remain in adapted form:

* The Plaster manifest structure and its core parameters
  (`ModuleTemplate/plasterManifest.xml`).
* The InvokeBuild layout: a bootstrap `build.ps1` that calls a
  `<Module>.build.ps1` task script with Clean, Build and Test tasks.
* Automatic versioning that compares the public interface of the new build
  with the latest published release. The original functions were
  `ReadPreviousRelease` and `GetPublicFunctionInterfaces`. They are now
  `Get-PreviousRelease` and `Get-PublicInterface` in
  `ModuleTemplate/module.Build.ps1`.
* A Pester test that checks the comment-based help of each exported command
  (`ModuleTemplate/tests/Help.Tests.ps1`).

The original work was licensed under the MIT License:

```text
MIT License

Copyright (c) 2018 Matthew Bobke

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Acknowledgements (no code retained)

Earlier versions of this template had files based on the posts below. The
0.1.0 rewrite replaced those files, so this section is an acknowledgement, not
a license notice.

* Kevin Marquette,
  [Powershell: Let's build the CI/CD pipeline for a new module](https://powershellexplained.com/2017-01-21-powershell-module-continious-delivery-pipeline/):
  the build, dependency, deployment and test scripts.
* David Christian,
  [Working with Plaster](https://overpoweredshell.com/Working-with-Plaster/):
  the original `template.psm1` loader and parts of the Plaster manifest.

## Build-time tools

The generated projects download these tools at build time. This repository
does not include or redistribute them, and each is distributed under its own
license.

* [Plaster](https://github.com/PowerShellOrg/Plaster)
* [InvokeBuild](https://github.com/nightroman/Invoke-Build)
* [Pester](https://pester.dev)
* [PSScriptAnalyzer](https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/overview)
* [Microsoft.PowerShell.PSResourceGet](https://learn.microsoft.com/powershell/gallery/powershellget/overview)
