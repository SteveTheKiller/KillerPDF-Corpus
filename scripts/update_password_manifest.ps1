[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$regressionRoot = Join-Path $RepositoryRoot 'corpus\regression'
$destination = Join-Path $RepositoryRoot 'manifests\v1.8.1-passwords.json'
$certificateDestination = Join-Path $RepositoryRoot 'manifests\v1.8.1-certificates.json'
$pdfJsManifest = Join-Path $RepositoryRoot 'sources\pdfjs\test\test_manifest.json'

$pdfJsPasswords = @{}
if (Test-Path -LiteralPath $pdfJsManifest -PathType Leaf) {
    foreach ($test in (Get-Content -LiteralPath $pdfJsManifest -Raw | ConvertFrom-Json)) {
        if ($null -ne $test.password -and $test.file -like 'pdfs/*') {
            $pdfJsPasswords[[System.IO.Path]::GetFileName($test.file)] = [string]$test.password
        }
    }
}

function Get-PublishedCredentials([string]$path) {
    if ($path -like 'itext/*') {
        if ($path -match '(?i)certificate|publickey|pubsec|publichandler|publicencryption|customsecurity|customencrypted') { return $null }
        if ($path -like '*PdfEncryptionTest/encryptedDocumentWithFormFields.pdf') { return @('12345') }
        if ($path -like '*AesGcmTest/*') { return @('secret', 'supersecret') }
        if ($path -like '*MacIntegrityProtector*') { return @('123') }
        if ($path -like '*EncryptedEmbeddedStreamsHandlerTest/*') { return @('password') }
        if ($path -like '*PdfReaderTest/simpleDocWithPassword.pdf') { return @('Hello', 'World') }
        if ($path -like '*PdfReaderTest/unencryptedMetadataAes256.pdf') { return @('userpass') }
        if ($path -like '*PdfStreamTest/*cryptFilterTest.pdf') { return @('Hello', 'World') }
        if ($path -like '*PdfDocumentTest/source.pdf') { return @('123') }
        if ($path -like '*EncryptedSigningTest/*') { return @('Hello', 'World') }
        if ($path -like '*PdfUAEncryptionTest/*') { return @('user', 'owner') }
        if ($path -like '*PdfDecryptingTest/*/withPassword/*') { return @('user', 'owner') }
        if ($path -like '*PdfEncryptingTest/*Password*') { return @('user', 'owner') }
        if ($path -like '*UnicodeBasedPasswordEncryptionTest/*') { return @('Hello') }
        if ($path -like '*PdfEncryptionTest/*') {
            return @('', 'Hello', 'World', 'user', 'owner', 'superuser', 'superowner')
        }
        return @('', 'Hello', 'World', 'user', 'owner', '123', 'password')
    }
    if ($path -like 'pdfjs/test/pdfs/*') {
        $name = [System.IO.Path]::GetFileName($path)
        if ($pdfJsPasswords.ContainsKey($name)) { return @($pdfJsPasswords[$name]) }
        switch ($name) {
            'auth-event-ef-open.pdf' { return @('000000') }
            'encrypted-attachment.pdf' { return @('000000') }
            'pr6531_1.pdf' { return @('asdfasdf') }
            'print_protection.pdf' { return @('password') }
            default { return @('') }
        }
    }
    if ($path -like 'pdfbox/*') {
        if ($path -match '(?i)AES(?:128|256)ExposedMeta|AESkeylength') { return $null }
        if ($path -like '*sign_me_protected.pdf') { return @(' ') }
        if ($path -like '*PasswordSample-*') { return @('user', 'owner') }
        return @('', 'user', 'owner', 'userpassword1234')
    }
    if ($path -like 'qpdf/*') {
        $name = [System.IO.Path]::GetFileName($path)
        switch ($name) {
            'c-r2.pdf' { return @('user1') }
            'c-r3.pdf' { return @('owner2', 'user2') }
            'c-r4.pdf' { return @('owner2', 'user2') }
            'c-r5-in.pdf' { return @('user3', 'owner3') }
            'c-r6-in.pdf' { return @('owner4', 'user4') }
            'enc-long-password.pdf' { return @('asdf asdf asdf asdf asdf asdf qwer') }
            'enc-XI-long-password.pdf' { return @('qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbnm') }
            'nontrivial-crypt-filter.pdf' { return @('asdfqwer') }
            'short-O-U.pdf' { return @('19723102477') }
        }
        return @('', 'user', 'owner', 'view', 'master', 'attachment', 'attachments', 'wwwww', 'u', 'o', '623')
    }
    if ($path -like 'hummusjs/TestMaterials/PDFWithPassword.PDF') { return @('user', 'owner') }
    if ($path -like 'hummusjs/*') { return $null }
    if ($path -like 'pdftoolskit-samples/sample-password-protected.pdf') { return @('test123', 'owner123') }
    if ($path -like 'pdftoolskit-samples/sample-permissions-restricted.pdf') { return @('', 'owner123') }
    if ($path -like 'py-pdf-sample-files/005-*') { return @('openpassword', 'permissionpassword') }
    if ($path -like 'pdf-email-optimizer/*') { return @('fixture-password') }
    if ($path -like 'pikepdf/tests/resources/graph-encrypted.pdf') { return @('user') }
    if ($path -like 'pikepdf/tests/resources/form_dd0293.pdf') { return @('') }
    if ($path -like 'libharu/demo/encryption.pdf') { return @('user', 'owner') }
    if ($path -like 'libharu/demo/permission.pdf') { return @('') }
    if ($path -like 'pdfium/fx/*Password_1.pdf') { return @('1', '') }
    if ($path -match '(?i)^pdfium/.+pubsec') { return $null }
    if ($path -like 'pdfium/*') { return @('') }
    if ($path -like 'tika/*') { return @('', 'user', 'owner') }
    if ($path -like 'verapdf/*' -or $path -like 'xberg-regression/*') { return @('') }
    return $null
}

$manifest = [ordered]@{}
foreach ($file in Get-ChildItem -LiteralPath $regressionRoot -Filter '*.pdf' -File -Recurse) {
    $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
    $text = [System.Text.Encoding]::Latin1.GetString($bytes)
    if (-not $text.Contains('/Encrypt')) { continue }
    $relative = [System.IO.Path]::GetRelativePath($regressionRoot, $file.FullName).Replace('\', '/')
    $credentials = Get-PublishedCredentials $relative
    if ($null -eq $credentials) {
        $manifest[$relative] = $null
    } else {
        $manifest[$relative] = [string[]]@($credentials)
    }
}

$json = $manifest | ConvertTo-Json -Depth 4
[System.IO.File]::WriteAllText($destination, $json + "`n", [System.Text.UTF8Encoding]::new($false))
Write-Host "Wrote $($manifest.Count) credential records to $destination"

$pdfBoxEncryption = 'pdfbox/pdfbox/src/test/resources/org/apache/pdfbox/encryption'
$pdfBoxKeyStore = '../sources/pdfbox/pdfbox/src/test/resources/org/apache/pdfbox/encryption'
$certificateManifest = [ordered]@{
    "$pdfBoxEncryption/AESkeylength128.pdf" = [ordered]@{
        KeyStorePath = "$pdfBoxKeyStore/PDFBOX-4421-keystore.pfx"
        Password = 'w!z%C*F-JaNdRgUk'
    }
    "$pdfBoxEncryption/AESkeylength256.pdf" = [ordered]@{
        KeyStorePath = "$pdfBoxKeyStore/PDFBOX-4421-keystore.pfx"
        Password = 'w!z%C*F-JaNdRgUk'
    }
    "$pdfBoxEncryption/AES128ExposedMeta.pdf" = [ordered]@{
        KeyStorePath = "$pdfBoxKeyStore/PDFBOX-5249.p12"
        Password = ''
    }
    "$pdfBoxEncryption/AES256ExposedMeta.pdf" = [ordered]@{
        KeyStorePath = "$pdfBoxKeyStore/PDFBOX-5249.p12"
        Password = ''
    }
}
$certificateJson = $certificateManifest | ConvertTo-Json -Depth 4
[System.IO.File]::WriteAllText(
    $certificateDestination, $certificateJson + "`n", [System.Text.UTF8Encoding]::new($false))
Write-Host "Wrote $($certificateManifest.Count) certificate records to $certificateDestination"
