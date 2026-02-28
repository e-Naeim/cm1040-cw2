<#
.SYNOPSIS
    Downloads event images from Wikimedia Commons for the Egypt Internet History project.
.DESCRIPTION
    Uses the Wikimedia Commons API to resolve filenames to proper thumbnail URLs,
    then downloads via curl.exe with correct User-Agent header.
    Generates IMAGE_CHOICES.md with full attributions.
.NOTES
    Run from repo root: .\scripts\download-images.ps1
#>

$ErrorActionPreference = "Continue"
$UA = "CM1040-EgyptInternetHistory/1.0 (University of London coursework; contact@example.com) curl"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$ImagesDir = Join-Path $RepoRoot "images\events"

if (-not (Test-Path $ImagesDir)) { New-Item -ItemType Directory -Path $ImagesDir -Force | Out-Null }

# ── Resolve a Wikimedia Commons filename to a thumbnail URL via API ──
function Get-WikiThumbUrl {
    param([string]$WikiFile, [int]$Width = 800)
    # Decode percent-encoded chars first (e.g. %2C -> ,) so the API gets clean filenames
    $decoded = [System.Uri]::UnescapeDataString($WikiFile)
    # Re-encode for the URL query string (spaces -> %20, etc.) but keep commas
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

# ── Download a file via curl.exe ──
function Download-File {
    param([string]$Url, [string]$RelDest)
    # Use cmd.exe /c to avoid PowerShell's argument mangling
    $cmdLine = "curl.exe -s -f -L --max-time 60 -A `"CM1040/1.0 curl`" -o `"$RelDest`" `"$Url`""
    cmd /c $cmdLine 2>$null
    if ($LASTEXITCODE -eq 0 -and (Test-Path $RelDest) -and (Get-Item $RelDest).Length -gt 500) {
        return $true
    }
    Remove-Item $RelDest -Force -ErrorAction SilentlyContinue
    return $false
}

# ============================================================================
# IMAGE DATABASE — Era-correct, Egypt-specific Wikimedia Commons images
# Each image must be: (1) from the correct era, (2) related to Egypt,
# (3) related to the event's subject matter, (4) period-appropriate
# ============================================================================
$ImageDb = @(
    # ── ERA 1: DIAL-UP (1998–2003) ──────────────────────────────────────

    # 1. Corporatisation of Telecom Egypt (1998) — ARENTO → TE restructuring
    #    Need: late-1990s Egyptian telecom infrastructure, old phone systems
    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Old_telephone_switchboard_found_in_Cairo,_Egypt.jpg"; S="cairo-telephone-switchboard.jpg"
       D="Old manual telephone switchboard found in Cairo, Egypt — representing pre-corporatisation ARENTO-era telecom infrastructure"; A="Cosal"; L="CC BY-SA 4.0" }
    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="1901_Eastern_Telegraph_cables.png"; S="egypt-telegraph-cables-history.png"
       D="Historical chart of submarine telegraph cable routes (1901) showing Egypt's central role in global telecommunications — predecessor to modern Telecom Egypt"; A="Eastern Telegraph Company"; L="Public Domain" }
    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Telecomegypt_logo.png"; S="telecom-egypt-logo.png"
       D="Official Telecom Egypt logo — adopted after corporatisation from ARENTO in 1998"; A="Telecom Egypt"; L="Public Domain (logo)" }

    # 2. Creation of MCIT (October 1999) — Minister Ahmed Nazif
    #    Need: Ahmed Nazif himself, late-1990s Egyptian government context
    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="Ahmed_Nazif_2.jpg"; S="ahmed-nazif-mcit.jpg"
       D="Ahmed Nazif at the World Economic Forum, Davos 2007 — Egypt's first Minister of Communications and IT (1999-2004), founder of MCIT"; A="World Economic Forum"; L="CC BY-SA 2.0" }
    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="SmartVillageItida.jpg"; S="itida-building.jpg"
       D="ITIDA (IT Industry Development Agency) at Smart Village — executive IT arm of MCIT established under Nazif"; A="Roland Unger"; L="CC BY-SA 4.0" }
    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="CairoUniv.jpg"; S="cairo-university-1990s.jpg"
       D="Cairo University in the 1990s — one of the earliest Egyptian institutions connected to the internet, context for MCIT's creation"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 3. Early Internet Cafes & ISP Boom (1999–2001)
    #    Need: actual internet cafe interiors from ~2000, CRT monitors, era setup
    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Internet_cafe.jpg"; S="internet-cafe-egypt.jpg"
       D="Internet cafe at Conference Hall, Alexandria, Egypt — early internet access point with CRT monitors"; A="Moushira"; L="Public Domain" }
    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Internet_cafe_bormak.jpg"; S="internet-cafe-2000-era.jpg"
       D="Internet cafe photographed in 2000 — era-accurate depiction with CRT monitors and early 2000s computer setup"; A="Nevit"; L="CC BY-SA 3.0" }
    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Cairo_FishawyCaf%C3%A91_byDanielCsorfoly.JPG"; S="fishawy-cafe-cairo.jpg"
       D="El Fishawy Cafe in Khan el-Khalili, Cairo — iconic Egyptian cafe culture where early internet discussions flourished"; A="Daniel Csorfoly"; L="CC BY-SA 3.0" }

    # 4. Telecom Regulation Law No. 10/2003 & NTRA — government context OK
    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="The_Egyptian_parliament_building_during_9_February_(Closed).jpg"; S="egyptian-parliament.jpg"
       D="Egyptian Parliament building in Cairo — where Telecom Regulation Law No. 10/2003 was enacted"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="NTRA_Campus.jpg"; S="ntra-building.jpg"
       D="NTRA Campus — Egypt's National Telecommunications Regulatory Authority, empowered by Law 10/2003"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="Coat_of_arms_of_Egypt_%28Official%29.svg"; S="egypt-coat-of-arms.png"
       D="Coat of Arms of Egypt (Eagle of Saladin) — official state emblem appearing on all legislation"; A="Government of Egypt"; L="Public Domain" }

    # 5. The Free Internet Model (January 2002) — dial-up modems, no subscription
    #    Need: actual 56K modems that Egyptian users would have used for dial-up
    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="Analog_Modem_56K.jpg"; S="56k-analog-modem.jpg"
       D="Analog 56K dial-up modem from early 2000s — exact technology Egyptian users used with the Free Internet Model (local call charges only)"; A="Digitalsignal"; L="CC BY-SA 3.0" }
    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="US_Robotics_56K_Modem_Front.JPG"; S="us-robotics-56k-modem.jpg"
       D="US Robotics 56K modem — ubiquitous dial-up modem brand of the era, used by Egyptian Free Internet subscribers"; A="Xiaowei"; L="CC BY 3.0" }
    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="External_33.6k_serial_dial-up_modem.jpg"; S="external-dialup-modem.jpg"
       D="External serial port dial-up modem — under Egypt's Free Internet Model, users needed only a modem and local phone call"; A="Frunze103"; L="CC0 (Public Domain)" }

    # 6. Internet Penetration Reaches 5% (2003–2004) — statistics, early 2000s Egypt
    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="InternetPenetrationWorldMap.svg"; S="internet-penetration-map.png"
       D="World internet penetration map — Egypt reached 5% by 2004"; A="Jeff Ogden (W163)"; L="CC BY-SA 3.0" }
    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="Internet_users_per_100_inhabitants_ITU.svg"; S="internet-users-itu-chart.png"
       D="ITU chart of internet users per 100 inhabitants — Egypt reaching 5% milestone in 2004"; A="ITU"; L="Public Domain" }
    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="Cairo_Skyline_-_2676086921.jpg"; S="cairo-skyline-nile.jpg"
       D="Cairo skyline from the Nile — home to the majority of Egypt's early internet users in 2003-2004"; A="Wikimedia Commons"; L="CC BY-SA 2.0" }

    # ── ERA 2: BROADBAND (2004–2011) ────────────────────────────────────

    # 7. ADSL Commercial Launch (2004) — actual ADSL modems from 2004-2005
    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="Alcatel_SpeedTouch_Pro_2005-01-12.jpg"; S="alcatel-speedtouch-adsl.jpg"
       D="Alcatel SpeedTouch Pro ADSL modem (photographed January 2005) — widely used ADSL modem in Egypt's 2004 Broadband Initiative"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="Zyxel_ADSL_router_20041002.jpg"; S="zyxel-adsl-router-2004.jpg"
       D="ZyxEL ADSL router (photographed October 2004) — broadband router from the exact year of Egypt's ADSL commercial launch"; A="J. Mas"; L="CC BY-SA 3.0" }
    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="ADSL_modem_router_internals_labeled.jpg"; S="adsl-modem-internals.jpg"
       D="ADSL modem/router internals with labeled components — the broadband technology deployed across Egypt from 2004"; A="Sergei Frolov"; L="CC BY-SA 3.0" }

    # 8. PC for Every Home Initiative (2004–2006) — mid-2000s desktop PCs
    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Compaq_Presario_5000.jpg"; S="compaq-desktop-2004.jpg"
       D="Compaq Presario 5000 desktop PC — representative of affordable consumer PCs distributed through Egypt's PC for Every Home initiative (2004-2006)"; A="Erickarroqui"; L="CC BY 3.0" }
    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Computer_lab_in_Jalalabad.jpg"; S="computer-lab-developing-world.jpg"
       D="Computer lab with PCs in the developing world — similar to Egyptian government computer access centres established under the PC for Every Home programme"; A="Todd Huffman"; L="CC BY 2.0" }
    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Nile_University.jpg"; S="nile-university-tech.jpg"
       D="Nile University at Smart Village — Egyptian tech education supporting the PC for Every Home and broadband initiatives"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 9. Submarine Cable Upgrades (2005–2008) — maps and Suez Canal
    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="SEA-ME-WE-3-Route.png"; S="sea-me-we-3-route.png"
       D="SEA-ME-WE-3 submarine cable route map — passing through Suez, Egypt, connecting Europe to Asia"; A="J.P.Lon"; L="Public Domain" }
    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="Suez_Canal,_Egypt_(satellite_view).jpg"; S="suez-canal-satellite.jpg"
       D="Suez Canal, Egypt satellite view — submarine fibre-optic cables follow this route between Mediterranean and Red Sea"; A="Hodoyoshi satellite"; L="CC BY-SA 4.0" }
    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="Submarine_cable_map_umap.png"; S="submarine-cable-world-map.png"
       D="World submarine cable map — Egypt is a critical hub with 17+ cable systems landing at Alexandria, Port Said, Suez"; A="OpenStreetMap"; L="CC BY-SA 2.0" }

    # 10. Rising Internet Penetration to 24% (2008–2010) — mobile phones era
    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="Mobile_Phone_Evolution_1992_-_2014.jpg"; S="mobile-phone-evolution.jpg"
       D="Mobile phone evolution 1992-2014 — showing Nokia and early smartphone devices used in Egypt's 2008-2010 mobile boom era"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="Mobile_phone_subscribers_per_100_inhabitants_1997-2007_ITU.png"; S="mobile-subscribers-itu.png"
       D="ITU chart of mobile subscribers per 100 inhabitants (1997-2007) — Egypt's explosive mobile adoption reaching 24% internet penetration"; A="ITU"; L="Public Domain" }
    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="Nokia-e90-fixed.jpg"; S="nokia-e90-smartphone.jpg"
       D="Nokia E90 Communicator (2007) — mobile internet device popular during Egypt's internet penetration rise to 24%"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 11. Social Media & Political Organising (2009–2011) — Tahrir protests
    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Tahrir_Square_during_8_February_2011.jpg"; S="tahrir-feb8-social.jpg"
       D="Tahrir Square, Cairo, 8 February 2011 — social media coordinated mass gathering via Facebook and Twitter"; A="Mona"; L="CC BY 2.0" }
    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Crowd_in_Midan_El-Tahrird_During_the_2011_Egyptian_Protests.jpg"; S="tahrir-crowd-2011.jpg"
       D="Massive crowd in Midan El-Tahrir during 2011 Egyptian protests — organised through social media platforms"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Tahrir_Square_on_July_29_2011.jpg"; S="tahrir-july-2011.jpg"
       D="Tahrir Square on July 29, 2011 — Friday of Unity protest, social media era"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 12. January 2011 Internet Shutdown — contemporary photos + data viz
    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Tahrir_Square_during_8_February_2011.jpg"; S="tahrir-feb8-2011.jpg"
       D="Tahrir Square, Cairo, 8 February 2011 — protests continued despite internet blackout"; A="Mona"; L="CC BY 2.0" }
    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Internet_blackholes.svg"; S="internet-blackholes-map.png"
       D="Map of internet blackholes — Egypt went completely dark on 27 January 2011, 88% of routes withdrawn"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Tahrir_Square_on_November_18.jpg"; S="tahrir-november-2011.jpg"
       D="Tahrir Square aerial view, November 2011 — aftermath of the unprecedented internet shutdown"; A="Wikimedia Commons"; L="CC BY 2.0" }

    # 13. Post-Shutdown Internet Restoration (February 2011) — celebrations
    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tahrir_Square_on_February11.png"; S="tahrir-celebration-feb11.png"
       D="Tahrir Square celebrations on 11 February 2011 — internet restored on 2 February after 5-day blackout"; A="Jonathan Rashad"; L="CC BY 2.0" }
    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tahrir_Square_-_February_10,_2011.png"; S="tahrir-feb10-2011.png"
       D="Tahrir Square, Cairo, 10 February 2011 — internet had been restored 8 days prior"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tear_gas_chaos_by_the_Costa_Cafe_on_Mohamed_Mahmoud_Street_(7620046766).jpg"; S="cairo-protests-2011.jpg"
       D="Mohamed Mahmoud Street, Cairo during 2011 protests — post-shutdown reconnection era"; A="Wikimedia Commons"; L="CC BY 2.0" }

    # ── ERA 3: MOBILE & DIGITAL (2012–PRESENT) ─────────────────────────

    # 14. Post-Revolution Internet Renaissance (2012–2014) — mobile broadband
    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="World-Wide-Smartphone-Market-Share.png"; S="smartphone-market-share.png"
       D="Worldwide smartphone market share chart — smartphones drove Egypt's post-revolution internet renaissance as penetration rose from 24% to 34%"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Cellular_network_standards_and_generation_timeline.svg"; S="cellular-network-timeline.png"
       D="Cellular network standards timeline showing 3G/4G evolution — Egypt's mobile broadband became primary internet access method post-2012"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Cairo_Tower_and_Qasr_El_Nil_Bridge.jpg"; S="cairo-tower-nile.jpg"
       D="Cairo Tower and Qasr El Nil Bridge — modern Cairo's mobile internet era, 2012-2014"; A="Wikimedia Commons"; L="CC BY 2.0" }

    # 15. 4G/LTE Rollout (2017) — WE brand, Egyptian cell infrastructure
    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="We_logo.svg"; S="we-telecom-logo.png"
       D="WE (Telecom Egypt) brand logo — Egypt's fourth mobile operator launched September 2017 with 4G LTE"; A="Telecom Egypt"; L="Public Domain (logo)" }
    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="Telecom_Egypt_Smart_Village_building_3.jpg"; S="te-4g-building.jpg"
       D="Telecom Egypt building at Smart Village — WE 4G mobile operator headquarters, 2017"; A="Mohamed Ouda"; L="CC BY-SA 4.0" }
    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="20111111_Egypt_0177_highway_to_Alexandria.jpg"; S="egypt-palm-cell-tower.jpg"
       D="Cell tower camouflaged as palm tree on Egyptian highway — 4G/LTE infrastructure deployed across Egypt in 2017"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 16. Cybercrime Law No. 175 of 2018 — Egyptian parliament
    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="Sit-in_outside_Egyptian_parliament.jpg"; S="parliament-protest.jpg"
       D="Outside Egyptian Parliament — where Cybercrime Law 175 was debated amid criticism from human rights groups"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="The_Egyptian_parliament_building_during_9_February_(Closed).jpg"; S="parliament-building.jpg"
       D="Egyptian Parliament building in Cairo — legislature that enacted Law No. 175 of 2018"; A="Wikimedia Commons"; L="CC BY 2.0" }
    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="Coat_of_arms_of_Egypt_%28Official%29.svg"; S="egypt-emblem-law.png"
       D="Coat of Arms of Egypt — official emblem on the Cybercrime Law No. 175 of 2018"; A="Government of Egypt"; L="Public Domain" }

    # 17. Digital Egypt Strategy (2018–2023) — New Administrative Capital
    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Central_business_district_2,_New_Administrative_Capital.jpg"; S="new-capital-cbd.jpg"
       D="Central Business District, Egypt's New Administrative Capital — centrepiece of the Digital Egypt smart city strategy"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Iconic_Tower_Egypt.jpg"; S="iconic-tower-egypt.jpg"
       D="Iconic Tower, New Administrative Capital — tallest building in Africa, symbol of Digital Egypt's ICT vision"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="SmartVillageThinkTank.jpg"; S="smart-village-think-tank.jpg"
       D="Think Tank building at Smart Village — Egypt's Digital Egypt innovation and technology hub"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 18. FTTH Expansion (2020–2025) — fibre optic infrastructure
    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       W="Telecom_Egypt_Smart_Village_building_2.jpg"; S="te-ftth-building.jpg"
       D="Telecom Egypt building at Smart Village — leading Egypt's massive FTTH fibre rollout to 6 million households"; A="Mohamed Ouda"; L="CC BY-SA 4.0" }
    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       W="Suez_Canal,_Egypt_(satellite_view).jpg"; S="suez-canal-fibre-route.jpg"
       D="Suez Canal satellite view — international fibre cables enter Egypt here, backbone of FTTH expansion"; A="Hodoyoshi satellite"; L="CC BY-SA 4.0" }
    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       W="Raya_-_Smart_Village_(1).JPG"; S="raya-fibre-tech.jpg"
       D="Raya tech campus at Smart Village — Egyptian telecom and fibre infrastructure provider"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 19. 5G Trials & Licensing (2021–2025) — New Capital + Cairo Tower
    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       W="Iconic_Tower_Egypt.jpg"; S="iconic-tower-5g.jpg"
       D="Iconic Tower, New Administrative Capital — 5G-connected smart city infrastructure, Egypt's first 5G licence issued 2024"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       W="Cairo_Tower_(14795997855).jpg"; S="cairo-tower-5g.jpg"
       D="Cairo Tower — landmark in 5G trial coverage area, Egypt preparing for 2025-2026 commercial deployment"; A="Wikimedia Commons"; L="CC BY-SA 2.0" }
    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       W="Telecom_Egypt_-_Smart_Village.jpg"; S="te-5g-smart-village.jpg"
       D="Telecom Egypt at Smart Village — secured first Egyptian 5G spectrum licence for $150 million in 2024"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    # 20. Internet Penetration Reaches 82% (2025) — modern Cairo
    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Cairo_Skyline_(2020).jpg"; S="cairo-modern-skyline.jpg"
       D="Modern Cairo skyline (2020) — 96 million internet users by 2025, 82% penetration"; A="Wikimedia Commons"; L="CC BY-SA 4.0" }
    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Pyramids_of_Giza,_Egypt_-_Cairo_skyline_in_the_background_-_panoramio.jpg"; S="giza-cairo-skyline.jpg"
       D="Pyramids of Giza with modern Cairo skyline — ancient heritage meets 82% digital connectivity in 2025"; A="Wikimedia Commons"; L="CC BY 3.0" }
    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Aerial_view,_Cairo_(20130330-DSC04096).jpg"; S="cairo-aerial-modern.jpg"
       D="Aerial view of modern Cairo — Egypt's 96 million internet users across a connected cityscape"; A="Wikimedia Commons"; L="CC BY-SA 3.0" }
)

