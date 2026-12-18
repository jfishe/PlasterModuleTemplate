# <%= $PLASTER_PARAM_ModuleName %>

<%= $PLASTER_PARAM_ModuleDesc %>

Author: <%= $PLASTER_PARAM_ModuleAuthor %>

Supports Windows PowerShell <%= $PLASTER_PARAM_MinimumPowerShellVersion %> and PowerShell 7 on
Windows, Linux and macOS.

## Layout

| Path | Purpose |
| --- | --- |
| `<%= $PLASTER_PARAM_ModuleName %>/public` | Exported functions, one per file, named after the function |
| `<%= $PLASTER_PARAM_ModuleName %>/private` | Internal helper functions |
<%
    if ($PLASTER_PARAM_AboutHelp -eq 'Yes') {
        "| ``$PLASTER_PARAM_ModuleName/en-US`` | ``about_`` help topics |"
    }
    if ($PLASTER_PARAM_HelpSource -eq 'Markdown') {
        '| `docs` | Command help in Markdown, compiled to MAML help by the build |'
    }
    elseif ($PLASTER_PARAM_HelpSource -eq 'CommentAndMarkdown') {
        '| `docs` | Command help in Markdown, generated from the comment-based help |'
    }
    # Always emit a row here: an empty block would leave a blank line in the table.
    '| `tests` | Pester tests, run against the built module in `output` |'
%>
| `<%= $PLASTER_PARAM_ModuleName %>.build.ps1` | InvokeBuild tasks |
| `requirements.psd1` | Build dependencies |

## Building

Building requires PowerShell 7 (`pwsh`). The built module still supports
Windows PowerShell <%= $PLASTER_PARAM_MinimumPowerShellVersion %>, and the `Test` and `Analyze` tasks run under either
edition. (The build uses `Update-PSModuleManifest`, which fails on Windows
PowerShell 5.1 in PSResourceGet 1.3.1. The `AssertBuildEdition` task in
`<%= $PLASTER_PARAM_ModuleName %>.build.ps1` enforces this; remove it once PSResourceGet fixes the bug.)

Install the build dependencies listed in `requirements.psd1` once, then build:

```powershell
./build.ps1 -Bootstrap   # first run: install dependencies, then build
./build.ps1              # Clean, Build, Analyze, Test
./build.ps1 -Task Build  # build only, into ./output/<%= $PLASTER_PARAM_ModuleName %>
./build.ps1 -Task Test   # run the Pester tests against the last build
```

To test on Windows PowerShell 5.1, build with `pwsh` and then test with `powershell`:

```powershell
pwsh -Command './build.ps1 -Task Clean, Build'
powershell -Command './build.ps1 -Task Test'
```

The build compiles `public` and `private` into one `.psm1`, sets
`FunctionsToExport` from the functions in `public`, and picks the next version
by comparing the public interface with the latest release in the repository:
removed commands or parameters step Major, new ones step Minor, otherwise Patch.
Before 1.0.0, breaking changes step Minor and everything else steps Patch. A
version in the source manifest that is higher than the release wins.

## Publishing

`./build.ps1 -Task Publish` runs the full pipeline, then publishes with
`Publish-PSResource`. `./build.ps1 -Task PublishModule` publishes the existing
build in `./output` without rebuilding. The API key is read from `$env:PSGALLERY_API_KEY`.

To publish to a local repository instead of the PowerShell Gallery:

```powershell
Register-PSResourceRepository -Name 'LocalRepo1' -Uri 'C:\LocalRepo1' -Trusted
./build.ps1 -Task Publish -Repository 'LocalRepo1'
```

## Continuous integration

`.github/workflows/ci.yml` builds and analyzes the module once with PowerShell 7,
then tests that same build on Windows PowerShell 5.1 and on PowerShell 7 on
Windows, Linux and macOS. Publishing a GitHub release publishes the tested build
to the PowerShell Gallery. Add the API key as the
`PSGALLERY_API_KEY` secret of a `psgallery` environment.

The PowerShell Gallery does not support trusted publishing (OIDC) yet. See
[PowerShell/PowerShellGallery#353](https://github.com/PowerShell/PowerShellGallery/issues/353).
Until it does, limit what the API key can do and who can use it:

* **Scope the key.** On powershellgallery.com, once the first version is
  published, create a key with only the *Push new versions of existing
  packages* scope. Set its glob pattern to the exact module name, give it a
  short expiry, and rotate it.
* **Protect the environment.** In the `psgallery` environment, turn on
  *Required reviewers* and *Prevent self-review*, and limit deployments to
  protected tags such as `v*`. Store the key as an environment secret, not as a
  repository secret.
* **Keep the publish job small.** It only downloads the tested build and runs
  `Publish-PSResource`, with no checkout, no GITHUB_TOKEN permissions and no
  dependency installs. No third-party code runs while the key is set. Keep it
  that way.

Actions are pinned to full commit SHAs, and `.github/dependabot.yml` opens a
weekly pull request that updates them.

## Help

<%
    switch ($PLASTER_PARAM_HelpSource) {
        'Markdown' {
            @'
Command help lives in Markdown in `docs`, one page per public function, in the
[Microsoft.PowerShell.PlatyPS](https://learn.microsoft.com/powershell/utility-modules/platyps/overview)
format. The `BuildHelp` task compiles it into MAML help in the module's
`en-US` folder, and each public function points to that file with a
`# .EXTERNALHELP` comment instead of comment-based help.
`tests/Help.Tests.ps1` checks the built help, so a new parameter or command
without documentation fails the tests.

After adding a command or parameter, run:

```powershell
./build.ps1 -Task UpdateHelp
```

It builds the module, adds the new parameters to the existing pages and
creates pages for new commands. Replace the `{{ Fill ... }}` placeholders,
then commit `docs`. Give each new public function a
`# .EXTERNALHELP <%= $PLASTER_PARAM_ModuleName %>-Help.xml` comment, like `Get-Example`.
'@
        }
        'CommentAndMarkdown' {
            @'
Write comment-based help inside each public function; `tests/Help.Tests.ps1`
checks it. Markdown pages in `docs`, in the
[Microsoft.PowerShell.PlatyPS](https://learn.microsoft.com/powershell/utility-modules/platyps/overview)
format, are generated from it for reading on GitHub or publishing as a site.
Do not edit them: after changing the help, run

```powershell
./build.ps1 -Task UpdateHelp
```

and commit `docs`. CI fails when `docs` does not match the comment-based help.
'@
        }
        default {
            @'
Write comment-based help inside each public function; `tests/Help.Tests.ps1`
checks it. To ship Markdown or external (MAML) help as well, see
[Microsoft.PowerShell.PlatyPS](https://learn.microsoft.com/powershell/utility-modules/platyps/overview).
'@
        }
    }
%>
