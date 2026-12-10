@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/guilford-county/">Guilford County records</a></nav>
<div class="nc-body">
<small>Guilford County, NC · Homeowner inspections</small>
<h1>When is a septic pump system due for inspection in Guilford County?</h1>
<p>If the seller handed you a pumping receipt, you know when the tank was emptied. To find out when the county expects its next operations and maintenance inspection, look for two other details: the system type on the permit and the date on the last county inspection report. Guilford County publishes different schedules for different pump systems. Even two homes with one pump each can have different inspection intervals.</p>
<h2>Look for the distribution method on the permit</h2>
<p>Search your address in county GIS and open <strong>Well &amp; Septic</strong> for the parcel containing your house. Read the system description as well as the pump count. Guilford County explains that a low-pressure pipe system usually has one pump. If your drawing says “LPP,” ask the county to confirm the low-pressure classification before using the five-year interval. <a href="/septic-records-checklist/north-carolina/guilford-county/">Find your Guilford County septic file</a>.</p>
<table class="nc-comparison">
<thead><tr><th scope="col">What your record says</th><th scope="col">County inspection interval</th><th scope="col">What to confirm</th></tr></thead>
<tbody>
<tr><th scope="row">Type III, single pump</th><td>Five years</td><td>Check that the permit actually identifies Type III. A service receipt that mentions one pump leaves the distribution method open.</td></tr>
<tr><th scope="row">Type IV, low-pressure distribution or multiple pumps</th><td>Three years</td><td>Find the most recent county report for this system, especially if a repair changed the design.</td></tr>
<tr><th scope="row">Type V or VI, large or pretreatment system</th><td>Annually or every six months</td><td>Ask which interval applies to the system on your parcel. The county lists both frequencies in this category.</td></tr>
</tbody></table>
<p>The county identifies July 1, 1992 as the starting date for recurring inspections of pump systems installed or repaired from that date onward. An older house can have a newer system. If the dates are unclear, give Environmental Health the installation and repair dates you can document and ask for the applicable schedule. <a href="https://www.guilfordcountync.gov/government/departments-and-agencies/health-and-human-services-agency/public-health/environmental-health/site-wastewater">Guilford County inspection schedule and program FAQ</a>.</p>
<h2>Which document answers the question?</h2>
<p>Suppose a seller gives you a 2025 pump-out invoice and a permit labeled “low pressure pipe.” Enter 2025 under <em>tank pumped</em> in your maintenance file. Leave <em>last county inspection</em> open until you find the report. A county visit can include running the pump, testing the alarm and checking the dosing volume and drainfield. Ask for the date, findings and any follow-up recorded for that visit.</p>
<p>Use this question with Environmental Health: “My parcel is ___. The permit describes the system as ___. What is the most recent operations and maintenance inspection on file, is any follow-up outstanding, and when is the next inspection due?” If you have an active alarm or backup, contact a septic service professional about the current problem while you gather the paperwork.</p>
<p>Have a sketch or invoice but cannot identify your system type? <a href="${com.example.septic.web.RecordHelpEntry.of("review").link("/guilford-county-septic-pump-inspection/", "NC", "Guilford County")}" data-record-help-cta data-track-click="nav" data-track-source-context="guilford_pump_inspection" data-track-target-type="lead_form">Ask SepticPath for a free file review</a>. Include the address and the document you have. If you also want a professional to check the system on site, say so in the request.</p>
</div>
</article>
`)
