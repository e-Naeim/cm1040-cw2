<#
.SYNOPSIS
    Fix script: Downloads replacement images for the 56 failed v2 downloads.
    Uses VERIFIED Wikimedia Commons filenames from API search results.
.NOTES
    Run from repo root: .\scripts\download-images-v3-fix.ps1
#>

$ErrorActionPreference = "Continue"
$UA = "CM1040-EgyptInternetHistory/1.0 (University of London coursework; contact@example.com) curl"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$ImagesDir = Join-Path $RepoRoot "images\events"

function Get-WikiThumbUrl {
    param([string]$WikiFile, [int]$Width = 800)
    $decoded = [System.Uri]::UnescapeDataString($WikiFile)
    $encoded = [System.Uri]::EscapeDataString($decoded)
    $apiBase = "https://commons.wikimedia.org/w/api.php"
    $apiUrl  = "${apiBase}?action=query&titles=File:${encoded}&prop=imageinfo&iiprop=url&format=json&iiurlwidth=${Width}"
    $raw = & curl.exe -s -A $UA $apiUrl 2>$null
    if (-not $raw) { return $null }
    try {
        $json = $raw | ConvertFrom-Json
        foreach ($p in $json.query.pages.PSObject.Properties) {
            $page = $p.Value
            if ($page.imageinfo) {
                return $page.imageinfo[0].thumburl
            }
        }
    } catch {}
    return $null
}

function Download-File {
    param([string]$Url, [string]$RelDest)
    $cmdLine = "curl.exe -s -f -L --max-time 60 -A `"CM1040/1.0 curl`" -o `"$RelDest`" `"$Url`""
    cmd /c $cmdLine 2>$null
    if ($LASTEXITCODE -eq 0 -and (Test-Path $RelDest) -and (Get-Item $RelDest).Length -gt 500) {
        return $true
    }
    Remove-Item $RelDest -Force -ErrorAction SilentlyContinue
    return $false
}

