$projectRoot = "G:\New business"

$files = Get-ChildItem "$projectRoot" -Recurse -Filter "*.html"

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $changed = $false
    
    # 1. Replace the brightness(0) invert(1) with invert(1) + mix-blend-mode: screen
    if ($content -match 'filter:\s*brightness\(0\)\s*invert\(1\)') {
        $content = $content -replace 'filter:\s*brightness\(0\)\s*invert\(1\)', 'filter: invert(1); mix-blend-mode: screen'
        $changed = $true
    }
    
    # 2. Fix the mistaken logo in apply.html (and any other place it was used as hero background)
    if ($content -match 'alt="Start Your Driving Journey Hero Banner"[^>]*src="(assets/logo.png|\.\./assets/logo.png)"') {
        $content = $content -replace '(alt="Start Your Driving Journey Hero Banner"[^>]*src=")(?:assets/logo.png|\.\./assets/logo.png)(")', '${1}assets/images/hero-banner.png$2'
        # if in a subdirectory, it needs ../
        if ($file.DirectoryName -ne $projectRoot) {
            $content = $content -replace '(alt="Start Your Driving Journey Hero Banner"[^>]*src=")assets/images/hero-banner.png(")', '${1}../assets/images/hero-banner.png$2'
        }
        $changed = $true
    }
    
    # Add the style to images that don't have it but are meant to be the logo
    # Specifically where the src is the logo but there's no style tag
    if ($content -match '<img[^>]*src="(?:assets/logo\.png|\.\./assets/logo\.png)"[^>]*>') {
        # This is a bit tricky, let's just make sure all logo.png have the right filter if they are logos
        # Instead of parsing HTML with regex, we can just look for class="... rounded-full" which might be avatar
        # But for the header logos, we already fixed the style. Let's add it if missing in header
        # Actually, let's just add a global CSS rule in the style block of each file to handle logo.png
    }

    if ($changed) {
        Set-Content $file.FullName -Value $content -Encoding UTF8 -NoNewline
        Write-Host "Updated style in $($file.Name)"
    }
}

Write-Host "Done fixing logo styles."
