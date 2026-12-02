@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/randolph-county/">Randolph County records</a></nav>
<header>
<div><small>Randolph County, NC · Buying land</small>
<h1>How to find septic records for a lot with no address</h1>
<p>If your lot has no assigned street address, call <strong>Randolph County Environmental Health at <a href="tel:+13363186262">336-318-6262</a></strong> with the parcel number. Ask whether staff can look for an earlier septic evaluation or permit. A blank search in ePermits tells you nothing about the lot’s septic history.</p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="nc_randolph_guide" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("missing").link("/randolph-county-nc-septic-records-no-address/", "NC", "Randolph County")}">Find records for my lot ↗</a><p class="nc-note">Free help from SepticPath · Independent of the county</p></div>
<figure><a href="/nc-randolph.webp"><img src="/nc-randolph.webp" alt="The proposed drainfield lies on the eight retained acres, outside the two acres for sale." fetchpriority="high"></a><figcaption>Illustrative example · Not to scale · <a href="/nc-randolph.webp">Enlarge plan ↗</a><br>The proposed drainfield lies on the eight retained acres, outside the two acres for sale.</figcaption></figure>
</header>
<div class="nc-body">
<p>The <a href="https://esuite.randolphcountync.gov/eSuite.Permits/">county’s ePermits page</a> gives two instructions that are easy to confuse. You need a parcel number to request or access your permits. But the county also says that parcels without an assigned address cannot be searched or used to apply online. Having the number doesn’t remove that restriction.</p>
<h2>Start with the seller’s paperwork</h2>
<p>Already have a house on the lot? See <a href="/randolph-county-nc-find-septic-tank/">how to locate an existing septic tank from Randolph County records</a>.</p>
<p>Missing the parcel number? Open <a href="https://gis.randolphcountync.gov/">Randolph County GIS</a> and compare the lot along the road with the seller’s plat. If the map still shows the larger tract, ask the seller which parcel number belongs to the new lot.</p>
<p>First ask whether the county has assigned an address. A listing that says “Lot 7” or “0” followed by a road name may simply omit it. If the seller has an assigned address or a permit number, try that in ePermits. The <a href="https://www.randolphcountync.gov/DocumentCenter/View/1882/ePermits-User-Guide-PDF#page=4">county’s search guide</a> describes both options.</p>
<p>If there’s no address, ask the seller for the parcel number and the recorded plat, the map showing how the land was divided into lots. If the listing says “perked for three bedrooms,” ask for <strong>the dated document and every page of the sketch</strong> behind that statement.</p>
<p>One question is especially useful on a recently divided tract. <strong>Was the land evaluated before or after this lot was split off?</strong></p>
<p>Suppose a seller shows you a three-bedroom approval for a ten-acre tract. You’re buying two acres along the road. Even if the old paperwork names the right seller and road, the proposed drainfield could be on the eight acres the seller is keeping. Look for the new lot lines on the sketch. If they’re missing, ask the county to compare the old file with the recorded plat.</p>
<h2>What to ask Environmental Health</h2>
<p>The county lists its Environmental Health office at <strong>204 E. Academy Street in Asheboro</strong>. Call before making a trip. You can use this wording.</p>
<aside class="nc-script"><p id="nc-message">I’m checking an existing record for parcel [number] on [road], lot [number] on [plat]. It has no assigned street address. Can you look for a past septic evaluation, Improvement Permit and any site sketch? The land was divided around [year]. Would the former parcel number or owner’s name help?</p><button hidden type="button" id="nc-copy">Copy message</button> <span role="status"></span></aside>
<p>Leave out anything you don’t know. If staff can’t locate a file, ask which parcel they checked and whether they need more information about the original tract. If there’s no other record to check, ask what evaluation you’d need for the house you plan to build.</p>
<p>If a file turns up, ask <strong>“Does this approval still apply to this lot and my proposed house?”</strong> A sketch can help you frame that question. By itself it cannot establish whether you can build today.</p>
<section class="nc-help">
<h2>Have a parcel number and an old sketch that don’t match?</h2>
<p> Describe the property by road and lot, and say that no street address has been assigned. Include the parcel number, what the seller gave you and anything the county has already checked. Please don’t substitute a neighbor’s address.</p>
<p>We can help compare the identifiers and flag what still needs county confirmation. If you’re under contract, include your due diligence deadline and contact Environmental Health directly while you wait.</p>
<a class="nc-button" data-record-help-cta data-track-click="nav" data-track-source-context="nc_randolph_guide" data-track-target-type="lead_form" href="${com.example.septic.web.RecordHelpEntry.of("missing").link("/randolph-county-nc-septic-records-no-address/", "NC", "Randolph County")}">Find records for my lot ↗</a></section>
</div>
</article>
<script src="${com.example.septic.web.AssetPaths.versioned("/nc-guide.js")}" defer></script>
`)