# All verified Wikimedia Commons filenames for the 56 failed images
$FixDb = @(
    # telecom-regulation-2003 (needs 2 more: ntra-campus, supreme-court)
    @{ E="telecom-regulation-2003"; W="Supreme Constitutional Court of Egypt.JPG"; S="supreme-constitutional-court.jpg"
       D="Supreme Constitutional Court of Egypt"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="telecom-regulation-2003"; W="Egyptian High Court of Justice.jpg"; S="egyptian-high-court.jpg"
       D="Egyptian High Court of Justice building"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # free-internet-2002 (needs 3 more: telecom-egypt-building-1, egypt-post-smart-village, nile-university)
    @{ E="free-internet-2002"; W="Telecom Egypt Smart Village building 1.jpg"; S="telecom-egypt-building-1.jpg"
       D="Telecom Egypt Smart Village building 1"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="free-internet-2002"; W="Smart Village Post Office.jpg"; S="egypt-post-smart-village.jpg"
       D="Egypt Post office at Smart Village"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="free-internet-2002"; W="Nile University-1.JPG"; S="nile-university-tech-campus.jpg"
       D="Nile University campus in Egypt"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # penetration-5-percent-2004 (needs 4 more: nile-city-night, citystars, alexandria-uni, cairo-skyline-early)
    @{ E="penetration-5-percent-2004"; W="NileCityTowers.JPG"; S="nile-city-towers-night.jpg"
       D="Nile City Towers at night, Cairo"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="penetration-5-percent-2004"; W="Citystars Shopping Mall, Heliopolis.jpg"; S="citystars-heliopolis-cairo.jpg"
       D="CityStars mall, Heliopolis, Cairo"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="penetration-5-percent-2004"; W="Faculty of Engineering, Alexandria University.jpg"; S="alexandria-university-engineering.jpg"
       D="Faculty of Engineering, Alexandria University"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="penetration-5-percent-2004"; W="Cairo skyline, Nile River, Egypt.jpg"; S="cairo-skyline-nile-early.jpg"
       D="Cairo skyline along the Nile River"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # adsl-broadband-2004 (needs 4 more: telecom-egypt-adsl, microsoft, intel, huawei smart village)
    @{ E="adsl-broadband-2004"; W="Telecom Egypt Smart Village building 3.jpg"; S="telecom-egypt-adsl-building.jpg"
       D="Telecom Egypt Smart Village building 3"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="adsl-broadband-2004"; W="Telecom Egypt Smart Village building 4.jpg"; S="telecom-egypt-building-4.jpg"
       D="Telecom Egypt Smart Village building 4"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="adsl-broadband-2004"; W="Telecom Egypt Smart Village building 2.jpg"; S="telecom-egypt-building-2.jpg"
       D="Telecom Egypt Smart Village building 2"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="adsl-broadband-2004"; W="Telecom Egypt - Smart Village.jpg"; S="telecom-egypt-smart-village-campus.jpg"
       D="Telecom Egypt complex at Smart Village"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # pc-for-every-home-2004 (needs 4 more: raya, think-tank, cairo-tower, sunset)
    @{ E="pc-for-every-home-2004"; W="SmartVillageEgyptPost.jpg"; S="smart-village-egypt-post.jpg"
       D="Egypt Post building at Smart Village"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="pc-for-every-home-2004"; W="Nile University-2.JPG"; S="nile-university-campus.jpg"
       D="Nile University campus view"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="pc-for-every-home-2004"; W="Cairo Tower.JPG"; S="cairo-tower-qasr-el-nil.jpg"
       D="Cairo Tower, Gezira Island"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="pc-for-every-home-2004"; W="View from Cairo Tower 31march2007.jpg"; S="smart-village-sunset.jpg"
       D="View from Cairo Tower showing cityscape"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # submarine-cables-2005 (needs 4 more: sea-me-we, suez-canal, telegraph-history, telecom-cables)
    @{ E="submarine-cables-2005"; W="SEA-ME-WE 5 Route Map.jpg"; S="sea-me-we-5-route-egypt.jpg"
       D="SEA-ME-WE 5 submarine cable route map"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="submarine-cables-2005"; W="Suez Canal, Egypt (satellite view).jpg"; S="suez-canal-satellite-view.jpg"
       D="Suez Canal, Egypt - satellite view"; A="NASA/Wikimedia"; L="Public Domain" }
    @{ E="submarine-cables-2005"; W="ISS034-E-35176 - View of the Suez Canal.jpg"; S="iss-view-suez-canal.jpg"
       D="ISS view of the Suez Canal"; A="NASA"; L="Public Domain" }
    @{ E="submarine-cables-2005"; W="The New Suez Canal.JPG"; S="new-suez-canal.jpg"
       D="The New Suez Canal"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # rising-penetration-2008 (needs 3 more: orange-egypt, orange-2, cairo-tower-mobile)
    @{ E="rising-penetration-2008"; W="Cairo Tower (14795997855).jpg"; S="cairo-tower-mobile-era.jpg"
       D="Cairo Tower, symbol of modern Egypt"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="rising-penetration-2008"; W="Cairo, evening view from the Tower of Cairo, Egypt, Oct 2004.jpg"; S="cairo-evening-tower-view.jpg"
       D="Evening view from Cairo Tower, 2004"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="rising-penetration-2008"; W="Cairo and Nile Skyline.jpg"; S="cairo-nile-skyline-modern.jpg"
       D="Cairo and Nile skyline, modern era"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # social-media-2009 (needs 2 more: gigi-ibrahim, revolutionary-wall-art)
    @{ E="social-media-2009"; W="Gigi Ibrahim at the 2011 Egyptian protests.jpg"; S="gigi-ibrahim-activist.jpg"
       D="Gigi Ibrahim, Egyptian activist and blogger, at 2011 protests"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="social-media-2009"; W="Egyptian Revolution - Wall Art - Free Egypt.jpg"; S="cairo-revolutionary-wall-art.jpg"
       D="Egyptian Revolution wall art - Free Egypt"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # internet-shutdown-2011 (needs 3 more: tahrir-friday, shubra, revolution-broadcast)
    @{ E="internet-shutdown-2011"; W="Tahrir Square on January 25 2011.jpg"; S="tahrir-january-25-2011.jpg"
       D="Tahrir Square on January 25, 2011 - day of the revolution"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="internet-shutdown-2011"; W="Shubra El-Kheima 20110125.jpg"; S="shubra-el-kheima-jan25.jpg"
       D="Shubra El-Kheima protests on January 25, 2011"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="internet-shutdown-2011"; W="Battle of Tahrir Square on February 2 2011.jpg"; S="tahrir-battle-feb2.jpg"
       D="Battle of Tahrir Square, February 2, 2011"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # post-shutdown-restoration-2011 (needs 4 more: tahrir-feb10, mohamed-mahmoud, tahrir-nov18, millions-feb11)
    @{ E="post-shutdown-restoration-2011"; W="Tahrir Square - February 10, 2011.png"; S="tahrir-feb10-restoration.png"
       D="Tahrir Square on February 10, 2011"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="post-shutdown-restoration-2011"; W="Graffiti Emad effat in Mohamed Mahmoud Street (cropped).jpg"; S="mohamed-mahmoud-street-cairo.jpg"
       D="Revolutionary graffiti on Mohamed Mahmoud Street, Cairo"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="post-shutdown-restoration-2011"; W="Tahrir Square on September 9 2011.jpg"; S="tahrir-september-2011.jpg"
       D="Tahrir Square on September 9, 2011"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="post-shutdown-restoration-2011"; W="Millions of protestors in Tahrir Square.jpg"; S="millions-in-tahrir-feb11.jpg"
       D="Millions of protesters in Tahrir Square"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # post-revolution-2012 (needs 5 more: cairo-aerial, tahrir-feb9, pyramids-skyline, upper-egypt, nubian)
    @{ E="post-revolution-2012"; W="Cairo Skyline (2020).jpg"; S="cairo-aerial-2013.jpg"
       D="Cairo skyline aerial view"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="post-revolution-2012"; W="Tahrir Square - February 9, 2011.png"; S="tahrir-feb9-post-revolution.png"
       D="Tahrir Square, February 9, 2011"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="post-revolution-2012"; W="Nubian village in Elephantine Island Aswan.jpg"; S="nubian-village-aswan.jpg"
       D="Nubian village on Elephantine Island, Aswan, Egypt"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="post-revolution-2012"; W="Mosque in the Nubian Village at Aswan - panoramio.jpg"; S="upper-egypt-nile-village.jpg"
       D="Mosque in Nubian Village at Aswan - Upper Egypt"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="post-revolution-2012"; W="Cairo skyline, Panoramic view, Egypt.jpg"; S="pyramids-cairo-skyline.jpg"
       D="Cairo skyline, panoramic view with pyramids"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # 4g-lte-rollout-2017 (needs 4 more: cell-tower, new-capital-banner, government-district, telegraph-form)
    @{ E="4g-lte-rollout-2017"; W="New Administrative Capital.jpg"; S="new-capital-banner-4g.jpg"
       D="New Administrative Capital of Egypt"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="4g-lte-rollout-2017"; W="The Government District, New Capital 1.jpg"; S="government-district-new-capital.jpg"
       D="Government District, New Administrative Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="4g-lte-rollout-2017"; W="Cairo Tower at night (187m. high) (14613470840).jpg"; S="cairo-tower-night-4g.jpg"
       D="Cairo Tower at night (187m high)"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="4g-lte-rollout-2017"; W="Cairo - Gezira - Cario Tower at night.JPG"; S="gezira-tower-night.jpg"
       D="Cairo Tower at night, Gezira"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # cybercrime-law-2018 (needs 5 more: parliament-protest, house-of-reps, ministry-of-justice, government-district-2, new-capital-cbd-1)
    @{ E="cybercrime-law-2018"; W="Egypt House of Representatives 2020.svg"; S="house-of-representatives-egypt.svg"
       D="Parliament of Egypt diagram"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="cybercrime-law-2018"; W="The Government District, New Capital 2.jpg"; S="government-district-new-capital-2.jpg"
       D="Government District, New Capital - view 2"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="cybercrime-law-2018"; W="Central business district, New Administrative Capital.jpg"; S="new-capital-cbd-1.jpg"
       D="Central Business District, New Administrative Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="cybercrime-law-2018"; W="Ministry of Housing (Egypt).jpg"; S="ministry-housing-egypt.jpg"
       D="Ministry of Housing building, Egypt"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="cybercrime-law-2018"; W="Ministry of Transportation (Egypt).jpg"; S="ministry-transportation-egypt.jpg"
       D="Ministry of Transportation building, Egypt"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # digital-egypt-2018 (needs 4 more: iconic-tower, green-river, stadium, grand-mosque)
    @{ E="digital-egypt-2018"; W="Iconic Tower Maquette.jpg"; S="iconic-tower-maquette.jpg"
       D="Iconic Tower maquette model, New Administrative Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="digital-egypt-2018"; W="ISS062-E-536 - View of Egypt - Madinati - New Administrative Capital of Egypt construction site - Green River Park - East of New Cairo - Al Shorouq (cropped).jpg"; S="green-river-park-new-capital.jpg"
       D="ISS view of Green River Park and New Administrative Capital construction"; A="NASA"; L="Public Domain" }
    @{ E="digital-egypt-2018"; W="The Government District, New Capital 3.jpg"; S="government-district-3-digital.jpg"
       D="Government District view 3, New Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="digital-egypt-2018"; W="Central business district 1, New Administrative Capital.jpg"; S="cbd-1-new-capital.jpg"
       D="Central Business District 1, New Administrative Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    # penetration-82-percent-2025 (needs 5 more: ministry-of-finance, nativity-cathedral, new-baris, cairo-connected, iss-egypt)
    @{ E="penetration-82-percent-2025"; W="Egypt's Nile River stretches is pictured at night from the International Space Station (iss073e0422279).jpg"; S="iss-egypt-nile-night.jpg"
       D="Egypt's Nile River at night from ISS"; A="NASA"; L="Public Domain" }
    @{ E="penetration-82-percent-2025"; W="Nighttime View of Northern Egypt and the Sinai Peninsula.jpg"; S="egypt-night-sinai-iss.jpg"
       D="Nighttime view of Northern Egypt and Sinai from space"; A="NASA"; L="Public Domain" }
    @{ E="penetration-82-percent-2025"; W="Central business district 2, New Administrative Capital.jpg"; S="new-capital-cbd-2.jpg"
       D="Central Business District 2, New Administrative Capital"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="penetration-82-percent-2025"; W="New Administrative Capital Banner.jpg"; S="new-capital-banner.jpg"
       D="New Administrative Capital banner image"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="penetration-82-percent-2025"; W="New Administrative Capital Power Plant.jpg"; S="new-capital-power-plant.jpg"
       D="New Administrative Capital power plant infrastructure"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
)

Write-Host ""
Write-Host "================================================================"
Write-Host "  IMAGE FIX SCRIPT V3 - Downloading $($FixDb.Count) replacement images"
Write-Host "================================================================"
Write-Host ""

$ok = 0; $fail = 0; $skip = 0
$total = $FixDb.Count

for ($i = 0; $i -lt $total; $i++) {
    $img = $FixDb[$i]
    $eventDir = Join-Path $ImagesDir $img.E
    if (-not (Test-Path $eventDir)) { New-Item -ItemType Directory -Path $eventDir -Force | Out-Null }
    $destRel = "images/events/$($img.E)/$($img.S)"
    $destAbs = Join-Path $ImagesDir "$($img.E)\$($img.S)"

    # Skip if already exists
    if ((Test-Path $destAbs) -and (Get-Item $destAbs).Length -gt 500) {
        Write-Host "  [$($i+1)/$total] SKIP: $destRel"
        $skip++
        continue
    }

    # Wikimedia download
    if ($img.W) {
        $thumbUrl = Get-WikiThumbUrl -WikiFile $img.W
        if ($thumbUrl) {
            $success = Download-File -Url $thumbUrl -RelDest $destRel
            if ($success) {
                $sz = [math]::Round((Get-Item $destRel).Length / 1024, 1)
                Write-Host "  [$($i+1)/$total] OK (${sz}KB): $destRel"
                $ok++
                continue
            }
        }
        Write-Host "  [$($i+1)/$total] FAILED: $($img.S) (Wiki: $($img.W))"
        $fail++
    }
}

Write-Host ""
Write-Host "================================================================"
Write-Host "  FIX COMPLETE"
Write-Host "  Downloaded: $ok  |  Cached: $skip  |  Failed: $fail"
Write-Host "================================================================"
