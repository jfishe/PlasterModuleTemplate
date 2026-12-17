BeforeAll {
    # The build sets MODULE_MANIFEST_PATH; fall back to ./output for direct Invoke-Pester runs.
    $manifestPath = $env:MODULE_MANIFEST_PATH
    if (-not $manifestPath) {
        $manifestPath = (Get-ChildItem -Path "$PSScriptRoot/../../output/*/*.psd1" | Select-Object -First 1).FullName
    }
    $moduleName = [System.IO.Path]::GetFileNameWithoutExtension($manifestPath)
    Import-Module -Name $manifestPath -Force
}

Describe 'Get-Example' {
    It 'greets a name' {
        Get-Example -Name 'World' | Should -Be 'Hello, World!'
    }

    It 'takes names from the pipeline' {
        'Ada', 'Grace' | Get-Example | Should -Be @('Hello, Ada!', 'Hello, Grace!')
    }

    It 'rejects an empty name' {
        { Get-Example -Name '' } | Should -Throw
    }

    It 'uses the private helper' {
        Mock -CommandName 'Get-ExampleHelper' -ModuleName $moduleName -MockWith { 'mocked' }

        Get-Example -Name 'World' | Should -Be 'mocked'
        Should -Invoke -CommandName 'Get-ExampleHelper' -ModuleName $moduleName -Times 1 -Exactly
    }
}

Describe 'Get-ExampleHelper (private)' {
    It 'is not exported' {
        Get-Command -Name 'Get-ExampleHelper' -Module $moduleName -ErrorAction 'Ignore' | Should -BeNullOrEmpty
    }

    It 'formats a greeting' {
        InModuleScope -ModuleName $moduleName {
            Get-ExampleHelper -Name 'World' | Should -Be 'Hello, World!'
        }
    }
}
