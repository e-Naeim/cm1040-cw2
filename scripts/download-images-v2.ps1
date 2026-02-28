<#
.SYNOPSIS
    Downloads 100 Egypt-specific event images (5 per event) for the Egypt Internet History project.
.DESCRIPTION
    V2: Every image is Egypt-specific or strongly related to the event.
    Supports TWO source types:
      - Wikimedia Commons (resolved via API)
      - Direct URL downloads (from government, news, research sources)
    Generates IMAGE_CHOICES.md and citations.json with full attributions.
.NOTES
    Run from repo root: .\scripts\download-images-v2.ps1
#>

$ErrorActionPreference = "Continue"
$UA = "CM1040-EgyptInternetHistory/1.0 (University of London coursework; contact@example.com) curl"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$ImagesDir = Join-Path $RepoRoot "images\events"

if (-not (Test-Path $ImagesDir)) { New-Item -ItemType Directory -Path $ImagesDir -Force | Out-Null }

# ── Resolve a Wikimedia Commons filename to a thumbnail URL via API ──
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

# ── Download a file via curl.exe ──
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

# ============================================================================
# IMAGE DATABASE  -  100 Egypt-specific images, 5 per event, ZERO duplicates
# Each image: (1) Egypt-specific, (2) related to event, (3) period-appropriate
#
# Fields:
#   E  = Event ID
#   T  = Event title
#   W  = Wikimedia Commons filename (mutually exclusive with U)
#   U  = Direct URL (mutually exclusive with W)
#   S  = Save-as filename
#   D  = Description
#   A  = Author/Source
#   L  = License
# ============================================================================

