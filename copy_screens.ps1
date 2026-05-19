$src = "C:\Users\Adib Gafur\Downloads\stitch_amar_gari_extracted\stitch_amar_gari_driving_school_ui_system"
$dst = "G:\New business"

$map = @{
    "amar_gari_home" = "index.html"
    "about_us_amar_gari" = "about.html"
    "apply_for_course" = "apply.html"
    "contact_us_amar_gari" = "contact.html"
    "driving_licenses_amar_gari" = "license-services.html"
    "e_books_resources_amar_gari" = "ebooks.html"
    "login_amar_gari" = "login.html"
    "admin_dashboard" = "admin\dashboard.html"
    "analytics_reports_admin_panel" = "admin\reports.html"
    "branch_management_admin_panel" = "admin\branches.html"
    "course_management_admin_panel" = "admin\courses.html"
    "e_book_management_admin_panel" = "admin\ebooks.html"
    "manage_website_images" = "admin\website-images.html"
    "payment_tracking_admin_panel" = "admin\payments.html"
    "student_admissions_admin_panel" = "admin\admissions.html"
    "system_settings_admin_panel" = "admin\settings.html"
    "student_dashboard_amar_gari_1" = "student\dashboard.html"
    "student_dashboard_amar_gari_2" = "student\dashboard2.html"
    "my_courses_amar_gari" = "student\my-courses.html"
    "my_course_progress_amar_gari" = "student\course-progress.html"
    "session_schedule_amar_gari" = "student\schedule.html"
    "student_profile_settings_amar_gari" = "student\profile.html"
    "branch_manager_dashboard_amar_gari" = "branch\dashboard.html"
    "branch_manager_dashboard_uttara_branch" = "branch\dashboard-uttara.html"
    "branch_schedule_amar_gari" = "branch\schedule.html"
    "branch_students_amar_gari" = "branch\students.html"
    "fleet_instructors_uttara_branch" = "branch\fleet-instructors.html"
}

$count = 0
foreach ($folder in $map.Keys) {
    $srcFile = "$src\$folder\code.html"
    $dstFile = "$dst\$($map[$folder])"
    if (Test-Path $srcFile) {
        Copy-Item $srcFile $dstFile -Force
        $count++
        Write-Host "OK: $folder -> $($map[$folder])"
    } else {
        Write-Host "MISSING: $srcFile"
    }
}

Write-Host ""
Write-Host "Done. Copied $count files."
