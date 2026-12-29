@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/randolph-county/">Randolph County records</a></nav>
<header>
<div><small>Randolph County, NC · Existing homes</small>
<h1>How to find your septic tank in Randolph County, NC</h1>
<p>Call <a href="tel:+13363186262">Randolph County Environmental Health at 336-318-6262</a> and ask for the drawing from the final septic inspection and any later repairs. A drawing may show which side of the house the tank was on. For a pumping visit, the detail you need is <strong>where the access lids are today.</strong></p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="randolph_tank_location" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("location").link("/randolph-county-nc-find-septic-tank/", "NC", "Randolph County")}">Find my installation sketch ↗</a>
<p class="nc-note">Free record search · Already have a drawing? <a href="#review">Get it reviewed</a></p></div>
<figure><a href="/nc-tank.webp"><img src="/nc-tank.webp" alt="A later addition extends from the original house toward the tank shown on an old sketch." fetchpriority="high"></a><figcaption>Illustrative example · Not to scale · <a href="/nc-tank.webp">Enlarge plan ↗</a><br>The tank can stay in place even when the outside wall moves.</figcaption></figure>
</header>
<div class="nc-body">
<h2>Ask for the page that shows what went into the ground</h2>
<p>If you know who last pumped the tank, ask for the technician’s notes or photos. A photo showing the uncovered lids beside a recognizable corner of the house may answer your question before you need a county file.</p>
<p>For a home in Asheboro or elsewhere in Randolph County, have the street address and parcel number ready. Use <a href="https://gis.randolphcountync.gov/">Randolph County GIS</a> to identify the lot. If you have a permit number, try <a href="https://esuite.randolphcountync.gov/eSuite.Permits/">ePermits</a>. If you find only an approval or no drawing, ask Environmental Health to check the installation file.</p>
<p>The county’s <a href="https://www.randolphcountync.gov/397/On-Site-Water-Protection-Program">On-Site Water Protection Program</a> describes approvals issued before installation. Its <a href="https://www.randolphcountync.gov/429/Septic-Systems">septic services</a> also include final installation inspections. Here’s how to ask for the later paperwork without starting a new permit application.</p>
<aside class="nc-script"><p id="nc-message">I’m trying to locate the existing septic tank at [address], Randolph County parcel [number]. Do you have an Operation Permit, final inspection drawing or as-built sketch for the installation? Please include any later repair or replacement sketches. If there’s only a proposed layout, could you let me know?</p><button hidden type="button" id="nc-copy">Copy message</button> <span role="status"></span></aside>
<p>Buying a lot without a street address? Follow the <a href="/randolph-county-nc-septic-records-no-address/">Randolph County parcel search guide</a> first.</p>
<h2>What does your drawing actually locate?</h2>
<dl>
<div><dt>Proposed tank on an Improvement Permit or Construction Authorization</dt><dd>You have a planned location. Look for a later inspection drawing before assuming the installer put the tank there.</dd></div>
<div><dt>Tank outline on a final sketch</dt><dd>Check what each measurement ends at. A distance to the edge of the tank leaves the lid position unknown. If the drawing has no dimensions, don’t estimate feet from its size on screen.</dd></div>
<div><dt>Later repair drawing</dt><dd>Read what changed. A drawing of new drainfield trenches may say nothing about the tank. If it shows two tanks, ask which is in use and whether either was abandoned.</dd></div>
</dl>
<h2>Why the back wall can put you on the wrong spot</h2>
<p>Imagine an old sketch labels the tank edge 24 feet straight out from the original back wall. Years later, a room extends 12 feet into the yard along that same line. If the tank stayed put, its edge would now be 12 feet from the new wall. Starting at today’s wall and counting out the original 24 feet would put you 12 feet past the marked edge.</p>
<p>That example assumes a known direction. A single distance from a corner with no direction leaves many possible points. On your copy, circle the feature the measurement starts from and the feature it ends at. If either is unclear or the original corner is gone, flag it for the technician. <strong>Don’t use the sketch to choose a digging spot.</strong></p>
<p>Can’t identify the original wall on your drawing? <a href="${com.example.septic.web.RecordHelpEntry.of("review").link("/randolph-county-nc-find-septic-tank/", "NC", "Randolph County")}" data-record-help-cta data-track-click="nav" data-track-source-context="randolph_tank_changed_wall" data-track-target-type="lead_form">Ask us to review the sketch</a>. Tell us which part of the house changed.</p>
<h2>If the county has no usable sketch</h2>
<p>For pumping, ask the company before booking, “Can you locate the access lids during the visit? What would I pay for locating or uncovering them if you can’t pump that day?”</p>
<p>For a fence, pool or addition, ask separately about marking the tank and installed drainfield. The repair area is land reserved for future use and may have no buried component to detect. Ask Environmental Health which approved plan identifies it. <a href="https://content.ces.ncsu.edu/septic-system-owners-guide">NC State Extension</a> explains why both areas matter.</p>
<p>Leave covers closed and never enter a tank. Keep people and pets away from a damaged cover or sunken ground. Once a professional confirms the lids, ask for a dated photo and measurements from two permanent features for your next service visit.</p>
<p>Planning a backyard pool? If the tank is clear but the deck may reach the drainfield, <a href="/septic-records-checklist/north-carolina/randolph-county/#backyard-pool">check which Randolph County septic application fits the pool project</a>.</p>
<p>Trying to place a garage near the system? <a href="/septic-records-checklist/north-carolina/randolph-county/#garage-site-plan">Check what Randolph County needs on the site plan and marked in the yard</a>.</p>
<section class="nc-help" id="review"><h2>Does your sketch still match your house?</h2>
<p>Send the drawing and tell us what changed. Mention whether you need help reading the file or are looking for an on-site visit. SepticPath reviews records for free. We don’t mark the yard, book a visit or approve excavation.</p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="randolph_tank_review" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("review").link("/randolph-county-nc-find-septic-tank/", "NC", "Randolph County")}">Review my tank sketch ↗</a>
<p class="nc-note">No drawing yet? <a href="${com.example.septic.web.RecordHelpEntry.of("location").link("/randolph-county-nc-find-septic-tank/", "NC", "Randolph County")}">Ask us to search by address</a>.</p></section>
</div>
</article>
<script src="${com.example.septic.web.AssetPaths.versioned("/nc-guide.js")}" defer></script>
`)