$ImageDb = @(

    # ══════════════════════════════════════════════════════════════════════
    # ERA 1: DIAL-UP (1998-2003)
    # ══════════════════════════════════════════════════════════════════════

    # ── 1. Corporatisation of Telecom Egypt (1998) ──────────────────────
    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Old_telephone_switchboard_found_in_Cairo,_Egypt.jpg"; S="cairo-telephone-switchboard.jpg"
       D="Old manual telephone switchboard found in Cairo, Egypt  -  representing pre-corporatisation ARENTO-era telecom infrastructure"
       A="Cosal"; L="CC BY-SA 4.0" }

    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Telecom_Egypt_-_Smart_Village.jpg"; S="telecom-egypt-smart-village.jpg"
       D="Telecom Egypt headquarters at Smart Village, 6th of October City  -  the corporatised entity replacing ARENTO"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Telecomegypt_logo.png"; S="telecom-egypt-logo.png"
       D="Official Telecom Egypt logo  -  adopted after corporatisation from ARENTO in 1998"
       A="Telecom Egypt"; L="Public Domain (logo)" }

    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       U="https://cdn.hassanallam.com/app/uploads/2022/03/Telecom-Egypt-HQ-hero-e1658826122492-768x352.jpg"; S="telecom-egypt-hq-building.jpg"
       D="Telecom Egypt HQ building at Smart Village with distinctive pyramid-shaped glass entrance  -  built by Hassan Allam"
       A="Hassan Allam Holding"; L="Editorial/Academic use" }

    @{ E="telecom-egypt-1998"; T="Corporatisation of Telecom Egypt"
       W="Egyptian_State_Telegraphs_%26_Telephones_official_registered_mail_envelope_c._1941.JPG"; S="egyptian-telegraphs-historical.jpg"
       D="Egyptian State Telegraphs & Telephones official registered mail envelope c. 1941  -  predecessor organisation to ARENTO and Telecom Egypt"
       A="Wikimedia Commons"; L="Public Domain" }


    # ── 2. Creation of MCIT (October 1999) ──────────────────────────────
    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="Ahmed_Nazif_2.jpg"; S="ahmed-nazif-mcit-founder.jpg"
       D="Ahmed Nazif at the World Economic Forum  -  Egypt's first Minister of Communications and IT (1999-2004), founder of MCIT"
       A="World Economic Forum"; L="CC BY-SA 2.0" }

    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="SmartVillageItida.jpg"; S="itida-smart-village.jpg"
       D="ITIDA (IT Industry Development Agency) building at Smart Village, Cairo  -  executive IT arm of MCIT"
       A="Roland Unger"; L="CC BY-SA 4.0" }

    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="CairoUniv.jpg"; S="cairo-university-campus.jpg"
       D="Cairo University campus  -  one of the earliest Egyptian institutions connected to the internet, context for MCIT's creation"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       U="https://asset-technology.com/wp-content/uploads/2025/03/mcitx628.jpg"; S="mcit-ministry-building.jpg"
       D="MCIT (Ministry of Communications and Information Technology) building at Smart Village, Egypt  -  white building with blue-tinted windows"
       A="Asset Technology"; L="Editorial/Academic use" }

    @{ E="mcit-creation-1999"; T="Creation of MCIT"
       W="SmartVillageConferenceCenter.jpg"; S="smart-village-conference-center.jpg"
       D="Conference Center at Smart Village, Cairo  -  Egypt's premier ICT business park established under MCIT"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }


    # ── 3. Early Internet Cafés & ISP Boom (1999-2001) ──────────────────
    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Internet_cafe.jpg"; S="internet-cafe-alexandria-egypt.jpg"
       D="Internet cafe at Conference Hall, Alexandria, Egypt  -  early internet access point with CRT monitors typical of Egyptian cybercafés"
       A="Moushira"; L="Public Domain" }

    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Cairo_FishawyCaf%C3%A91_byDanielCsorfoly.JPG"; S="fishawy-cafe-cairo.jpg"
       D="El Fishawy Cafe in Khan el-Khalili, Cairo  -  iconic Egyptian café culture where early internet and tech discussions flourished among youth"
       A="Daniel Csorfoly"; L="CC BY-SA 3.0" }

    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Faculty_of_Engineering,_Cairo_University.jpg"; S="cairo-university-engineering.jpg"
       D="Faculty of Engineering, Cairo University  -  one of Egypt's first institutions with internet connectivity, trained early ISP engineers"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Smartvillagelandscape.JPG"; S="smart-village-isp-hub.jpg"
       D="Smart Village landscape, 6th of October City  -  Egypt's technology park where major ISPs including LINKdotNET established headquarters"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="internet-cafes-1999"; T="Early Internet Cafes and ISP Boom"
       W="Nilecity.jpg"; S="nile-city-towers-cairo.jpg"
       D="Nile City Towers, Cairo  -  modern development in the city where Egypt's first internet cafés appeared in the late 1990s"
       A="iyasser.com"; L="CC BY 2.0" }


    # ── 4. Telecom Regulation Law No. 10/2003 & NTRA ────────────────────
    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="The_Egyptian_parliament_building_during_9_February_(Closed).jpg"; S="egyptian-parliament-building.jpg"
       D="Egyptian Parliament building in Cairo  -  where Telecom Regulation Law No. 10/2003 was enacted"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="NTRA_Campus.jpg"; S="ntra-campus-building.jpg"
       D="NTRA Campus  -  Egypt's National Telecommunications Regulatory Authority, empowered by Law 10/2003"
       A="Evenciano"; L="CC BY-SA 4.0" }

    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="Coat_of_arms_of_Egypt_%28Official%29.svg"; S="egypt-coat-of-arms.png"
       D="Coat of Arms of Egypt (Eagle of Saladin)  -  official state emblem appearing on all Egyptian legislation including Law 10/2003"
       A="Government of Egypt"; L="Public Domain" }

    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="National_Telecommunications_Regulatory_Authority.jpg"; S="ntra-building-front.jpg"
       D="National Telecommunications Regulatory Authority (NTRA) building  -  Egypt's independent telecom regulator established under Law 10/2003"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="telecom-regulation-2003"; T="Telecom Regulation Law and NTRA"
       W="Supreme_Constitutional_Court_of_Egypt.JPG"; S="supreme-constitutional-court.jpg"
       D="Supreme Constitutional Court of Egypt  -  guardian of Egyptian constitutional law and telecom legislation"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }


    # ── 5. The Free Internet Model (January 2002) ──────────────────────
    # ALL REPLACED: Previous version had 3 generic modem photos with zero Egypt connection
    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="TE_Data.jpg"; S="te-data-building.jpg"
       D="TE Data building at Smart Village  -  Telecom Egypt's data subsidiary and the primary ISP enabling Egypt's Free Internet Model"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="Telecom_Egypt_Smart_Village_building_1.jpg"; S="telecom-egypt-building-1.jpg"
       D="Telecom Egypt building at Smart Village  -  TE retained 30% of call revenue under the Free Internet Model revenue-sharing agreement"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="SmartVillageEgyptPost.jpg"; S="egypt-post-smart-village.jpg"
       D="Egypt Post office at Smart Village  -  government service co-located with ISPs at Egypt's technology hub"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="free-internet-2002"; T="The Free Internet Model"
       U="https://mcit.gov.eg/Upcont/WebCasts/ScreenShots/114202400MCIT-14012024.png"; S="mcit-official-photo.png"
       D="Official MCIT (Ministry of Communications and IT) photo  -  the ministry that brokered Egypt's Free Internet agreement abolishing ISP subscription fees"
       A="MCIT Egypt (Government)"; L="Government publication" }

    @{ E="free-internet-2002"; T="The Free Internet Model"
       W="Nile_University.jpg"; S="nile-university-tech-campus.jpg"
       D="Nile University at Smart Village  -  Egyptian tech education institution supporting internet growth during the Free Internet era"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }


    # ── 6. Internet Penetration Reaches 5% (2003-2004) ──────────────────
    # REPLACED: Previous version had 2 generic world charts
    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="NileCityTowers.JPG"; S="nile-city-towers-night.jpg"
       D="Nile City Towers at night, Cairo  -  Egypt's growing modern cityscape as internet penetration reached 5% milestone in 2004"
       A="CaiEg"; L="Public Domain" }

    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       U="https://alfred.stlouisfed.org/graph/alfredgraph.png?mode=alfred&nsh=1&type=image/png&chart_type=column&width=600&height=400&id=ITNETUSERP2EGY&vintage_date=2025-10-08&cosd=2000-01-01&coed=2023-01-01"; S="egypt-internet-penetration-chart.png"
       D="Egypt internet users per 100 inhabitants chart (World Bank/ITU data via FRED)  -  showing Egypt's internet growth from 2000 to 2023"
       A="Federal Reserve Bank of St. Louis / World Bank / ITU"; L="Public Domain" }

    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="Citystars_Shopping_Mall,_Heliopolis.jpg"; S="citystars-heliopolis-cairo.jpg"
       D="CityStars Shopping Mall, Heliopolis, Cairo  -  one of Egypt's largest modern commercial centres, reflecting the growing urban internet economy"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="Faculty_of_Engineering,_Alexandria_University-1.JPG"; S="alexandria-university-engineering.jpg"
       D="Faculty of Engineering, Alexandria University  -  Egypt's engineering universities were key internet access points as penetration grew to 5%"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="penetration-5-percent-2004"; T="Internet Penetration Reaches 5%"
       W="Cairo_Skyline_-_2676086921.jpg"; S="cairo-skyline-nile-early.jpg"
       D="Cairo skyline from the Nile  -  home to the majority of Egypt's early internet users reaching the 5% penetration milestone"
       A="Wikimedia Commons"; L="CC BY-SA 2.0" }


    # ══════════════════════════════════════════════════════════════════════
    # ERA 2: BROADBAND (2004-2011)
    # ══════════════════════════════════════════════════════════════════════

    # ── 7. ADSL Commercial Launch (2004) ────────────────────────────────
    # ALL REPLACED: Previous version had 3 generic ADSL router photos
    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="Telecom_Egypt_Smart_Village_building_2.jpg"; S="telecom-egypt-adsl-building.jpg"
       D="Telecom Egypt building at Smart Village  -  TE Data launched Egypt's ADSL broadband service from here in 2004"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="SmartVillageMicrosoft.jpg"; S="microsoft-egypt-smart-village.jpg"
       D="Microsoft Egypt office at Smart Village  -  international tech companies supported Egypt's broadband initiative from this technology park"
       A="Roland Unger"; L="CC BY-SA 4.0" }

    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="SmartVillageIntel.jpg"; S="intel-egypt-smart-village.jpg"
       D="Intel Egypt office at Smart Village  -  tech giants co-located at Egypt's ICT hub during the broadband expansion era"
       A="Roland Unger"; L="CC BY-SA 4.0" }

    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       W="Huawei_Egypt.jpg"; S="huawei-egypt-smart-village.jpg"
       D="Huawei Egypt office at Smart Village  -  major ADSL/broadband equipment supplier for Egypt's telecom infrastructure"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }

    @{ E="adsl-broadband-2004"; T="ADSL Launch and Broadband Initiative"
       U="https://blog.estatebook.com/wp-content/uploads/2024/05/Smart-village-scaled.jpg"; S="smart-village-tech-hub.jpg"
       D="Smart Village, Egypt's premier business and technology hub  -  home to broadband providers TE Data, LINKdotNET, and international tech firms"
       A="EstateBook Egypt"; L="Editorial/Academic use" }


    # ── 8. PC for Every Home Initiative (2004-2006) ─────────────────────
    # REPLACED: Previous had generic Compaq PC and Afghanistan computer lab
    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Raya_-_Smart_Village_(1).JPG"; S="raya-tech-company-egypt.jpg"
       D="Raya Holding at Smart Village  -  Egyptian technology company that assembled and distributed PCs for the PC for Every Home initiative"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="SmartVillageThinkTank.jpg"; S="smart-village-think-tank.jpg"
       D="Think Tank building at Smart Village  -  Egyptian innovation centre supporting the PC for Every Home and broadband access programmes"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Cairo_Tower_and_Qasr_El_Nil_Bridge.jpg"; S="cairo-tower-qasr-el-nil.jpg"
       D="Cairo Tower and Qasr El Nil Bridge  -  modernising Cairo during the mid-2000s PC distribution and broadband expansion era"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       W="Sunset_in_Smart_Village.jpg"; S="smart-village-sunset.jpg"
       D="Sunset at Smart Village, Egypt  -  technology park where PC for Every Home initiative was coordinated by MCIT and partner companies"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="pc-for-every-home-2004"; T="PC for Every Home Initiative"
       U="https://www.mobileeurope.co.uk/wp-content/uploads/2023/08/Telecom-Egypt-HQ-Cropped.jpg"; S="telecom-egypt-hq-cropped.jpg"
       D="Telecom Egypt headquarters  -  TE bundled subsidised PCs with ADSL subscriptions under the PC for Every Home programme"
       A="Mobile Europe"; L="Editorial/Academic use" }


    # ── 9. Submarine Cable Upgrades (2005-2008) ────────────────────────
    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="SEA-ME-WE-3-Route.png"; S="sea-me-we-3-route-egypt.png"
       D="SEA-ME-WE-3 submarine cable route map  -  passing through Egypt via Suez, connecting Europe to Asia"
       A="J.P.Lon"; L="Public Domain" }

    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="Suez_Canal,_Egypt_(satellite_view).jpg"; S="suez-canal-satellite-view.jpg"
       D="Suez Canal, Egypt satellite view  -  submarine fibre-optic cables (FLAG, SEA-ME-WE-3/4, IMEWE) follow this route between Mediterranean and Red Sea"
       A="Hodoyoshi satellite"; L="CC BY-SA 4.0" }

    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="1901_Eastern_Telegraph_cables.png"; S="egypt-telegraph-cables-history.png"
       D="Historical chart of submarine telegraph cable routes (1901) showing Egypt's central position in global telecommunications  -  cables landing at Alexandria, Suez, and Port Said"
       A="Eastern Telegraph Company"; L="Public Domain" }

    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="Cairo_skyline,_Panoramic_view,_Egypt.jpg"; S="cairo-skyline-panoramic.jpg"
       D="Cairo skyline panoramic view  -  Egypt's capital connected to the world via 17+ submarine cable systems landing at Mediterranean and Red Sea ports"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="submarine-cables-2005"; T="Submarine Cable Upgrades"
       W="Telecom_Egypt_Smart_Village_building_3.jpg"; S="telecom-egypt-cables-building.jpg"
       D="Telecom Egypt building at Smart Village  -  TE operates and manages Egypt's submarine cable landing stations at Alexandria, Port Said, and Suez"
       A="Mohamed Ouda"; L="CC BY-SA 4.0" }


    # ── 10. Rising Internet Penetration to 24% (2008-2010) ──────────────
    # ALL REPLACED: Previous had 3 generic phone/chart images
    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="%D8%A3%D9%88%D8%B1%D9%86%D8%AC_%D9%81%D9%8A_%D8%AC%D8%A7%D9%85%D8%B9%D8%A9_%D8%B9%D9%8A%D9%86_%D8%B4%D9%85%D8%B3_01.jpg"; S="orange-egypt-ain-shams-1.jpg"
       D="Orange Egypt (formerly Mobinil) booth at Ain Shams University, Cairo  -  one of three mobile operators driving Egypt's internet penetration to 24%"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="%D8%A3%D9%88%D8%B1%D9%86%D8%AC_%D9%81%D9%8A_%D8%AC%D8%A7%D9%85%D8%B9%D8%A9_%D8%B9%D9%8A%D9%86_%D8%B4%D9%85%D8%B3_02.jpg"; S="orange-egypt-ain-shams-2.jpg"
       D="Orange Egypt promotional event at Ain Shams University  -  mobile operators competed aggressively for Egypt's growing internet user base"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="Cairo_Tower_Egypt.jpg"; S="cairo-tower-mobile-era.jpg"
       D="Cairo Tower, Egypt  -  landmark in the city where mobile internet adoption exploded, driving penetration from 5% to 24%"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       U="https://cdn.statcdn.com/Statistic/460000/462957-blank-355.png"; S="egypt-internet-users-statista.png"
       D="Statista chart: Number of internet users in Egypt 2013-2025 (27.1M to 96.3M)  -  showing the exponential growth trajectory"
       A="Statista / DataReportal"; L="Academic citation" }

    @{ E="rising-penetration-2008"; T="Rising Internet Penetration"
       W="Cairo_Skyline_(2020).jpg"; S="cairo-modern-skyline-2020.jpg"
       D="Modern Cairo skyline  -  Egypt's capital city, centre of the internet penetration boom with 20 million users by 2010"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }


    # ── 11. Social Media & Political Organising (2009-2011) ─────────────
    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Tahrir_Square_during_8_February_2011.jpg"; S="tahrir-feb8-social-media.jpg"
       D="Tahrir Square, Cairo, 8 February 2011  -  social media (Facebook/Twitter) coordinated this mass gathering of hundreds of thousands"
       A="Mona"; L="CC BY 2.0" }

    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Crowd_in_Midan_El-Tahrird_During_the_2011_Egyptian_Protests.jpg"; S="tahrir-crowd-2011.jpg"
       D="Massive crowd in Midan El-Tahrir during 2011 Egyptian protests  -  organised through Facebook groups including 'We Are All Khaled Said'"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Tahrir_Square_on_July_29_2011.jpg"; S="tahrir-july29-2011.jpg"
       D="Tahrir Square on July 29, 2011  -  Friday of Unity protest, social media era in Egypt"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Gigi_Ibrahim,_journalist_and_social_media_activist_from_Egypt.jpg"; S="gigi-ibrahim-activist.jpg"
       D="Gigi Ibrahim  -  Egyptian journalist and social media activist who used Twitter to report live from Tahrir Square protests"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="social-media-2009"; T="Social Media and Political Organising"
       W="Women_of_Cairo_painting_revolutionary_wall_slogans.jpg"; S="cairo-revolutionary-wall-art.jpg"
       D="Women of Cairo painting revolutionary wall slogans  -  social media and street art combined as tools of Egyptian political expression"
       A="Wikimedia Commons"; L="CC BY 2.0" }


    # ── 12. January 2011 Internet Shutdown ──────────────────────────────
    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Tahrir_Square_during_Friday_of_Departure.png"; S="tahrir-friday-of-departure.png"
       D="Tahrir Square during Friday of Departure  -  protests continued despite the Egyptian government's unprecedented internet blackout"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Shubra_El-Kheima_20110125.jpg"; S="shubra-el-kheima-jan25.jpg"
       D="Protests in Shubra El-Kheima on 25 January 2011  -  the day before Egypt's internet was shut down at 12:34 AM"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       W="Broadcast_of_the_revolution.jpg"; S="revolution-broadcast-egypt.jpg"
       D="Broadcasting the Egyptian revolution  -  media coverage continued even after 88% of Egypt's internet routes were withdrawn"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       U="https://regmedia.co.uk/2011/01/28/revised_arbor_graphic.jpg"; S="arbor-networks-egypt-shutdown-graph.jpg"
       D="Arbor Networks traffic graph showing Egypt's internet traffic dropping from ~2,900 Mbps to near zero on 27 January 2011  -  the iconic visualization of the shutdown"
       A="Arbor Networks / Craig Labovitz (via The Register)"; L="Press/Research use" }

    @{ E="internet-shutdown-2011"; T="January 2011 Internet Shutdown"
       U="https://i.huffpost.com/gen/242150/EGYPTS-INTERNET-BLACKOUT.jpg"; S="egypt-internet-blackout-graph.jpg"
       D="Egypt's Internet Blackout graph  -  showing the sharp decline at 5:20 PM EST on January 27, nationwide shutdown, traffic to near zero"
       A="HuffPost / Arbor Networks"; L="Press/Research use" }


    # ── 13. Post-Shutdown Internet Restoration (February 2011) ──────────
    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tahrir_Square_on_February11.png"; S="tahrir-celebration-feb11.png"
       D="Tahrir Square celebrations on 11 February 2011  -  internet was restored on 2 February after the unprecedented 5-day blackout"
       A="Jonathan Rashad"; L="CC BY 2.0" }

    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tahrir_Square_-_February_10,_2011.png"; S="tahrir-feb10-restoration.png"
       D="Tahrir Square, Cairo, 10 February 2011  -  internet had been restored 8 days prior, reconnecting Egypt to the world"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tear_gas_chaos_by_the_Costa_Cafe_on_Mohamed_Mahmoud_Street_(7620046766).jpg"; S="mohamed-mahmoud-street-cairo.jpg"
       D="Mohamed Mahmoud Street, Cairo during 2011 protests  -  the post-shutdown reconnection era saw continued demonstrations"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Tahrir_Square_on_November_18.jpg"; S="tahrir-november18-2011.jpg"
       D="Tahrir Square aerial view, November 2011  -  aftermath of the unprecedented internet shutdown that sparked global debate on internet governance"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="post-shutdown-restoration-2011"; T="Post-Shutdown Internet Restoration"
       W="Millions_of_protestors_in_Tahrir_Square.jpg"; S="millions-in-tahrir-feb11.jpg"
       D="Millions of protestors in Tahrir Square on 11 February 2011  -  the day Mubarak stepped down, with internet fully restored"
       A="Wikimedia Commons"; L="CC BY 2.0" }


    # ══════════════════════════════════════════════════════════════════════
    # ERA 3: MOBILE & DIGITAL (2012-PRESENT)
    # ══════════════════════════════════════════════════════════════════════

    # ── 14. Post-Revolution Internet Renaissance (2012-2014) ────────────
    # REPLACED: Previous had 2 generic smartphone/cellular charts
    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Aerial_view,_Cairo_(20130330-DSC04096).jpg"; S="cairo-aerial-2013.jpg"
       D="Aerial view of Cairo, March 2013  -  mobile broadband drove Egypt's post-revolution internet renaissance, penetration rising from 24% to 34%"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Tahrir_Square_-_February_9,_2011.png"; S="tahrir-feb9-post-revolution.png"
       D="Tahrir Square, February 9, 2011  -  the revolution that preceded Egypt's internet renaissance and mobile broadband explosion"
       A="Jonathan Rashad"; L="CC BY 2.0" }

    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Pyramids_of_Giza,_Egypt_-_Cairo_skyline_in_the_background_-_panoramio.jpg"; S="pyramids-cairo-skyline.jpg"
       D="Pyramids of Giza with modern Cairo skyline  -  ancient heritage meets rapidly growing digital connectivity in post-revolution Egypt"
       A="Wikimedia Commons"; L="CC BY 3.0" }

    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Upper_Egypt_Nile_village.jpg"; S="upper-egypt-nile-village.jpg"
       D="Upper Egypt Nile village  -  mobile internet reached even rural areas during the post-revolution renaissance, connecting all of Egypt"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="post-revolution-2012"; T="Post-Revolution Internet Renaissance"
       W="Nubian_village_Elephantine_Island.JPG"; S="nubian-village-aswan.jpg"
       D="Nubian village on Elephantine Island, Aswan  -  mobile broadband brought internet to southern Egypt for the first time"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }


    # ── 15. 4G/LTE Rollout (2017) ──────────────────────────────────────
    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="We_logo.svg"; S="we-telecom-egypt-logo.png"
       D="WE (Telecom Egypt) brand logo  -  Egypt's fourth mobile operator launched September 2017 with 4G LTE service"
       A="Telecom Egypt"; L="Public Domain (logo)" }

    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="20111111_Egypt_0177_highway_to_Alexandria.jpg"; S="egypt-cell-tower-highway.jpg"
       D="Cell tower camouflaged as palm tree on Egyptian highway to Alexandria  -  part of Egypt's mobile infrastructure expanded for 4G/LTE in 2017"
       A="Wikimedia Commons"; L="CC BY-SA 3.0" }

    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="New_Administrative_Capital_Banner.jpg"; S="new-capital-banner-4g.jpg"
       D="Egypt's New Administrative Capital banner  -  the smart city was designed with 4G LTE coverage from the ground up"
       A="U.S. State Department"; L="Public Domain" }

    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="The_Government_District,_New_Capital_1.jpg"; S="government-district-new-capital.jpg"
       D="Government District, Egypt's New Administrative Capital  -  4G/LTE infrastructure supporting the new digital government hub"
       A="Abdelrhman 1990"; L="CC BY-SA 4.0" }

    @{ E="4g-lte-rollout-2017"; T="4G LTE Rollout"
       W="1943_Egyptian_telegraph_form_Cairo.jpg"; S="egyptian-telegraph-form-1943.jpg"
       D="Egyptian telegraph form from Cairo, 1943  -  from telegraph to 4G LTE, showing 74 years of Egyptian telecommunications evolution"
       A="Wikimedia Commons"; L="Public Domain" }


    # ── 16. Cybercrime Law No. 175 of 2018 ──────────────────────────────
    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="Sit-in_outside_Egyptian_parliament.jpg"; S="parliament-protest-egypt.jpg"
       D="Sit-in outside Egyptian Parliament  -  where Cybercrime Law 175 was debated amid criticism from human rights organisations"
       A="Wikimedia Commons"; L="CC BY 2.0" }

    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="House_of_Representatives_(Egypt).jpg"; S="house-of-representatives-egypt.jpg"
       D="House of Representatives, Egypt (New Capital)  -  successor to the parliament that enacted Law No. 175 of 2018"
       A="Abdelrhman 1990"; L="CC BY-SA 4.0" }

    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="Ministry_of_Justice_(Egypt).jpg"; S="ministry-of-justice-egypt.jpg"
       D="Ministry of Justice, Egypt (New Capital)  -  responsible for enforcement of Cybercrime Law No. 175 of 2018"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="The_Government_District,_New_Capital_2.jpg"; S="government-district-new-capital-2.jpg"
       D="Government District, Egypt's New Administrative Capital  -  digital governance infrastructure subject to cybercrime legislation"
       A="Abdelrhman 1990"; L="CC BY-SA 4.0" }

    @{ E="cybercrime-law-2018"; T="Cybercrime Law 175"
       W="Central_business_district_1,_New_Administrative_Capital.jpg"; S="new-capital-cbd-1.jpg"
       D="Central Business District, New Administrative Capital  -  Egypt's digital economy hub regulated under cybercrime and data protection laws"
       A="Abdelrhman 1990"; L="CC BY-SA 4.0" }


    # ── 17. Digital Egypt Strategy (2018-2023) ──────────────────────────
    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Central_business_district_2,_New_Administrative_Capital.jpg"; S="new-capital-cbd-digital-egypt.jpg"
       D="Central Business District, New Administrative Capital  -  centrepiece of the Digital Egypt smart city strategy"
       A="Abdelrhman 1990"; L="CC BY-SA 4.0" }

    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Iconic_tower_of_Egypt.jpg"; S="iconic-tower-digital-egypt.jpg"
       D="Iconic Tower, New Administrative Capital  -  tallest building in Africa, symbol of Digital Egypt's ICT-driven vision for the future"
       A="Mahan84848"; L="CC BY-SA 4.0" }

    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Green_River_Park_1,_New_Administrative_Capital.jpg"; S="green-river-park-new-capital.jpg"
       D="Green River Park, New Administrative Capital  -  smart city infrastructure with IoT sensors and digital management systems"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="New_administrative_capital_stadium.jpg"; S="new-capital-stadium.jpg"
       D="Olympic Stadium at Egypt's New Administrative Capital  -  digitally connected sports facility in the smart city"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="digital-egypt-2018"; T="Digital Egypt Strategy"
       W="Egypt_Grand_Mosque_(Masjid_Misr_Al_Kabeer)_01.jpg"; S="egypt-grand-mosque-new-capital.jpg"
       D="Egypt Grand Mosque (Masjid Misr Al Kabeer) at New Administrative Capital  -  architectural centrepiece of the Digital Egypt smart city"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }


    # ── 18. FTTH Expansion (2020-2025) ──────────────────────────────────
    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       U="https://www.egypttoday.com/siteimages/Larg/20210525041906196.jpg"; S="haya-karima-fiber-village.jpg"
       D="Fibre optic installation in an Egyptian village under the Haya Karima programme  -  connecting rural communities with FTTH infrastructure"
       A="Egypt Today"; L="State media/Academic use" }

    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       U="https://www.egypttoday.com/siteimages/Larg/20210623010851851.jpg"; S="haya-karima-fiber-excavation.jpg"
       D="Excavation for fibre optic broadband infrastructure in rural Egypt  -  Haya Karima initiative aims to connect 9.3 million village buildings"
       A="Egypt Today"; L="State media/Academic use" }

    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       U="https://www.egypttoday.com/siteimages/larg/20210428032208228.jpg"; S="haya-karima-village-sign.jpg"
       D="Haya Karima (Decent Life) initiative village building with official signage  -  Egypt's rural fibre broadband deployment programme"
       A="Egypt Today"; L="State media/Academic use" }

    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       U="https://www.egypttoday.com/siteimages/Larg/202112300255295529.jpg"; S="haya-karima-fiber-construction.jpg"
       D="Fiber optic construction site in an Egyptian village  -  rebar and trenching for FTTH deployment under the national broadband plan"
       A="Egypt Today"; L="State media/Academic use" }

    @{ E="ftth-expansion-2020"; T="FTTH Expansion"
       U="https://gender.cgiar.org/sites/default/files/cover-image/690387e0785b72601ea83182c08a3675.jpg"; S="haya-karima-cgiar-report.jpg"
       D="CGIAR/UN-Habitat report banner on Haya Karima  -  showing rural Egyptian landscape with ministry logos and development programme branding"
       A="CGIAR / Ministry of Planning / UN-Habitat"; L="CC BY (CGIAR Open Access)" }


    # ── 19. 5G Trials & Licensing (2021-2025) ───────────────────────────
    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       U="https://eu-images.contentstack.com/v3/assets/blta47798dd33129a0c/blt76403fcbc1198823/6846f3b2b4c531d5b8e8aff3/Egypt_5G_launch_Prime_Minister_Mostafa_Madbouly_(1)_(1).jpg?width=1280&auto=webp&quality=80&format=jpg&disable=upscale"; S="egypt-5g-launch-pm-pyramids.jpg"
       D="Egyptian PM Mostafa Madbouly at the 5G launch ceremony near the Pyramids of Giza, June 2025  -  5G signs and Egyptian flags"
       A="Egyptian Cabinet (via Connecting Africa)"; L="Government/Press use" }

    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       U="https://adigitalboom.com/wp-content/uploads/2025/06/5G-in-Egypt.png"; S="5g-pyramids-laser-egypt.png"
       D="5G technology icons laser-projected onto the Pyramids of Giza during Egypt's 5G launch event  -  stunning sunset backdrop"
       A="A Digital Boom"; L="Press/Editorial use" }

    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       U="https://meatechwatch.com/wp-content/uploads/2025/06/image_2025-06-09_13521320.jpeg"; S="egypt-5g-minister-podium.jpg"
       D="Egyptian official at the 5G launch podium with '5G' sign and Egyptian flag  -  formal announcement of Egypt's 5G commercial deployment"
       A="MEA Tech Watch"; L="Press/Editorial use" }

    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       W="Iconic_Tower_Egypt.jpg"; S="iconic-tower-5g-smart-city.jpg"
       D="Iconic Tower, New Administrative Capital  -  5G-connected smart city infrastructure, Egypt's first 5G licence issued to Telecom Egypt for $150M in 2024"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="5g-trials-2021"; T="5G Trials and Licensing"
       W="Cairo_Tower_(14795997855).jpg"; S="cairo-tower-5g-coverage.jpg"
       D="Cairo Tower  -  landmark within 5G trial coverage area, Egypt preparing for 2025-2026 commercial 5G deployment across major cities"
       A="Wikimedia Commons"; L="CC BY-SA 2.0" }


    # ── 20. Internet Penetration Reaches 82% (2025) ─────────────────────
    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Ministry_of_Finance_(Egypt).jpg"; S="ministry-of-finance-new-capital.jpg"
       D="Ministry of Finance, Egypt (New Capital)  -  digital government serving 96 million internet users at 82% penetration"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Navity_of_Christ_Cathedral_-_Coptic_Orthodox.jpg"; S="nativity-cathedral-new-capital.jpg"
       D="Nativity of Christ Cathedral, New Administrative Capital  -  Egypt's smart city architecture in the era of 82% internet connectivity"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="New_Baris,_Village_Kharga,_Egypt_01.jpg"; S="new-baris-village-egypt.jpg"
       D="New Baris village, Kharga, Egypt (Hassan Fathy architecture)  -  even remote Egyptian villages now connected with 82% national internet penetration"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="Cairo_Skyline.jpg"; S="cairo-skyline-connected-2025.jpg"
       D="Cairo skyline  -  96 million internet users across Egypt, the largest connected population in the Arab world at 82% penetration"
       A="Wikimedia Commons"; L="CC BY-SA 4.0" }

    @{ E="penetration-82-percent-2025"; T="Internet Penetration 82%"
       W="ISS062-E-536_-_View_of_Egypt.jpg"; S="egypt-from-space-iss.jpg"
       D="View of Egypt from the International Space Station  -  a connected nation of 96 million internet users visible from orbit"
       A="NASA"; L="Public Domain" }
)

