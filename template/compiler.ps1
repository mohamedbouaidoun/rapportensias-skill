# =============================================================================
# Compilation du rapport ENSIAS
# =============================================================================
# Triple passe xelatex + bibtex : necessaire pour la table des matieres,
# la liste des figures et les references croisees.
#
# Usage :  .\compiler.ps1
# =============================================================================

$ErrorActionPreference = 'Continue'
$MIKTEX = "$env:LOCALAPPDATA\Programs\MiKTeX\miktex\bin\x64"
$PDFLATEX = "$MIKTEX\xelatex.exe"
$BIBTEX = "$MIKTEX\bibtex.exe"

if (-not (Test-Path $PDFLATEX)) {
    Write-Host "ERREUR : MiKTeX introuvable dans $MIKTEX" -ForegroundColor Red
    exit 1
}

Set-Location $PSScriptRoot

# --enable-installer : telecharge automatiquement les paquets manquants
# -interaction=nonstopmode : ne bloque jamais sur une erreur
$OPTS = @('-enable-installer', '-interaction=nonstopmode', '-halt-on-error=n')

Write-Host "`n=== Passe 1/3 (compilation + installation des paquets) ===" -ForegroundColor Cyan
& $PDFLATEX @OPTS main.tex *> $null

Write-Host "=== Bibliographie ===" -ForegroundColor Cyan
& $BIBTEX main 2>&1 | Out-Null

Write-Host "=== Passe 2/3 (table des matieres) ===" -ForegroundColor Cyan
& $PDFLATEX @OPTS main.tex *> $null

Write-Host "=== Passe 3/3 (references croisees) ===" -ForegroundColor Cyan
& $PDFLATEX @OPTS main.tex *> $null

if (Test-Path 'main.pdf') {
    $pdf = Get-Item 'main.pdf'
    Write-Host "`nOK : main.pdf genere ($([math]::Round($pdf.Length/1KB)) Ko)" -ForegroundColor Green

    # Nombre de pages
    $txt = Get-Content 'main.log' -Raw -ErrorAction SilentlyContinue
    if ($txt -match 'Output written on main\.pdf \((\d+) pages') {
        Write-Host "Pages : $($Matches[1])" -ForegroundColor Green
    }

    # Signaler les avertissements importants
    $warn = Select-String -Path 'main.log' -Pattern 'LaTeX Warning: (Reference|Citation).*undefined' -ErrorAction SilentlyContinue
    if ($warn) {
        Write-Host "`nAvertissements (references non resolues) :" -ForegroundColor Yellow
        $warn | Select-Object -First 5 | ForEach-Object { Write-Host "  $($_.Line.Trim())" }
    }
} else {
    Write-Host "`nECHEC : main.pdf non genere. Voir main.log" -ForegroundColor Red
    Select-String -Path 'main.log' -Pattern '^!' -ErrorAction SilentlyContinue |
        Select-Object -First 10 | ForEach-Object { Write-Host "  $($_.Line)" -ForegroundColor Red }
    exit 1
}
