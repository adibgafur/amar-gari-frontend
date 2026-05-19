$projectRoot = "G:\New business"

# Admin sidebar link mapping
$adminLinkMap = @{
    ">Dashboard<" = 'href="dashboard.html">Dashboard<'
    ">Students<" = 'href="admissions.html">Students<'
    ">Branches<" = 'href="branches.html">Branches<'
    ">Courses<" = 'href="courses.html">Courses<'
    ">Payments<" = 'href="payments.html">Payments<'
    ">E-Books<" = 'href="ebooks.html">E-Books<'
    ">Blog<" = 'href="blog.html">Blog<'
    ">Images<" = 'href="website-images.html">Images<'
    ">Reports<" = 'href="reports.html">Reports<'
    ">Settings<" = 'href="settings.html">Settings<'
}

# Process admin files
$adminFiles = Get-ChildItem "$projectRoot\admin\*.html"
foreach ($file in $adminFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    # Replace href="#" in sidebar nav links more precisely
    $content = $content -replace 'href="#"([^>]*)>(\s*<span[^>]*>[^<]*</span>\s*)<span[^>]*>Dashboard<', 'href="dashboard.html"$1>$2<span class="font-label-md text-label-md">Dashboard<'
    Set-Content $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

# Student sidebar links
$studentLinkMap = @{
    "Overview" = "dashboard.html"
    "My Courses" = "my-courses.html"
    "Live Sessions" = "schedule.html"
    "Materials" = "my-courses.html"
    "Support" = "../contact.html"
}

# Login page - fix submit to redirect based on role
$loginFile = "$projectRoot\login.html"
if (Test-Path $loginFile) {
    $content = Get-Content $loginFile -Raw -Encoding UTF8
    # Add submit script
    $submitScript = @'
<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');
    const roleBtns = document.querySelectorAll('button[type="button"]');
    let selectedRole = 'student';
    
    roleBtns.forEach(btn => {
        btn.addEventListener('click', function() {
            roleBtns.forEach(b => {
                b.className = 'flex-1 py-2 font-label-md text-label-md rounded-md text-on-surface-variant hover:text-on-surface transition-all text-center';
            });
            this.className = 'flex-1 py-2 font-label-md text-label-md rounded-md bg-primary-container text-on-primary-container shadow-sm transition-all text-center';
            selectedRole = this.textContent.trim().toLowerCase();
        });
    });
    
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            const redirectMap = {
                'student': 'student/dashboard.html',
                'manager': 'branch/dashboard.html',
                'admin': 'admin/dashboard.html'
            };
            window.location.href = redirectMap[selectedRole] || 'student/dashboard.html';
        });
    }
    
    // Back to home link
    const backLink = document.querySelector('a[href="#"]');
    if (backLink && backLink.textContent.includes('Back to Home')) {
        backLink.href = 'index.html';
    }
});
</script>
'@
    if (-not $content.Contains('redirectMap')) {
        $content = $content -replace '</body>', "$submitScript`n</body>"
        Set-Content $loginFile -Value $content -Encoding UTF8 -NoNewline
        Write-Host "Login redirect script added"
    }
}

Write-Host "Done fixing admin and login links."