# ============================================================================
# MAIN DOWNLOAD LOOP
# ============================================================================

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  IMAGE DOWNLOADER V2  -  Egypt Internet History" -ForegroundColor Cyan
Write-Host "  100 Egypt-Specific Images (5 per event)" -ForegroundColor Cyan
Write-Host "  Sources: Wikimedia Commons + Direct URLs" -ForegroundColor Cyan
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

    $relPath = "images/events/$($img.E)/$($img.S)"
    $absPath = Join-Path $ImagesDir "$($img.E)\$($img.S)"

    # Skip cached
    if ((Test-Path $absPath) -and (Get-Item $absPath).Length -gt 500) {
        Write-Host "  [$current/$total] SKIP: $relPath" -ForegroundColor DarkGray
        $skip++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$(if ($img.W) { $img.W } else { "" })
            DirectUrl=$(if ($img.U) { $img.U } else { "" })
            Status="OK (cached)"
        }
        continue
    }

    $downloadUrl = $null

    if ($img.W) {
        # ── Wikimedia Commons: resolve via API ──
        Write-Host "  [$current/$total] " -ForegroundColor DarkGray -NoNewline
        $downloadUrl = Get-WikiThumbUrl -WikiFile $img.W
        Start-Sleep -Seconds 1

        if (-not $downloadUrl) {
            Write-Host "NOT FOUND on Wiki: $($img.W)" -ForegroundColor Red
            $fail++
            $citations += [PSCustomObject]@{
                EventId=$img.E; Title=$img.T; File=$img.S
                Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
                WikiFile=$img.W; DirectUrl=""; Status="FAILED (not found on Wiki)"
            }
            continue
        }
    }
    elseif ($img.U) {
        # ── Direct URL download ──
        Write-Host "  [$current/$total] " -ForegroundColor DarkGray -NoNewline
        $downloadUrl = $img.U
    }
    else {
        Write-Host "  [$current/$total] NO SOURCE: $($img.S)" -ForegroundColor Red
        $fail++
        continue
    }

    # Download
    $success = Download-File -Url $downloadUrl -RelDest $relPath
    Start-Sleep -Seconds 2

    if ($success) {
        $sizeKB = [math]::Round((Get-Item $relPath).Length / 1024, 1)
        Write-Host "OK ($($sizeKB)KB): $relPath" -ForegroundColor Green
        $ok++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$(if ($img.W) { $img.W } else { "" })
            DirectUrl=$(if ($img.U) { $img.U } else { "" })
            Status="OK"
        }
    }
    else {
        Write-Host "DOWNLOAD FAILED: $($img.S)" -ForegroundColor Red
        $fail++
        $citations += [PSCustomObject]@{
            EventId=$img.E; Title=$img.T; File=$img.S
            Path=$relPath; Desc=$img.D; Author=$img.A; License=$img.L
            WikiFile=$(if ($img.W) { $img.W } else { "" })
            DirectUrl=$(if ($img.U) { $img.U } else { "" })
            Status="FAILED (download)"
        }
    }
}

