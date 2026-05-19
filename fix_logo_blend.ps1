$projectRoot = "G:\New business"

$files = Get-ChildItem "$projectRoot" -Recurse -Filter "*.html"

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $changed = $false
    
    # Handle Tailwind classes: replace "invert brightness-0 filter" or similar with "invert mix-blend-screen"
    if ($content -match 'class="[^"]*logo\.png[^"]*"') {
        # This regex matches the img tag containing the logo
        # We will iterate through all logo img tags and fix them individually
        # Actually, let's just do global string replaces for the specific tailwind classes on the logo tags
    }
    
    # 1. Replace tailwind classes
    if ($content -match 'invert\s+brightness-0\s+filter') {
        $content = $content -replace 'invert\s+brightness-0\s+filter', 'invert mix-blend-screen'
        $changed = $true
    }
    if ($content -match 'brightness-0\s+invert\s+filter') {
        $content = $content -replace 'brightness-0\s+invert\s+filter', 'invert mix-blend-screen'
        $changed = $true
    }
    
    # 2. Handle inline styles
    if ($content -match 'style="filter:\s*brightness\(0\)\s*invert\(1\);?"') {
        $content = $content -replace 'style="filter:\s*brightness\(0\)\s*invert\(1\);?"', 'style="filter: invert(1); mix-blend-mode: screen;"'
        $changed = $true
    }
    if ($content -match 'style="filter:\s*invert\(1\);\s*mix-blend-mode:\s*screen;?"') {
        # Already handled by previous script run, no action needed unless we want to clean it up
    }
    
    # 3. Handle cases where the previous script replaced brightness(0) invert(1) with invert(1); mix-blend-mode: screen without the filter: prefix!
    if ($content -match 'filter:\s*invert\(1\);\s*mix-blend-mode:\s*screen') {
        # This is fine, but let's make sure it's correct
    }
    
    if ($changed) {
        Set-Content $file.FullName -Value $content -Encoding UTF8 -NoNewline
        Write-Host "Updated blend mode in $($file.Name)"
    }
}

Write-Host "Done fixing logo styles globally."
