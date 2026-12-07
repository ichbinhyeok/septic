@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/buncombe-county/">Buncombe County records</a></nav>
<div class="nc-body">
<small>Buncombe County, NC · Permit records</small>
<h1>Why does my Buncombe County septic permit say 99999?</h1>
<p>If you searched for an Asheville-area home and found a septic permit for <strong>99999 on the same road</strong>, keep the case number. Buncombe County uses 99999 as a placeholder on some permits issued before a lot received a street address. The permit could belong to your house, the lot next door or a larger tract that has since been divided. The street name alone cannot settle which one. <a href="https://media.buncombenc.gov/common/permits/accela/search-techniques-for-well-and-septic-records.pdf">Buncombe County’s septic search instructions</a></p>
<h2>Open the document behind the search result</h2>
<p>Enter the case number in the county portal’s global search. Open the record, select <strong>Record Info</strong>, then <strong>Attachments</strong>. Save the permit and any sketch. Look for the parcel identification number (PIN), lot number and subdivision name on the actual pages. Keep any repair drawing with its date so you can tell which layout it describes. <a href="https://aca-prod.accela.com/buncombeconc/welcome.aspx">Buncombe County permit portal</a></p>
<table class="nc-comparison">
<thead><tr><th scope="col">What you find</th><th scope="col">What to check next</th></tr></thead>
<tbody>
<tr><th scope="row">The permit lists your current PIN</th><td>Compare the house and driveway on the sketch with your property. On a parcel with two homes, check which house the drawing serves.</td></tr>
<tr><th scope="row">The permit lists a different PIN</th><td>Look up your current PIN in the county’s parcel history. If the permit PIN appears as a predecessor, compare the old drawing with the recorded subdivision plat.</td></tr>
<tr><th scope="row">Several cases show 99999 on your road</th><td>Keep each case number beside its own sketch. Look for a lot number, road bend or adjoining parcel that distinguishes one drawing from another.</td></tr>
<tr><th scope="row">You find only a street name</th><td>Older files, particularly those issued before 2011, may omit the house number. Search again using just the street name.</td></tr>
</tbody></table>
<p>Use the county’s <a href="https://pinhistory.buncombecounty.org/">PIN history lookup</a> to trace a parcel change and its <a href="https://aca-prod.accela.com/buncombeconc/Cap/CapHome.aspx?TabName=EnvironHealth&amp;module=EnvironHealth">Well and Septic search</a> to retrieve candidate records.</p>
<h2>What if both lots share the same old PIN?</h2>
<p>Suppose you are buying Lot 2. Its PIN history leads back to a tract that later became Lots 1 and 2. A permit for that tract shows a house at a bend in the road and drain lines west of the driveway. The seller recognizes the old owner’s name. That gives you a lead, but both lots share that owner and parcel history.</p>
<p>Lay the permit sketch beside the recorded plat. Find the road bend on both pages, then check which side of the new lot line contains the drawn house and field. If the sketch lacks enough detail to place them, keep both lot numbers in your request. A precise question for Environmental Health is <strong>“Does case ___ serve the dwelling on current PIN ___, and is there a later installation or repair drawing for that dwelling?”</strong> Include the current address, old PIN, plat and the page that leaves you unsure. <a href="https://www.buncombenc.gov/456/Environmental-Health">Buncombe County Environmental Health</a></p>
<h2>Get help with the file you found</h2>
<p>If you have a case number and two plausible lots, send SepticPath the permit, your current PIN and the specific mismatch. We can review what the documents support and identify the question that still needs a county answer. If your decision depends on where the field lies on the ground, say what you plan to do there and whether you want an on-site location check. <a data-record-help-cta data-track-click="nav" data-track-target-type="lead_form" data-track-source-context="buncombe_county_99999_septic_permit" href="${com.example.septic.web.RecordHelpEntry.of("review").link("/buncombe-county-99999-septic-permit/", "NC", "Buncombe County")}">Request a free Buncombe County file review</a></p>
<p>If you still need your first case number, start with the <a href="/septic-records-checklist/north-carolina/buncombe-county/">Buncombe County septic permit lookup guide</a>.</p>
</div>
</article>
`)