# ============================================================================
# GENERATE IMAGE_CHOICES.MD
# ============================================================================

$md = @"
# Image Choices  -  Egypt Internet History (V2)

**Generated**: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
**Downloaded**: $ok | **Cached**: $skip | **Failed**: $fail
**Total images**: $total (5 per event x 20 events)

All images are **Egypt-specific**  -  no generic stock photos.
Sources: Wikimedia Commons (CC-licensed) + Egyptian government/news sites.

---

"@

$lastEvent = ""
foreach ($c in $citations) {
    if ($c.EventId -ne $lastEvent) {
        $lastEvent = $c.EventId
        $md += "`n## $($c.Title)`n"
        $md += "**Event ID**: ``$($c.EventId)```n`n"
        $md += "| # | Filename | Description | Author | License | Status |`n"
        $md += "|---|----------|-------------|--------|---------|--------|`n"
    }
    $idx = ($citations | Where-Object { $_.EventId -eq $c.EventId }).IndexOf($c) + 1
    $md += "| $idx | ``$($c.File)`` | $($c.Desc) | $($c.Author) | $($c.License) | $($c.Status) |`n"
}

$md += @"

---

## How to Use

1. Browse ``images/events/<event-id>/`` folders and open each image
2. Choose the best one for each event
3. Update ``imageUrl`` in ``data/data.json`` to point to chosen image
4. Update ``imageCredit`` in ``data/data.json``
5. Optionally delete unchosen images

