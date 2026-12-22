# Crusader3D M0.5 - read-only Git inventory; PowerShell 5.1 / 7.
# Version: v1.0
# No repository repair, checkout, fetch, push, deletion, or backup operations.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string[]]$Root,
    [ValidateRange(0, 20)]
    [int]$MaxDepth = 5,
    [ValidateRange(1, 100000)]
    [int]$MaxDirectories = 15000,
    [ValidatePattern('^[0-9a-fA-F]{40}$')]
    [string]$ReferenceMain = '4f1d8a9bf8324ed75488e08950cd5c6b4faabe7b',
    [string]$OutputDirectory,
    [switch]$IncludeUnverified
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$version = 'v1.0'
$gitExe = (Get-Command git -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$roots = @($Root | ForEach-Object {
    $item = Get-Item -LiteralPath $_ -Force
    if (-not $item.PSIsContainer -or $item.PSProvider.Name -ne 'FileSystem') {
        throw "Root must be a filesystem directory: $_"
    }
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Root must not be a junction or symbolic link: $_"
    }
    $item.FullName
} | Sort-Object -Unique)
if (-not $OutputDirectory) {
    $local = [Environment]::GetFolderPath('LocalApplicationData')
    if (-not $local) { $local = [IO.Path]::GetTempPath() }
    $OutputDirectory = Join-Path (Join-Path $local 'Crusader3D/Diagnostics') (
        (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
}
$out = [IO.Path]::GetFullPath($OutputDirectory)
function Test-Within([string]$Path, [string]$Parent) {
    $p = $Parent.TrimEnd([char[]]@('/', '\'))
    return $Path.Equals($p, [StringComparison]::OrdinalIgnoreCase) -or
        $Path.StartsWith($p + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)
}
foreach ($r in $roots) {
    if (Test-Within $out $r) { throw 'OutputDirectory must be outside every scanned root.' }
}
if (Test-Path -LiteralPath $out) { throw 'OutputDirectory must be new; existing reports are never overwritten.' }
# Reject writes inside any Git worktree or through a junction/symlink.
$ancestor = [IO.DirectoryInfo]::new($out)
while ($null -ne $ancestor) {
    if ($ancestor.Exists) {
        if ($ancestor.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw 'OutputDirectory must not traverse a symbolic link or junction.'
        }
        if (Test-Path -LiteralPath (Join-Path $ancestor.FullName '.git')) {
            throw 'OutputDirectory must be outside Git repositories.'
        }
        if ((Test-Path -LiteralPath (Join-Path $ancestor.FullName 'HEAD') -PathType Leaf) -and
            (Test-Path -LiteralPath (Join-Path $ancestor.FullName 'objects') -PathType Container)) {
            throw 'OutputDirectory must be outside bare Git repositories.'
        }
    }
    $ancestor = $ancestor.Parent
}
# Prevent ambient repo/config selection and native Git tracing into external files.
$unsafeEnv = @(Get-ChildItem Env: | Where-Object {
    $_.Name -match '^GIT_(DIR|WORK_TREE|COMMON_DIR|INDEX_FILE|OBJECT_DIRECTORY|ALTERNATE_OBJECT_DIRECTORIES|CONFIG|CONFIG_COUNT|CONFIG_PARAMETERS|CONFIG_KEY_.*|CONFIG_VALUE_.*|TRACE.*)$'
})
if ($unsafeEnv.Count -gt 0) {
    throw 'Run in a normal PowerShell session without Git repository overrides or Git tracing variables.'
}
$environment = @{
    GIT_OPTIONAL_LOCKS = '0'
    GIT_TERMINAL_PROMPT = '0'
    GIT_NO_LAZY_FETCH = '1'
    GIT_ALLOW_PROTOCOL = 'crusader3d-inventory-no-protocol'
    GIT_LFS_SKIP_SMUDGE = '1'
}
$saved = @{}
foreach ($key in $environment.Keys) {
    $saved[$key] = [Environment]::GetEnvironmentVariable($key, 'Process')
}
# Native stderr is captured separately from the exit status (works in PS 5.1 and 7).
function Invoke-ReadGit {
    param([string]$Path, [string[]]$Arguments, [string[]]$Config = @())
    $ErrorActionPreference = 'Continue'
    $PSNativeCommandUseErrorActionPreference = $false
    $argsList = @('--no-pager', '-C', $Path, '-c', 'core.fsmonitor=false',
                  '-c', 'core.untrackedCache=false', '-c', 'gc.auto=0',
                  '-c', 'maintenance.auto=false') + $Config + $Arguments
    $lines = @(& $gitExe @argsList 2>&1 | ForEach-Object { $_.ToString() })
    $code = $LASTEXITCODE
    [pscustomobject]@{ ExitCode = $code; Lines = $lines }
}
function Limit-Lines($Result, [int]$Limit = 2000) {
    [pscustomobject]@{
        ExitCode = $Result.ExitCode
        TotalLines = $Result.Lines.Count
        Truncated = ($Result.Lines.Count -gt $Limit)
        Lines = @($Result.Lines | Select-Object -First $Limit)
    }
}
function Get-Value($Result) {
    if ($Result.ExitCode -eq 0 -and $Result.Lines.Count -eq 1) { return $Result.Lines[0] }
    return $null
}
function Test-CrusaderOrigin([string]$Value) {
    # Never report the remote URL (it may contain credentials).
    return $Value -match '^(https?://(?:[^/@]+@)?github\.com/|ssh://git@github\.com/|git@github\.com:)Kufaga/Crusader3D(?:\.git)?/?$'
}
function Protect-Csv([string]$Value) {
    if ($Value -match '^[=+\-@\t\r]') { return "'" + $Value }
    return $Value
}
$results = New-Object 'System.Collections.Generic.List[object]'
$skipped = New-Object 'System.Collections.Generic.List[object]'
$errors = New-Object 'System.Collections.Generic.List[object]'
$seen = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
$stack = New-Object 'System.Collections.Generic.Stack[object]'
$prune = @('.git', 'Library', 'Temp', 'Obj', 'Build', 'Builds', 'Logs', 'UserSettings',
           'MemoryCaptures', 'Recordings', 'node_modules', '.vs', 'TestResults',
           'OriginalAssets', 'SourceGameData', 'ROMs', 'ISOs')
$visited = 0
$scanLimited = $false
try {
    foreach ($key in $environment.Keys) {
        [Environment]::SetEnvironmentVariable($key, $environment[$key], 'Process')
    }
    foreach ($r in $roots) { $stack.Push([pscustomobject]@{ Path = $r; Depth = 0 }) }
    while ($stack.Count -gt 0) {
        $entry = $stack.Pop()
        if (-not $seen.Add($entry.Path)) { continue }
        if ($visited -ge $MaxDirectories) { $scanLimited = $true; break }
        $visited++
        $path = $entry.Path
        try {
            $marker = Get-Item -LiteralPath (Join-Path $path '.git') -Force -ErrorAction SilentlyContinue
            $bare = ($null -eq $marker -and
                (Test-Path -LiteralPath (Join-Path $path 'HEAD') -PathType Leaf) -and
                (Test-Path -LiteralPath (Join-Path $path 'objects') -PathType Container) -and
                (Test-Path -LiteralPath (Join-Path $path 'refs') -PathType Container))
            if ($null -ne $marker -or $bare) {
                if ($null -ne $marker -and ($marker.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    $skipped.Add([pscustomobject]@{ Path = $path; Reason = 'Git marker is a reparse point' })
                } else {
                    $origin = Get-Value (Invoke-ReadGit $path @('remote', 'get-url', 'origin'))
                    $knownOrigin = Test-CrusaderOrigin ([string]$origin)
                    $nameHint = (Split-Path -Leaf $path) -match '(?i)crusader3d|cr3d[-_]'
                    if (-not ($knownOrigin -or $nameHint -or $IncludeUnverified)) {
                        $skipped.Add([pscustomobject]@{ Path = $path; Reason = 'Unverified project identity' })
                    } else {
                        Write-Host "Inspecting: $path"
                        # Disable every configured external clean/smudge/process filter before status.
                        # This avoids side effects such as LFS writing objects; filter-dependent files
                        # may appear modified and must be reviewed manually.
                        $filterNames = Invoke-ReadGit $path @('config', '--name-only', '--get-regexp', '^filter\..*\.(clean|smudge|process|required)$')
                        $filters = @()
                        $filterSafe = $filterNames.ExitCode -in @(0, 1)
                        if ($filterSafe -and $filterNames.ExitCode -eq 0) {
                            foreach ($name in $filterNames.Lines) {
                                if ($name -notmatch '^filter\..+\.(clean|smudge|process|required)$') {
                                    $filterSafe = $false
                                    break
                                }
                                $value = if ($name -match '\.required$') { 'false' } else { '' }
                                $filters += @('-c', "$name=$value")
                            }
                        }
                        $head = Get-Value (Invoke-ReadGit $path @('rev-parse', '--verify', 'HEAD'))
                        $branch = Get-Value (Invoke-ReadGit $path @('symbolic-ref', '--quiet', '--short', 'HEAD'))
                        $mainTracking = Get-Value (Invoke-ReadGit $path @('rev-parse', '--verify', 'refs/remotes/origin/main'))
                        $developTracking = Get-Value (Invoke-ReadGit $path @('rev-parse', '--verify', 'refs/remotes/origin/develop'))
                        $common = Get-Value (Invoke-ReadGit $path @('rev-parse', '--git-common-dir'))
                        $refs = Invoke-ReadGit $path @('for-each-ref', '--format=%(objectname) %(refname)', 'refs/heads', 'refs/remotes')
                        $worktrees = Invoke-ReadGit $path @('worktree', 'list', '--porcelain')
                        $fsck = Invoke-ReadGit $path @('fsck', '--full', '--no-dangling')
                        $status = [pscustomobject]@{ ExitCode = -1; Lines = @() }
                        if (-not $bare -and $filterSafe) {
                            $status = Invoke-ReadGit $path @('status', '--porcelain=v1', '--untracked-files=all', '--ignore-submodules=all', '--no-renames') $filters
                        }
                        $staged = $null; $unstaged = $null; $untracked = $null; $conflicts = $null
                        if ($status.ExitCode -eq 0) {
                            $staged = @($status.Lines | Where-Object { $_ -match '^[MADRCUT][ MADRCUT]' }).Count
                            $unstaged = @($status.Lines | Where-Object { $_ -match '^[ MADRCUT][MADRCUT]' }).Count
                            $untracked = @($status.Lines | Where-Object { $_ -match '^\?\? ' }).Count
                            $conflicts = @($status.Lines | Where-Object { $_ -match '^(DD|AU|UD|UA|DU|AA|UU) ' }).Count
                        }
                        $baseline = Invoke-ReadGit $path @('cat-file', '-e', "$ReferenceMain^{commit}")
                        $comparison = 'ReferenceMissing'
                        $ahead = $null; $behind = $null; $unique = $null; $uniqueCsv = $null
                        $headTreeEquals = $null
                        if ($baseline.ExitCode -eq 0) {
                            $comparison = 'Incomplete'
                            if ($head -and $fsck.ExitCode -eq 0) {
                                $counts = Get-Value (Invoke-ReadGit $path @('rev-list', '--left-right', '--count', "$ReferenceMain...HEAD"))
                                if ($counts -match '^(\d+)\s+(\d+)$') {
                                    $behind = [long]$Matches[1]; $ahead = [long]$Matches[2]
                                    $comparison = 'ComparedToPinnedMain'
                                }
                                $tree = Get-Value (Invoke-ReadGit $path @('rev-parse', 'HEAD^{tree}'))
                                $baseTree = Get-Value (Invoke-ReadGit $path @('rev-parse', "$ReferenceMain^{tree}"))
                                if ($tree -and $baseTree) { $headTreeEquals = ($tree -eq $baseTree) }
                            }
                            if ($fsck.ExitCode -eq 0 -and $refs.ExitCode -eq 0) {
                                $countArgs = @('rev-list', '--count', '--branches', '--not', $ReferenceMain)
                                $listArgs = @('rev-list', '--max-count=200', '--branches', '--not', $ReferenceMain)
                                if ($head) {
                                    $countArgs = @('rev-list', '--count', '--branches', 'HEAD', '--not', $ReferenceMain)
                                    $listArgs = @('rev-list', '--max-count=200', '--branches', 'HEAD', '--not', $ReferenceMain)
                                }
                                $n = Get-Value (Invoke-ReadGit $path $countArgs)
                                if ($n -match '^\d+$') { $unique = [long]$n }
                                $uniqueCsv = Limit-Lines (Invoke-ReadGit $path $listArgs) 200
                            }
                        }
                        $kind = if ($bare) {'Bare'} elseif ($marker.PSIsContainer) {'GitDirectory'} else {'GitFile'}
                        $results.Add([pscustomobject]@{
                            Path = $path; Kind = $kind
                            Identity = $(if ($knownOrigin) {'ExpectedOrigin'} elseif ($nameHint) {'NameHintOnly'} else {'Unverified'})
                            CommonGitDir = $common; Head = $head; Branch = $branch
                            OriginMainLocalRef = $mainTracking; OriginDevelopLocalRef = $developTracking
                            Fsck = Limit-Lines $fsck 100
                            Refs = Limit-Lines $refs
                            Worktrees = Limit-Lines $worktrees
                            Status = Limit-Lines $status
                            Staged = $staged; Unstaged = $unstaged; Untracked = $untracked; Conflicts = $conflicts
                            ExternalFiltersDisabled = ($filterSafe -and $filters.Count -gt 0)
                            Comparison = $comparison; Ahead = $ahead; Behind = $behind
                            HeadTreeEqualsReference = $headTreeEquals
                            UniqueLocalBranchOrHeadCommits = $unique
                            CandidateCommitHashes = $uniqueCsv
                            Disposition = 'ManualReviewRequired'
                        })
                    }
                }
            }
            if ($bare -or $entry.Depth -ge $MaxDepth) {
                if (-not $bare -and $entry.Depth -ge $MaxDepth) { $scanLimited = $true }
                continue
            }
            foreach ($child in @(Get-ChildItem -LiteralPath $path -Directory -Force -ErrorAction Stop)) {
                if ($child.Name -in $prune) { continue }
                if ($child.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                    $skipped.Add([pscustomobject]@{ Path = $child.FullName; Reason = 'Directory reparse point' })
                    continue
                }
                $stack.Push([pscustomobject]@{ Path = $child.FullName; Depth = $entry.Depth + 1 })
            }
        } catch {
            # No exception body is emitted: it may contain private configuration.
            $errors.Add([pscustomobject]@{ Path = $path; Reason = 'Inspection or enumeration failed'; ErrorType = $_.Exception.GetType().Name })
        }
    }
    $report = [pscustomobject]@{
        SchemaVersion = $version
        CollectedUtc = [DateTime]::UtcNow.ToString('o')
        Computer = [Environment]::MachineName
        PowerShell = $PSVersionTable.PSVersion.ToString()
        Git = Get-Value (Invoke-ReadGit $roots[0] @('--version'))
        ReferenceMain = $ReferenceMain; ReferenceIsPinnedNotLive = $true
        Roots = $roots; MaxDepth = $MaxDepth; MaxDirectories = $MaxDirectories
        VisitedDirectories = $visited; ScanLimited = $scanLimited
        Repositories = @($results.ToArray()); Skipped = @($skipped.ToArray()); Errors = @($errors.ToArray())
        Limitations = @('No fetch; missing reference is not proof of no unique changes.',
            'No file contents, remote URLs, credentials or commit messages intentionally collected.',
            'Local paths, branch names and filenames can still be sensitive; review before sharing.',
            'Ignored files, submodules, stashes, reflogs, dangling objects and all remote-only commits are not exhaustively inventoried.',
            'Disabled external filters may cause false-positive dirty files.',
            'No classification authorizes deleting, archiving or migrating any repository.')
    }
    # Create output only now, never under a scanned root or Git repository.
    if (Test-Path -LiteralPath $out) { throw 'Output directory now exists; refusing to overwrite.' }
    $null = New-Item -ItemType Directory -Path $out
    $report | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $out 'inventory.json') -Encoding UTF8
    $summary = @($results.ToArray() | ForEach-Object {
        [pscustomobject]@{
            Path = Protect-Csv $_.Path; Kind = $_.Kind; Identity = $_.Identity
            Head = $_.Head; Branch = Protect-Csv ([string]$_.Branch)
            FsckExit = $_.Fsck.ExitCode; StatusExit = $_.Status.ExitCode
            Staged = $_.Staged; Unstaged = $_.Unstaged; Untracked = $_.Untracked; Conflicts = $_.Conflicts
            Comparison = $_.Comparison; Ahead = $_.Ahead; Behind = $_.Behind
            UniqueLocalBranchOrHeadCommits = $_.UniqueLocalBranchOrHeadCommits
            HeadTreeEqualsReference = $_.HeadTreeEqualsReference; Disposition = $_.Disposition
        }
    })
    if ($summary.Count -gt 0) {
        $summary | Export-Csv -LiteralPath (Join-Path $out 'inventory.csv') -NoTypeInformation -Encoding UTF8
    } else {
        'Path,Kind,Identity,Head,Branch,FsckExit,StatusExit,Staged,Unstaged,Untracked,Conflicts,Comparison,Ahead,Behind,UniqueLocalBranchOrHeadCommits,HeadTreeEqualsReference,Disposition' |
            Set-Content -LiteralPath (Join-Path $out 'inventory.csv') -Encoding UTF8
    }
    Write-Host "Inventory complete: $($results.Count) repositories; $($skipped.Count) skipped; $($errors.Count) errors."
    if ($scanLimited) { Write-Warning 'Scan reached configured limits. Inventory may be incomplete.' }
    Write-Host "Reports: $out"
    Write-Host 'No repository disposition has been authorized.'
} finally {
    foreach ($key in $saved.Keys) {
        [Environment]::SetEnvironmentVariable($key, $saved[$key], 'Process')
    }
}
# Version: v1.0
