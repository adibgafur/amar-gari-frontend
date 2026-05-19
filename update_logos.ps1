$projectRoot = "G:\New business"
$logoUrl = "https://lh3.googleusercontent.com/aida-public/AB6AXuA0JISWbr521y5vRNbhBB9c_mAclvfZQVgg7wTVANIapSFhQCyx2r2YONbZSCjkcIK73Qn38yBLoSq42kyCllnsBvH5ZWHnIZkC9LyJAODlcMLiar1kEpXj1ZWBBRrgOfWm26KxGtoD2uNDnRU-GLiE_Qdxv5TVuDqkv-0bePykAUfydZk9KbkumBlU4cSoyiwIbd6DvUzAJZ7j6t0qQb46_NZMv2FiBCu0ZtlfjH9eFM0it5Nib9pD4fomNE_sQVXggyf-axscmZE"

# Files and their logo relative path
$files = @{
    "$projectRoot\index.html"              = "assets/logo.png"
    "$projectRoot\about.html"              = "assets/logo.png"
    "$projectRoot\apply.html"              = "assets/logo.png"
    "$projectRoot\contact.html"            = "assets/logo.png"
    "$projectRoot\license-services.html"   = "assets/logo.png"
    "$projectRoot\ebooks.html"             = "assets/logo.png"
    "$projectRoot\login.html"              = "assets/logo.png"
    "$projectRoot\admin\dashboard.html"    = "../assets/logo.png"
    "$projectRoot\admin\reports.html"      = "../assets/logo.png"
    "$projectRoot\admin\branches.html"     = "../assets/logo.png"
    "$projectRoot\admin\courses.html"      = "../assets/logo.png"
    "$projectRoot\admin\ebooks.html"       = "../assets/logo.png"
    "$projectRoot\admin\website-images.html" = "../assets/logo.png"
    "$projectRoot\admin\payments.html"     = "../assets/logo.png"
    "$projectRoot\admin\admissions.html"   = "../assets/logo.png"
    "$projectRoot\admin\settings.html"     = "../assets/logo.png"
    "$projectRoot\student\dashboard.html"  = "../assets/logo.png"
    "$projectRoot\student\dashboard2.html" = "../assets/logo.png"
    "$projectRoot\student\my-courses.html" = "../assets/logo.png"
    "$projectRoot\student\course-progress.html" = "../assets/logo.png"
    "$projectRoot\student\schedule.html"   = "../assets/logo.png"
    "$projectRoot\student\profile.html"    = "../assets/logo.png"
    "$projectRoot\branch\dashboard.html"   = "../assets/logo.png"
    "$projectRoot\branch\dashboard-uttara.html" = "../assets/logo.png"
    "$projectRoot\branch\schedule.html"    = "../assets/logo.png"
    "$projectRoot\branch\students.html"    = "../assets/logo.png"
    "$projectRoot\branch\fleet-instructors.html" = "../assets/logo.png"
}

$count = 0
foreach ($file in $files.Keys) {
    if (Test-Path $file) {
        $content = Get-Content $file -Raw -Encoding UTF8
        $logoPath = $files[$file]
        
        # Replace logo URL
        $content = $content -replace [regex]::Escape($logoUrl), $logoPath
        
        # Also add favicon and meta description
        $metaInsert = @"
<meta name="description" content="Amar Gari - Professional Driving Training Institute in Bangladesh. Learn driving safely, get license support, and practical road training.">
<link rel="icon" type="image/png" href="$logoPath">
"@
        $content = $content -replace '<meta charset="utf-8"/>', "<meta charset=`"utf-8`"/>$metaInsert"
        
        Set-Content $file -Value $content -Encoding UTF8 -NoNewline
        $count++
        Write-Host "Updated: $file"
    } else {
        Write-Host "NOT FOUND: $file"
    }
}

Write-Host ""
Write-Host "Done. Updated $count files."
