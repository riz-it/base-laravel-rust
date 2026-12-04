$ErrorActionPreference = 'Stop'

$migrated = @(
    'project-workflow',
    'inertia-react',
    'laravel-activity-log',
    'laravel-architecture',
    'laravel-feature',
    'laravel-rbac-feature',
    'laravel-service-layer',
    'laravel-soft-deletes',
    'laravel-validation',
    'progress-tracking',
    'shadcn-datatable-server-side',
    'shadcn-ui',
    'theming-dynamic-color'
)

$requiredSkills = @(
    'project-workflow',
    'writing-laravel-rust-apps',
    'database-and-models',
    'validation-and-input',
    'auth-and-authorization',
    'testing-laravel-rust-apps',
    'inertia-frontend',
    'queues-and-workflows',
    'inertia-react',
    'laravel-activity-log',
    'laravel-architecture',
    'laravel-feature',
    'laravel-rbac-feature',
    'laravel-service-layer',
    'laravel-soft-deletes',
    'laravel-validation',
    'progress-tracking',
    'shadcn-datatable-server-side',
    'shadcn-ui',
    'theming-dynamic-color'
)

$errors = [System.Collections.Generic.List[string]]::new()
$inTextReferences = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$forbidden = '(?i)php artisan|```php|Spatie|Eloquent|app/Http|routes/web\.php|OfficeLayout|SiteLayout|AppContent'
$uppercasePaths = 'resources/js/(Pages|Components|Layouts)'
$referenceToken = [regex]'`(?<name>[a-z0-9]+(?:-[a-z0-9]+)+)`'
$referenceCue = '(?i)\b(load|use|through|follow|coordinate)\b'
$referenceBullet = '^\s*-\s+`[a-z0-9]+(?:-[a-z0-9]+)+`\s+for\b'

foreach ($skill in $migrated) {
    $path = Join-Path '.agents/skills' "$skill/SKILL.md"
    if (-not (Test-Path -LiteralPath $path)) {
        $errors.Add("Missing migrated skill: $skill")
        continue
    }

    $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $path))
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $errors.Add("UTF-8 BOM: $path")
    }

    try {
        $text = $utf8.GetString($bytes)
    } catch {
        $errors.Add("Invalid UTF-8: $path")
        continue
    }

    $frontmatter = [regex]::Match($text, '\A---\r?\n(?<yaml>.*?)\r?\n---\r?\n', 'Singleline')
    if (-not $frontmatter.Success) {
        $errors.Add("Invalid frontmatter block: $path")
        continue
    }

    if ($frontmatter.Groups['yaml'].Value.Length -gt 1024) {
        $errors.Add("Frontmatter exceeds 1024 characters: $path")
    }

    $name = [regex]::Match($frontmatter.Groups['yaml'].Value, '(?m)^name: (?<value>.+)$').Groups['value'].Value.Trim()
    $description = [regex]::Match($frontmatter.Groups['yaml'].Value, '(?m)^description: (?<value>.+)$').Groups['value'].Value.Trim()

    if ($name -ne $skill) {
        $errors.Add("Frontmatter name '$name' does not match directory '$skill'")
    }
    if ($name -notmatch '^[a-z0-9-]+$') {
        $errors.Add("Invalid skill name: $name")
    }
    if ($description -notmatch '^Use when ') {
        $errors.Add("Description must start with 'Use when': $path")
    }
    if ($description.Length -gt 500) {
        $errors.Add("Description exceeds 500 characters: $path")
    }
    if ($text -match $forbidden) {
        $errors.Add("Forbidden migrated assumption: $path")
    }
    if ($text -cmatch $uppercasePaths) {
        $errors.Add("Uppercase frontend path: $path")
    }
    if ($text.Contains([char]0xFEFF) -or $text.Contains('â') -or $text.Contains('ï»¿')) {
        $errors.Add("BOM or mojibake text: $path")
    }

    foreach ($line in ($text -split "\r?\n")) {
        if ($line -match $referenceCue -or $line -match $referenceBullet) {
            foreach ($match in $referenceToken.Matches($line)) {
                $null = $inTextReferences.Add($match.Groups['name'].Value)
            }
        }
    }
}

foreach ($skill in $requiredSkills) {
    if (-not (Test-Path -LiteralPath ".agents/skills/$skill/SKILL.md")) {
        $errors.Add("Missing referenced skill: $skill")
    }
}

foreach ($skill in $inTextReferences) {
    if (-not (Test-Path -LiteralPath ".agents/skills/$skill/SKILL.md")) {
        $errors.Add("Missing in-text skill reference: $skill")
    }
}

$validationSkill = Get-Content -Raw -LiteralPath '.agents/skills/laravel-validation/SKILL.md'
if ($validationSkill -notmatch 'Sometimes<Option<T>>') {
    $errors.Add('Validation skill must distinguish nullable PATCH fields with Sometimes<Option<T>>')
}

$softDeleteSkill = Get-Content -Raw -LiteralPath '.agents/skills/laravel-soft-deletes/SKILL.md'
if ($softDeleteSkill -notmatch 'Cargo\.toml') {
    $errors.Add('Soft-delete skill must inspect installed dependencies in Cargo.toml')
}
if ($softDeleteSkill -notmatch 'tenant-scoped resources') {
    $errors.Add('Soft-delete cross-tenant verification must be conditional on tenant-scoped resources')
}

$themeSkill = Get-Content -Raw -LiteralPath '.agents/skills/theming-dynamic-color/SKILL.md'
if ($themeSkill -notmatch 'Cargo\.toml' -or $themeSkill -notmatch 'package\.json') {
    $errors.Add('Runtime-theme skill must inspect backend and frontend dependency manifests')
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Output "Validated $($migrated.Count) migrated skills, $($requiredSkills.Count) required skills, and $($inTextReferences.Count) in-text skill references."
