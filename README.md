# PlasterModuleTemplate

A Plaster template for automating the scaffolding of a new PowerShell module.

I'd like to thank the following community members for the guidance I got from
their work with Plaster:

* David Christian [Working with Plaster](http://overpoweredshell.com/Working-with-Plaster/)
  * Initial `template.psm1`
  * `plasterManifest.xml` items
* Kevin Marquette [Powershell: Let's build the CI/CD pipeline for a new module](https://kevinmarquette.github.io/2017-01-21-powershell-module-continious-delivery-pipeline/?utm_source=blog&utm_medium=blog&utm_content=titlelink)
  * Initial `basicTest.ps1`, `build.Depend.psd1`, `test.Depend.psd1`,
    `build.ps1`, `module.Build.ps1`, `deploy.PSDeploy.ps1`, `Help.Tests.ps1`
* Matthew Bobke who originated the [mcbobke/PlasterModuleTemplate](https://github.com/mcbobke/PlasterModuleTemplate)

## Usage

```powershell
Install-PSResource -Name Plaster
Invoke-Plaster -TemplatePath ./ModuleTemplate -DestinationPath ./MyModule
cd ./MyModule
./build.ps1 -Bootstrap
```

The generated project targets Windows PowerShell 5.1 and PowerShell 7 on
Windows, Linux and macOS. It builds with InvokeBuild, lints with
PSScriptAnalyzer, tests with Pester 5+, publishes with `Publish-PSResource`,
and runs CI on GitHub Actions. See the generated `README.md` for details.

## Change Log

* 0.1.0
  * Breaking: GitHub Actions replaces AppVeyor; `Publish-PSResource`
    (PSResourceGet) replaces PSDeploy; PSDepend and BuildHelpers are no longer
    used; tests use Pester 5 syntax (runs on Pester 5 and 6).
  * Generated modules support Windows PowerShell 5.1 and PowerShell 7 on
    Windows, Linux and macOS; `./build.ps1 -Bootstrap` installs dependencies
    from `requirements.psd1`.
  * Building requires PowerShell 7: `Update-PSModuleManifest` fails on Windows
    PowerShell 5.1 in PSResourceGet 1.3.1. CI builds once with pwsh and tests
    that build on 5.1 and 7. Remove the `AssertBuildEdition` task once
    PSResourceGet fixes the bug.
  * New tasks: `Analyze` (PSScriptAnalyzer with `PSScriptAnalyzerSettings.psd1`),
    `Publish -Repository <name>`, and `PublishModule` (publish an existing
    build); code coverage and NUnit results per edition.
  * Builds a single compiled `.psm1`; `FunctionsToExport` is set from the
    functions declared in `public/` (never `*`).
  * Templated manifest with `CompatiblePSEditions`, `PowerShellVersion`, and
    PowerShell Gallery metadata (tags, project, license and release-notes URLs).
  * New prompts: company name, tags, project URL, minimum PowerShell version,
    and license (MIT or none); validation for module name and version.
  * Example `Get-Example` public and `Get-ExampleHelper` private functions with
    unit tests; help tests cover every exported command and parameter.
  * Adds `.gitignore`, `.gitattributes`, `.editorconfig`, VS Code settings, and
    `CHANGELOG.md` to generated projects.
  * Fixes: build errors were never printed (`$Result` vs `$BuildResult`); the
    same function was scaffolded into both `public` and `private`; the test
    results file name was missing the PowerShell version.
  * Adds `.github/workflows/template-ci.yml`, which scaffolds and builds a module
    from the template on every push.
* 0.0.2
  * Add README instructions for publishing to `PSRepository`, e.g.,
    `LocalRepo1`.
* 0.0.1
  * Add en-US\about.help.txt template file
