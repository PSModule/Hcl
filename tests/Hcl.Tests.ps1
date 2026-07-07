#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '6.0.0'; MaximumVersion = '6.*'; GUID = 'a699dea5-2c73-4616-a270-1f7abb777e71' }

[Diagnostics.CodeAnalysis.SuppressMessageAttribute(
    'PSReviewUnusedParameter', '',
    Justification = 'Required for Pester tests'
)]
[Diagnostics.CodeAnalysis.SuppressMessageAttribute(
    'PSUseDeclaredVarsMoreThanAssignments', '',
    Justification = 'Required for Pester tests'
)]
[CmdletBinding()]
param()

Describe 'Module' {
    It 'Function: ConvertFrom-Hcl - Throws NotImplementedException' {
        { ConvertFrom-Hcl -InputObject 'locals { }' } | Should -Throw
    }
    It 'Function: ConvertTo-Hcl - Throws NotImplementedException' {
        { ConvertTo-Hcl -InputObject @{} } | Should -Throw
    }
}
