@param com.example.septic.web.PageMeta page
@template.layouts.app(page = page, designFamily = "signature", content = @`
<link rel="stylesheet" href="${com.example.septic.web.AssetPaths.versioned("/nc-guide.css")}">
<article class="nc-guide">
<nav aria-label="Breadcrumb"><a href="/north-carolina-septic-permit-lookup/">North Carolina</a> / <a href="/septic-records-checklist/north-carolina/orange-county/">Orange County records</a></nav>
<div class="nc-body">
<small>Orange County, NC · Home additions</small>
<h1>Does a bonus room count as a septic bedroom in Orange County?</h1>
<p>It can. Orange County Environmental Health considers whether a room could reasonably serve as a bedroom when it sizes a septic system. If your plan labels a new room “office,” show the county the floor plan before you price the addition. Ask how many bedrooms the finished house would have for septic purposes.</p>
<h2>Put the permit beside the proposed floor plan</h2>
<p>Say your house has three bedrooms and you want a room above the garage. The septic file says “3 BR.” That tells you the capacity documented on that permit. The unanswered question is whether the county would count the finished room as a fourth bedroom. The garage footprint staying the same doesn’t settle that question.</p>
<p>Pull the permit for the installed system and check for a later expansion approval. Match the address and parcel, then find the bedroom count and any conditions. On a copy of the floor plan, mark the rooms used for sleeping today and the room you plan to finish. Include its dimensions and how it connects to the rest of the house.</p>
<p>Can’t find the approved bedroom count? <a href="${com.example.septic.web.RecordHelpEntry.of("capacity").link("/orange-county-nc-bonus-room-septic-bedroom/", "NC", "Orange County")}" data-record-help-cta data-track-click="nav" data-track-source-context="orange_bonus_room_capacity" data-track-target-type="lead_form">Ask SepticPath to find the bedroom approval</a>. Include the address and the room you want to add.</p>
<h2>Which review should you ask about?</h2>
<dl>
<div><dt>Bedroom count stays the same and the addition leaves the septic system and well unaffected</dt><dd>The county directs homeowners adding onto an existing house to apply for an Existing System Authorization. Its checklist calls for an application, floor plan and site plan. Environmental Health visits the site before building permit approval.</dd></div>
<div><dt>The county counts an extra bedroom, or the system needs to move</dt><dd>Ask about an Improvement Permit and Construction Authorization. The county says this route is likely. Have Environmental Health review the parcel before you budget for a specific system change.</dd></div>
<div><dt>Your paperwork shows different bedroom counts</dt><dd>Send both dated pages. Identify which one shows the original installation and which describes a proposed change. Ask the county which approval applies to the system serving the house today.</dd></div>
</dl>
<p>For the county’s explanation of bedroom sizing and its requirements for additions, see <a href="https://www.orangecountync.gov/731/Septic-Systems">Orange County Environmental Health’s septic guide</a>.</p>
<h2>A question you can send with your plans</h2>
<aside class="nc-script"><p id="nc-message">Our property at [address], parcel [PIN], has a septic permit dated [date] for [number] bedrooms. We plan to finish [describe room]. I’ve attached the current and proposed floor plans and a site plan. How many bedrooms would Environmental Health count after the change, and which authorization should we apply for?</p><button hidden type="button" id="nc-copy">Copy message</button> <span role="status"></span></aside>
<p>If the permit is missing, leave the date and bedroom count blank and say which records you checked. The county has a <a href="https://www.orangecountync.gov/FormCenter/Health-6/REQUEST-PROPERTY-RECORDS-FOR-SEPTIC-AND--230">septic and well records request form</a>. SepticPath can also help you locate and read the file for free. Orange County determines how it will classify your proposed room.</p>
</div>
</article>
<script src="${com.example.septic.web.AssetPaths.versioned("/nc-guide.js")}" defer></script>
`)
