$projectRoot = "G:\New business"

# Navigation HTML snippets for public pages
$publicNavLinks = @'
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="index.html">Home</a>
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="about.html">About</a>
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="courses.html">Courses</a>
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="license-services.html">Licenses</a>
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="ebooks.html">E-Book</a>
    <a class="text-on-surface hover:text-primary-container transition-colors font-label-md text-label-md" href="contact.html">Contact</a>
'@

# Fix public page nav links - replace href="#" for nav items
$publicFiles = @("index.html","about.html","courses.html","apply.html","contact.html","license-services.html","ebooks.html","login.html")

foreach ($file in $publicFiles) {
    $path = "$projectRoot\$file"
    if (Test-Path $path) {
        $content = Get-Content $path -Raw -Encoding UTF8
        
        # Fix Apply Now button links
        $content = $content -replace 'href="#">(Apply Now|Apply for Course)<', 'href="apply.html">$1<'
        
        # Fix Login button
        $content = $content -replace 'href="#"[^>]*>(Login)<', 'href="login.html">$1<'
        
        # Fix specific nav items by label
        $content = $content -replace '(?<=href=")#(?=")[^>]*>Home<', 'index.html">Home<'
        $content = $content -replace '(?<=href=")#(?=")[^>]*>About<', 'about.html">About<'
        $content = $content -replace '(?<=href=")#(?=")[^>]*>Courses<', 'courses.html">Courses<'
        $content = $content -replace '(?<=href=")#(?=")[^>]*>Licenses<', 'license-services.html">Licenses<'
        $content = $content -replace '(?<=href=")#(?=")[^>]*>E-Book<', 'ebooks.html">E-Book<'
        $content = $content -replace '(?<=href=")#(?=")[^>]*>Contact<', 'contact.html">Contact<'
        
        # Fix footer links
        $content = $content -replace '(<a[^>]*>)\s*Home\s*</a>', '<a href="index.html" class="font-body-md text-body-md text-on-surface-variant hover:text-primary-container transition-all flex items-center gap-2"><span class="material-symbols-outlined text-[16px]">chevron_right</span> Home</a>'
        
        Set-Content $path -Value $content -Encoding UTF8 -NoNewline
        Write-Host "Nav fixed: $file"
    }
}

Write-Host "Navigation links updated."