# ============================================================================
# MAIN DOWNLOAD LOOP
# ============================================================================

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  IMAGE DOWNLOADER — Egypt Internet History" -ForegroundColor Cyan
Write-Host "  Step 1: Resolve URLs via Wikimedia API" -ForegroundColor Cyan
Write-Host "  Step 2: Download via curl.exe" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

$ok = 0; $fail = 0; $skip = 0
$citations = @()
$total = $ImageDb.Count
$current = 0

foreach ($img in $ImageDb) {
    $current++
    $eventDir = Join-Path $ImagesDir $img.E
    if (-not (Test-Path $eventDir)) {
        New-Item -ItemType Directory -Path $eventDir -Force | Out-Null
    }

    # Relative path with forward slashes for curl.exe compatibility
    $relPath = "images/events/$($img.E)/$($img.S)"
    $absPath = Join-Path $ImagesDir "$($img.E)\$($img.S)"

    # Skip cached
    if ((Test-Path $absPath) -and (Get-Item $absPath).Length -gt 500) {
        Write-Host "  [$current/$total] SKIP: $relPath" -ForegroundColor DarkGray
        $skip++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$img.W; Status="OK (cached)"
        }
        continue
    }

    # Step 1: Resolve via API
    Write-Host "  [$current/$total] " -ForegroundColor DarkGray -NoNewline
    $thumbUrl = Get-WikiThumbUrl -WikiFile $img.W
    Start-Sleep -Seconds 1

    if (-not $thumbUrl) {
        Write-Host "NOT FOUND: $($img.W)" -ForegroundColor Red
        $fail++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$img.W; Status="FAILED (not found)"
        }
        continue
    }

    # Step 2: Download using relative path
    $success = Download-File -Url $thumbUrl -RelDest $relPath
    Start-Sleep -Seconds 2

    if ($success) {
        $sizeKB = [math]::Round((Get-Item $relPath).Length / 1024, 1)
        Write-Host "OK ($($sizeKB)KB): $relPath" -ForegroundColor Green
        $ok++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$img.W; Status="OK"
        }
    }
    else {
        Write-Host "DOWNLOAD FAILED: $($img.S)" -ForegroundColor Red
        $fail++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$img.W; Status="FAILED (download)"
        }
    }
}

