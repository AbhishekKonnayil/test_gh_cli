$repo = "AbhishekKonnayil/test_gh_cli"

Import-Csv "issues.csv" | ForEach-Object {
    $module = $_."Module"
    $feature = $_."Feature"
    $figma = $_."Figma link"
    $ui_hrs =$_."Ui hrs"

    $title = "${module}: ${feature}"

    $body = @"
### Module
$module

### Feature
$feature

### Figma Link
$figma

### Ui hours
$ui_hrs
"@

    Write-Host "Creating issue: $title"

    gh issue create `
        --repo $repo `
        --title "$title" `
        --body "$body"
}