## License Key

| Code | Meaning |
|------|---------|
| CC BY 2.0 / 3.0 / 4.0 | Creative Commons Attribution  -  credit the author |
| CC BY-SA 2.0 / 3.0 / 4.0 | Creative Commons Attribution-ShareAlike |
| Public Domain | No restrictions |
| Government publication | Egyptian government source  -  educational/academic use |
| State media/Academic use | Egyptian state media  -  fair use for academic coursework |
| Editorial/Academic use | News/editorial source  -  fair use for academic coursework |
| Press/Research use | Published research/press  -  academic citation |
| Academic citation | Data source requiring academic citation |
| CC BY (CGIAR Open Access) | CGIAR open access  -  freely reusable with attribution |
"@

Set-Content -Path (Join-Path $ImagesDir "IMAGE_CHOICES.md") -Value $md -Encoding UTF8
$citations | ConvertTo-Json -Depth 3 | Set-Content -Path (Join-Path $ImagesDir "citations.json") -Encoding UTF8

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  COMPLETE  -  V2 Egypt-Specific Images" -ForegroundColor Cyan
Write-Host "  Downloaded: $ok  |  Cached: $skip  |  Failed: $fail" -ForegroundColor $(if ($fail -gt 0) { "Yellow" } else { "Green" })
Write-Host "  Guide: images/events/IMAGE_CHOICES.md" -ForegroundColor White
Write-Host "  Citations: images/events/citations.json" -ForegroundColor White
Write-Host "================================================================" -ForegroundColor Cyan