# ============================================================================
# GENERATE IMAGE_CHOICES.MD
# ============================================================================

$md = @"
# Image Choices — Egypt Internet History

**Generated**: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
**Downloaded**: $ok | **Cached**: $skip | **Failed**: $fail

Browse ``images/events/<event-id>/`` folders, pick the best image for each event,
then update ``imageUrl`` and ``imageCredit`` in ``data/data.json``.

---

"@

$lastEvent = ""
foreach ($c in $citations) {
    if ($c.EventId -ne $lastEvent) {
        $lastEvent = $c.EventId
        $md += "`n## $($c.Title)`n"
        $md += "**Event ID**: ``$($c.EventId)```n`n"
        $md += "| Filename | Description | Author | License | Status |`n"
        $md += "|----------|-------------|--------|---------|--------|`n"
    }
    $md += "| ``$($c.File)`` | $($c.Desc) | $($c.Author) | $($c.License) | $($c.Status) |`n"
}

$md += @"

---

## How to Use

1. Browse ``images/events/<event-id>/`` folders and open each image
2. Choose the best one for each event
3. Copy/rename chosen image to match the filename in ``data/data.json``
4. Move to ``images/events/`` root
5. Update ``imageCredit`` in ``data/data.json``
6. Delete the event subfolders when done

## License Key

| Code | Meaning |
|------|---------|
| CC BY 2.0 / 3.0 / 4.0 | Creative Commons Attribution — credit the author |
| CC BY-SA 2.0 / 3.0 / 4.0 | Creative Commons Attribution-ShareAlike |
| Public Domain | No restrictions |
| LGPL | GNU Lesser General Public License |
"@

Set-Content -Path (Join-Path $ImagesDir "IMAGE_CHOICES.md") -Value $md -Encoding UTF8
$citations | ConvertTo-Json -Depth 3 | Set-Content -Path (Join-Path $ImagesDir "citations.json") -Encoding UTF8

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  COMPLETE" -ForegroundColor Cyan
Write-Host "  Downloaded: $ok  |  Cached: $skip  |  Failed: $fail" -ForegroundColor $(if ($fail -gt 0) { "Yellow" } else { "Green" })
Write-Host "  Guide: images/events/IMAGE_CHOICES.md" -ForegroundColor White
Write-Host "================================================================" -ForegroundColor Cyan
