@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/orange-county/">Orange County records</a></nav>
<header>
<div><small>Orange County, NC · Pool planning</small>
<h1>Moved the pool on your plan? Check the septic layout.</h1>
<p>Your pool builder moves the pool away from the drainfield. The new drawing looks good. <strong>Does the plan on file for your building permit still show the old location?</strong></p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="nc_orange_guide" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("review").link("/orange-county-nc-pool-septic-site-plan/", "NC", "Orange County")}">Review my septic sketch ↗</a><p class="nc-note">Free help from SepticPath · Independent of the county</p></div>
<figure><a href="/nc-orange.webp"><img src="/nc-orange.webp" alt="The revised pool is farther from the drainfield and closer to the repair area." fetchpriority="high"></a><figcaption>Illustrative example · Not to scale · <a href="/nc-orange.webp">Enlarge plan ↗</a><br>The revised pool is farther from the drainfield and closer to the repair area.</figcaption></figure>
</header>
<div class="nc-body">
<p>Before excavation, check the revision date on the plans held by your local planning office and Orange County Environmental Health. Earlier county application instructions called for planning review first and matching layouts for both reviews. Ask which office should review your change first and whether the existing authorization covers the revised location.</p>
<p>The <a href="https://www.orangecountync.gov/731/Septic-Systems">Orange County septic systems page</a> links to the permit portal. If you already have a file, give the reviewer its number and ask how to revise it.</p>
<h2>Compare the pool’s position, even if its dimensions stayed the same</h2>
<p>Here’s an example. A builder shifts a 12-by-24-foot pool toward the back fence. Both drawings still say “12 × 24.” The change shows up in the distance from the house to the nearest pool edge. Moving away from the installed drainfield could also bring the pool closer to land reserved for a replacement field.</p>
<p>Put the latest drawing beside the copies the offices received. Use the same corner of the house or surveyed lot line as a reference on each.</p>
<dl><div><dt> Builder’s revised layout </dt><dd> Mark the new pool edge and any changes to the deck, equipment pad or route for excavation equipment. Add the revision date. </dd></div>
<div><dt> Plan reviewed by planning and zoning or filed for the building permit </dt><dd> Compare the pool’s position and distances from fixed features. Ask which version is on file if you only have the builder’s copy. </dd></div>
<div><dt> Plan submitted to Environmental Health </dt><dd> Check that it shows the same proposed layout as the building permit plan. Flag any difference before work starts. </dd></div>
<div><dt> Septic installation sketch </dt><dd> Find the tank, installed drainfield and any designated repair area. Flag missing labels or boundaries you can’t place on the revised layout. </dd></div></dl>
<p>The <strong>repair area</strong> is ground set aside for a future replacement drainfield. It may look like open lawn. Finding the tank lid won’t tell you where that area ends. If the old sketch has no scale or shows only a proposed system, ask Environmental Health what evidence it needs to review the new location. See <a href="https://content.ces.ncsu.edu/septic-system-owners-guide">NC State Extension’s homeowner guide</a> for more on protecting both areas.</p>
<h2>Missing the septic sketch? The age of the house gives you a search clue</h2>
<p>Use <a href="https://www.orangecountync.gov/FormCenter/Health-6/REQUEST-PROPERTY-RECORDS-FOR-SEPTIC-AND--230">Orange County’s septic and well records request</a>. Give the address and property identification number if you have it. Ask for the installation sketch, any later repair drawings and any page identifying the repair area.</p>
<p>For an older home, the approximate installation year can help. <a href="https://gis.orangecountync.gov/arcgis/rest/services/EnerGovServices/ProdOCPlanningDisplay/MapServer/layers">Orange County’s GIS documentation</a> describes paper records from 1982 to 1985 as filed by address. Earlier files were organized by the owner’s or builder’s last name. If the system predates 1982, include either name from that time if you know it.</p>
<p>If your project also adds a room to the house, check <a href="/orange-county-nc-bonus-room-septic-bedroom/">whether Orange County would count it as a septic bedroom</a>.</p>
<h2>What to send before the builder marks the new location</h2>
<p>Start with the planning and zoning office that handles your parcel. Give the application number if you have one and identify the change precisely.</p>
<aside class="nc-script"><p id="nc-message">Our pool moved [distance and direction] from the location on the plan dated [date]. The revised drawing is dated [date]. Which version do you have on file, and how should we submit the change so the building permit and Environmental Health reviews use the same layout?</p><button hidden type="button" id="nc-copy">Copy message</button> <span role="status"></span></aside>
<p>For an Existing System Authorization, the county directs applicants to its <a href="https://centralpermits.orangecountync.gov/EnerGov_Prod/SelfService#/home">Central Permitting Portal</a>. If you already have an application, ask how to update that file before starting another.</p>
<section class="nc-help"><h2>Free septic sketch review</h2>
<p><strong>Can’t tell which part of the yard the septic sketch shows?</strong> Send the sketch and describe where the pool moved. We can help identify what the drawing labels and which details are missing. The county reviews the proposed location. A record review cannot mark underground lines in your yard or clear the site for digging.</p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="nc_orange_guide" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("review").link("/orange-county-nc-pool-septic-site-plan/", "NC", "Orange County")}">Review my septic sketch ↗</a></section>
</div>
</article>
<script src="${com.example.septic.web.AssetPaths.versioned("/nc-guide.js")}" defer></script>
`)
