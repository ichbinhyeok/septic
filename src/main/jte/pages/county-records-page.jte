@import com.example.septic.data.model.CountyRecordsPage
@import com.example.septic.data.model.SourceRecord
@import com.example.septic.data.model.StateProfile
@import com.example.septic.web.EditorialProfile
@import com.example.septic.web.CountyAvailabilityRowView
@import com.example.septic.web.CountyAvailabilitySummaryView
@import com.example.septic.web.CountyAccessProfileView
@import com.example.septic.web.CountyRecordStartView
@import com.example.septic.web.CountyAcquisitionProfileView
@import com.example.septic.web.CountyWorkflowStructureView
@import com.example.septic.web.CountyIntentRouteView
@import com.example.septic.web.CountyLocalContentView
@import com.example.septic.web.CountyRequestBuilderOptionView
@import com.example.septic.web.CountySearchResponseView
@import com.example.septic.web.PageLink
@import com.example.septic.web.PageMeta
@import com.example.septic.web.AssetPaths
@import com.example.septic.web.RecordHelpEntry
@param PageMeta page
@param CountyRecordsPage countyPage
@param CountyRecordStartView countyRecordStart
@param com.example.septic.web.CountySearchGuideView countySearchGuide = null
@param CountyLocalContentView countyLocalContent
@param StateProfile state
@param java.util.List<SourceRecord> sources
@param CountyAvailabilitySummaryView countyAvailabilitySummary = null
@param CountyAccessProfileView countyAccessProfile = null
@param CountyAcquisitionProfileView countyAcquisitionProfile = null
@param java.util.List<CountyAvailabilityRowView> countyAvailabilityRows = java.util.List.of()
@param CountyWorkflowStructureView countyWorkflowStructure = null
@param java.util.List<CountyIntentRouteView> countyIntentRoutes = java.util.List.of()
@param java.util.List<CountyRequestBuilderOptionView> countyRequestOptions = java.util.List.of()
@param CountySearchResponseView countySearchResponse = null
@param java.util.List<PageLink> internalLinks = java.util.List.of()
@param java.util.List<PageLink> featuredInternalLinks = java.util.List.of()
@param java.util.List<com.example.septic.web.CountyFinderLinkView> siblingCountyRoutes = java.util.List.of()
@param String countySeoHeading = ""
@param String countySeoIntro = ""
@param String countyQuickAnswer = ""
@param java.util.List<String> countySearchQueries = java.util.List.of()
@param String countyLeadProjectLabel = ""
@param String countyEstimatePath = ""
@param String countyQuotePath = ""
@param EditorialProfile editorialPreparedBy = null
@param EditorialProfile editorialReviewedBy = null
@param String editorialReviewedAgainst = ""
@param String editorialLastReviewedAt = ""
@param String editorialNote = ""

!{
    boolean thurstonDrawingSearch = "WA::thurston-county".equals(countyPage.key())
            && countyPage.hasParcelAnchor() && !countyRecordStart.alternateUrl().isBlank();
    boolean princeWilliamInspection = "VA::prince-william-county".equals(countyPage.key());
}

@template.layouts.app(page = page, designFamily = "signature", content = @`
    <link rel="stylesheet" href="${AssetPaths.versioned("/premium-county.css")}">
    <link rel="stylesheet" href="${AssetPaths.versioned("/premium-records-lower.css")}">
    <div class="county-records-page">
    <section class="county-record-start container" aria-labelledby="premium-county-title" data-county-record-start data-source-title="${countyPage.title()}">
        <div class="county-record-start__title">
            <p class="county-record-start__place">${countyPage.countyName()}, ${state.stateName()}</p>
            @if (countySeoHeading != null && !countySeoHeading.isBlank())
                <h1 id="premium-county-title" class="county-records-page__search-title">${countySeoHeading}</h1>
            @else
                <h1 id="premium-county-title">${countyPage.title()}</h1>
            @endif
        </div>
        <div class="county-record-start__route">
            @if ("NC".equals(state.stateCode()) && "buncombe-county".equals(countyPage.countySlug()))
                <ul>
                    <li><a href="/buncombe-county-99999-septic-permit/">Why a septic permit shows 99999 on your road</a></li>
                </ul>
            @endif
            @if ("NC".equals(state.stateCode()) && "randolph-county".equals(countyPage.countySlug()))
                <section id="garage-site-plan">
                    <h2>Can you use an old septic sketch to place a garage?</h2>
                    <p>For a garage on a Randolph County lot served by septic, start with two drawings: the latest septic layout you can find and a site plan showing the proposed garage. The county uses the plan and the markings on the property to evaluate the addition. A sketch showing the tank alone leaves the drainfield location unresolved.</p>
                    <table>
                        <caption>Preparing the site for Randolph County’s existing-system review</caption>
                        <thead><tr><th scope="col">Check</th><th scope="col">What to do before submitting</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">Where the garage will sit</th><td>Draw its footprint and dimensions. Use two property lines or fixed landmarks to show where the structures sit. For example, a garage’s width and length tell the reviewer its size, but distances from the road and a side boundary tell them where it belongs.</td></tr>
                            <tr><th scope="row">What the septic file actually shows</th><td>Locate the house and septic system on the site plan. Show the well and driveway where applicable. If the old sketch shows only the tank, ask Environmental Health for the installation or repair drawing that identifies the field before choosing the garage location.</td></tr>
                            <tr><th scope="row">Whether the yard matches the plan</th><td>Mark the property lines so the corners are visible from one to the next. Stake and flag the proposed garage to match the submitted footprint. The county worksheet says it schedules the evaluation once the application and plan are in and the proposed items are marked.</td></tr>
                        </tbody>
                    </table>
                    <p>Use the site preparation worksheet on page 3 of the <a href="https://www.randolphcountync.gov/DocumentCenter/View/4012/EH---Existing-System-Authorization-Application-PDF">Randolph County existing-system application</a>. If you cannot match a feature on the septic drawing to your lot, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/randolph-county/", "NC", "Randolph County")}" data-record-help-cta data-track-click="nav" data-track-source-context="randolph_garage_review" data-track-target-type="lead_form">ask for a free SepticPath drawing review</a>. Tell us which part of the footprint concerns you and whether you need the tank or drainfield located on site.</p>
                </section>
                <section id="backyard-pool">
                    <h2>Which Randolph County septic application do I need for a backyard pool?</h2>
                    <p>If your house already uses a septic system and the pool leaves it in place, Randolph County lists pools and decks under <strong>Existing System Authorization</strong>. The <a href="https://www.randolphcountync.gov/DocumentCenter/View/634/Environmental-Health-DENR3961-Pool-Permit-PDF">public swimming pool form</a> covers annual operating permits for public pools. For a private backyard project, use the septic layout to answer the questions below.</p>
                    <table>
                        <caption>How the stage of the septic work changes the application</caption>
                        <thead><tr><th scope="col">What is on the lot?</th><th scope="col">Which county application fits?</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">An installed system that can stay in place</th><td>Use the <a href="https://www.randolphcountync.gov/DocumentCenter/View/4012/EH---Existing-System-Authorization-Application-PDF">Existing System Authorization application</a>. Show both the pool and the deck on the plan, with distances from two different property lines. Flag the proposed footprint to match.</td></tr>
                            <tr><th scope="row">An installed component that would have to move</th><td>Ask about <strong>Expansion / Modification</strong>. Randolph County includes moving components for a property improvement even when the bedroom count stays the same.</td></tr>
                            <tr><th scope="row">An approved septic plan with construction still pending</th><td>If the pool would change the approved system or repair area, request a <strong>Consultative Visit</strong> before system construction. Bring the approved drawing and the proposed change.</td></tr>
                        </tbody>
                    </table>
                    <p>For example, the pool shell might clear the drainfield while the deck extends into the area reserved for a future repair. Trace the outside edge of the deck on a copy of the drawing. Ask Environmental Health whether shifting that edge would preserve the repair area. See the <a href="https://www.randolphcountync.gov/397/On-Site-Water-Protection-Program">county’s septic application choices</a> and check with <a href="https://www.randolphcountync.gov/409/Central-Permitting">Central Permitting</a> about zoning and building requirements for your address.</p>
                    <p>If the sketch only shows the tank or you cannot identify the repair area, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/randolph-county/", "NC", "Randolph County")}" data-record-help-cta data-track-click="nav" data-track-source-context="randolph_pool_review" data-track-target-type="lead_form">request a free septic drawing review</a>. Include the proposed pool and deck dimensions. If you need someone to locate the system on site, specify the tank, drainfield or both.</p>
                </section>
                <ul>
                    <li><a href="/randolph-county-subdivide-land-existing-septic/">Splitting a parcel with an existing septic system</a></li>
                    <li><a href="/randolph-county-septic-repair-permit/">Does your septic repair quote require a permit?</a></li>
                    <li><a href="/randolph-county-replacement-mobile-home-septic/">Replacing a mobile home on an existing septic system</a></li>
                    <li><a href="/randolph-county-move-house-after-septic-permit/">Changing your house location after septic approval</a></li>
                </ul>
            @endif
            @if ("NC".equals(state.stateCode()) && "guilford-county".equals(countyPage.countySlug()))
                <p>Does your permit show a pump? <a href="/guilford-county-septic-pump-inspection/">Check which inspection interval applies and what to ask for if you only have a pumping receipt</a>.</p>
            @endif
            @if ("NC".equals(state.stateCode()) && "carteret-county".equals(countyPage.countySlug()))
                <section id="bedroom-count">
                    <h2>Which bedroom count does the Carteret County septic permit support?</h2>
                    <p>If a listing advertises four bedrooms and the septic permit shows three, ask for any later county approval for the same house. Carteret County identifies the actual permit as the record that establishes the bedroom count. Use the listing discrepancy to decide what to request.</p>
                    <table>
                        <caption>How to follow up on a Carteret County bedroom discrepancy</caption>
                        <thead><tr><th scope="col">What you have</th><th scope="col">What to request</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A listing or tax card only</th><td>Copy the 15-digit parcel ID from the tax bill or GIS. Enter it on the county request sheet with the legal description, subdivision and lot if available. Ask for the septic permit showing the approved bedroom count.</td></tr>
                            <tr><th scope="row">A permit with fewer bedrooms than the listing</th><td>Keep its date and permit number. Ask Environmental Health for any subsequent permit documenting a change in capacity. If the seller supplies a repair drawing, check what work it approved before relying on it for the extra bedroom.</td></tr>
                            <tr><th scope="row">An older house with no permit match</th><td>The county sheet says its files exclude records before 1980. If the system was repaired later, give the repair year and any known original owner, builder or installer. Until a matching permit is found, record the approved count as unknown.</td></tr>
                        </tbody>
                    </table>
                    <p>Use the <a href="https://www.carteretcountync.gov/DocumentCenter/View/79/Septic-Information-Request-Sheet">county septic information request sheet</a> to send those details. If the returned pages show different bedroom counts, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/carteret-county/", "NC", "Carteret County")}" data-record-help-cta data-track-click="nav" data-track-source-context="carteret_bedroom_review" data-track-target-type="lead_form">request a free SepticPath file review</a>. Include the document dates and the count on each. If you also need a tank or drainfield located on site, mention the component you need found.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "brunswick-county".equals(countyPage.countySlug()))
                <section id="nearby-permit">
                    <h2>Does the permit on the Brunswick County map belong to your lot?</h2>
                    <p>Brunswick County’s spatial search returns active permits within a radius around the parcel you select. That circle can include several lots. Before sending a permit to a buyer or contractor, match the result to your parcel and check what work the permit covers.</p>
                    <table>
                        <caption>What to do with a Brunswick County permit search result</caption>
                        <thead><tr><th scope="col">What the search shows</th><th scope="col">What to check next</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A permit on the same road</th><td>Get the parcel number for your lot from the <a href="https://www.brunswickcountync.gov/1104/Search-Property-Tax-Records">county property record</a>. Compare it with the permit details. If the result gives only a nearby address, keep the permit number as a question for the county.</td></tr>
                            <tr><th scope="row">A matching parcel with a building permit</th><td>Read the permit type. A building project can help identify the property and year. For tank or drainfield placement, ask Environmental Health for the septic operation permit, attached layout and later repair drawings for that parcel.</td></tr>
                            <tr><th scope="row">No active permit near an older home</th><td>The <a href="https://www.brunswickcountync.gov/195/Permit-Reports">county permit reports</a> distinguish active permits from archived reporting data. An empty radius search leaves the historical file unresolved. Give the <a href="https://www.brunswickcountync.gov/288/Water-Protection-Program">Water Protection Program</a> the parcel number and ask for existing records.</td></tr>
                        </tbody>
                    </table>
                    <p>If a returned drawing shows two houses or a different lot number, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/brunswick-county/", "NC", "Brunswick County")}" data-record-help-cta data-track-click="nav" data-track-source-context="brunswick_parcel_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. Include the parcel number and point out the mismatch. If you need the system located on site, specify whether you need the tank, drainfield or both.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "craven-county".equals(countyPage.countySlug()))
                <section id="older-home">
                    <h2>What if your Craven County home predates the online septic records?</h2>
                    <p>Craven’s <a href="https://www.cravencountync.gov/m/faq?cat=39">Environmental Health FAQ</a> describes online coverage by the year the permit was issued. A house built in 1995 could still have a later permit in iMaps. Start with the parcel and read the date and title of each result.</p>
                    <table>
                        <caption>Choosing the next request for an older home near New Bern</caption>
                        <thead><tr><th scope="col">What you find</th><th scope="col">What to ask for</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A newer permit for an older house</th><td>Open the Operation Permit if one is listed. Compare its address, parcel and description with the home. If the drawing covers a repair, ask for the original layout as well so you can see which parts changed.</td></tr>
                            <tr><th scope="row">The parcel appears but there is no permit</th><td>The county describes iMaps coverage from 2003 onward. Use its <a href="https://www.cravencountync.gov/FormCenter/FLI-26/Request-For-Document-Septic-Wells-137">septic and well document request</a>. Include the parcel ID, owner, address, year built if known, and subdivision and lot. Request the original septic permit, drawing and any later repair records.</td></tr>
                            <tr><th scope="row">You are unsure whether the house uses sewer</th><td>The county’s <a href="https://cravencountync.gov/DocumentCenter/View/985/Request-for-Document-Form-PDF">request instructions</a> direct you to check with the sewer department first. Ask about service to the specific address. An empty septic search leaves that question open.</td></tr>
                        </tbody>
                    </table>
                    <p>For example, a 2012 drawing of replacement trenches on a 1995 house may tell you where the repaired field lies while leaving the original tank unmarked. If that is the part you need, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/craven-county/", "NC", "Craven County")}" data-record-help-cta data-track-click="nav" data-track-source-context="craven_older_home_review" data-track-target-type="lead_form">ask for a free SepticPath drawing review</a>. Mention the permit year and the missing feature. If you want its location confirmed on site, include that in your request.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "pender-county".equals(countyPage.countySlug()))
                <section id="installed-system">
                    <h2>Does the Pender County file show a proposed system or the one that was installed?</h2>
                    <p>If you are buying a house in Hampstead or Burgaw and receive a septic permit, read the document title before relying on its drawing. Pender County’s new-structure application separates site approval, permission to install and final inspection. Use the title to decide which record to request next.</p>
                    <table>
                        <caption>What to ask for after the county returns a septic file</caption>
                        <thead><tr><th scope="col">Document in hand</th><th scope="col">Next question</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">Improvement Permit</th><td>This addresses site and soil suitability. Ask whether the county also has a Construction Authorization and a later final inspection for the same parcel.</td></tr>
                            <tr><th scope="row">Construction Authorization with a layout</th><td>This identifies what the installer was authorized to build. Ask for the final wastewater inspection result and any drawing of the installed system. Include the authorization number so staff can match the records.</td></tr>
                            <tr><th scope="row">Final inspection or approval</th><td>Check the parcel, dwelling and inspection date. If the file covers a well as well as septic, confirm which system the approval covers. Ask about later repairs if the drawing leaves the present tank or drainfield location unclear.</td></tr>
                        </tbody>
                    </table>
                    <p>On the <a href="https://www.pendercountync.gov/DocumentCenter/View/164/Septic-Permit-Information-Request-PDF">county records request</a>, enter the parcel PIN, address or subdivision and lot. Leave the permit type and expiration fields in the office section for staff. The <a href="https://pendercountync.gov/DocumentCenter/View/2735/New-Structure-Application-for-Environmental-Health-Permits">county application instructions</a> explain where the final inspection fits.</p>
                    <p>If you have two drawings and cannot tell which one documents the installation, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/pender-county/", "NC", "Pender County")}" data-record-help-cta data-track-click="nav" data-track-source-context="pender_installation_review" data-track-target-type="lead_form">request a free SepticPath file review</a>. Include the document titles and dates. If you need the location confirmed on site, identify the component you need found.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "wake-county".equals(countyPage.countySlug()))
                <section id="sewer-and-old-tank">
                    <h2>The house now uses sewer. What happened to the old septic tank?</h2>
                    <p>A Wake County septic drawing can still appear in iMAPS after a home connects to sewer. Before planning work near the old tank, look for two dates: when the home connected to sewer and when the tank was removed or closed in place. Different records answer those questions.</p>
                    <table>
                        <caption>What to request for a Wake County home that switched to sewer</caption>
                        <thead><tr><th scope="col">If you have this document</th><th scope="col">What to check next</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">Original septic permit and sketch</th><td>Keep the parcel number and permit date. Ask Wake County for any later abandonment permit for that parcel and any documents recording the work.</td></tr>
                            <tr><th scope="row">Raleigh Water connection paperwork</th><td>Check whether the file contains an application or a completed connection. Raleigh Water asks for the applicable Wake County abandonment permit at the connection request stage. Use that permit number to follow up with the county.</td></tr>
                            <tr><th scope="row">An issued abandonment permit</th><td>Wake’s procedure puts the permit before pumping and tank closure. Ask the owner or contractor for the dated work record showing which tanks were removed, filled or crushed in place. A pumping receipt alone leaves that question open.</td></tr>
                        </tbody>
                    </table>
                    <p>For properties served by Raleigh Water, see the <a href="https://raleighnc.gov/water-and-sewer/services/water-and-sewer-projects-acceptance-and-inspection-requirements/water-and">city’s connection instructions</a>. The <a href="https://s3.us-west-2.amazonaws.com/wakegov.com.if-us-west-2/prod/documents/2020-11/Wake%20County%20Wastewater%20System%20Abandonment%20Procedure.pdf">Wake County abandonment procedure</a> explains why a closed tank can remain underground.</p>
                    <p>If the records disagree about which tank the work covered, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/wake-county/", "NC", "Wake County")}" data-record-help-cta data-track-click="nav" data-track-source-context="wake_abandonment_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. Include the parcel and the dates on the documents. If you need the old tank located on site before construction, say where you plan to work.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "lincoln-county".equals(countyPage.countySlug()))
                <section id="manufactured-home">
                    <h2>Which septic paperwork goes with a Lincoln County manufactured home application?</h2>
                    <p>If a seller gives you a septic permit for the home that used to stand on the lot, keep it with the site drawing. Before scheduling delivery, ask Environmental Health which authorization applies to the home you plan to place there. Lincoln County’s manufactured home packet lists two documents to pick up first: a pre-permit letter and a property map from Planning &amp; Inspections.</p>
                    <table>
                        <caption>Documents to gather for the proposed home</caption>
                        <thead><tr><th scope="col">Your situation</th><th scope="col">Next step</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">The lot uses septic</th><td>Take the letter and property map to Environmental Health. Bring any existing permit and layout so staff can compare the proposed placement with the old system. The packet calls for construction authorization for the applicable well or septic work.</td></tr>
                            <tr><th scope="row">The home will use public utilities</th><td>Ask the city or county public works office about the applicable taps. The packet asks for the payment receipt. If the home will use public water and private septic, identify both when you ask which documents to submit.</td></tr>
                            <tr><th scope="row">You are moving a used manufactured home</th><td>Also obtain the moving permit from the tax office in the county the home is leaving. Keep it with the paperwork for the destination lot.</td></tr>
                        </tbody>
                    </table>
                    <p>If the lot is in Lincolnton or its extraterritorial jurisdiction, the packet also calls for prior City Zoning approval. Check the remaining application items in the <a href="https://www.lincolncountync.gov/DocumentCenter/View/22731/Manufactured-Home-Packet_8-23-2024">county manufactured home permit packet</a>.</p>
                    <p>If you have only a permit number, <a href="https://lincolncountync.nextrequest.com/">request the existing permit and layout</a> using the destination address or parcel number. If you have the drawing but cannot tell which home it serves, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/lincoln-county/", "NC", "Lincoln County")}" data-record-help-cta data-track-click="nav" data-track-source-context="lincoln_home_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. If you need the tank or drainfield located on site, say which feature you want confirmed.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "forsyth-county".equals(countyPage.countySlug()))
                <section id="deck-site-plan">
                    <h2>Can you use your old septic drawing to plan a deck in Forsyth County?</h2>
                    <p>Use the drawing as a starting point. For a deck on property served by septic, Forsyth County requires a Health Department Release before the building permit. The septic file describes the system when it was permitted. Your release site plan needs to show where the deck will go now.</p>
                    <table>
                        <caption>Preparing a deck site plan for a Winston-Salem area property</caption>
                        <thead><tr><th scope="col">What you have</th><th scope="col">What to put on the plan</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A septic permit and soil evaluation sheet</th><td>Identify the house, tank, drainfield and reserved repair area wherever the file shows them. Keep approximate locations labeled as approximate. If the repair area is missing, flag it for Environmental Health.</td></tr>
                            <tr><th scope="row">A sketch of the proposed deck</th><td>Show its footprint against the existing house, driveway and property boundaries. The county’s example shows structure dimensions and distances to boundaries. Use your own measurements.</td></tr>
                            <tr><th scope="row">A drawing that no longer matches the yard</th><td>Mark what changed and call Environmental Health at <a href="tel:+13367033225">336-703-3225</a> before relying on the old dimensions. The release application also asks for the NC 811 ticket number and marking visit date before the county investigation.</td></tr>
                        </tbody>
                    </table>
                    <p>Use the example site plan in the <a href="https://www.co.forsyth.nc.us/publichealth/assets/documents/septic_release.pdf">county release application</a>. If someone else will sign for the owner, the <a href="https://co.forsyth.nc.us/publichealth/environmentalhealth/septic_additions.aspx">county additions page</a> links the owner’s agent authorization form.</p>
                    <p>If you cannot tell which outline is the drainfield or the repair area, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/forsyth-county/", "NC", "Forsyth County")}" data-record-help-cta data-track-click="nav" data-track-source-context="forsyth_deck_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. Mention the planned deck and which label is unclear. If you need a component located on site, say which one.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "onslow-county".equals(countyPage.countySlug()))
                <section id="paper-permit">
                    <h2>What if your Onslow County address does not turn up a septic drawing?</h2>
                    <p>If Citizen Access has no drawing for your address, give Environmental Health another way to find the paper file. Onslow files paper records under an owner, facility, subdivision or mobile home park name. Choose the clues that fit your property.</p>
                    <table>
                        <caption>What to include in an Onslow paper permit request</caption>
                        <thead><tr><th scope="col">Property clue</th><th scope="col">What to send</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A house has changed hands</th><td>Start with the current address. Add the previous owner’s name as it appears on your deed, if known. Label it as a prior owner so staff can try that name in the paper index.</td></tr>
                            <tr><th scope="row">The deed describes a subdivision lot</th><td>Copy the subdivision name, section, block and lot exactly as recorded. Two sections can use the same lot number. Leave a missing section or block blank.</td></tr>
                            <tr><th scope="row">The home is in a mobile home park</th><td>Give the park name and address, then identify the home’s lot or space separately. If the response shows the whole park, ask which drawing or permit identifies the system serving that space.</td></tr>
                        </tbody>
                    </table>
                    <p>Onslow’s <a href="https://www.onslowcountync.gov/756/Records">Environmental Health records instructions</a> list written requests by email or through the <a href="https://onslowcountync.nextrequest.com/">county request portal</a>. You can write, “Please search for the septic operation permit and any attached layout for [address]. The property was recorded as [subdivision or park, section, block, lot]. A previous owner was [name, if known].”</p>
                    <p>When a scan arrives, compare the lot description and building outline with your property before relying on the drawing. If the file names the park or subdivision but leaves the served home unclear, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/onslow-county/", "NC", "Onslow County")}" data-record-help-cta data-track-click="nav" data-track-source-context="onslow_paper_review" data-track-target-type="lead_form">ask SepticPath to review the drawing for free</a>. If you need someone to identify the tank or drainfield on site, specify which feature needs locating.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "cumberland-county".equals(countyPage.countySlug()))
                <section id="layout-or-redraw">
                    <h2>Do you need a copy of the septic layout or a new plot plan?</h2>
                    <p>If Citizen Connect shows a permit for your Fayetteville-area property but you cannot see where the drainfield runs, start with the drawing on file. Cumberland County also offers two ways to have a plot plan redrawn.</p>
                    <table>
                        <caption>Cumberland County options for an existing septic layout</caption>
                        <thead><tr><th scope="col">What you need</th><th scope="col">Where to start</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">A copy of the original sketch</th><td>Use the county’s <a href="https://cumberlandcountync.nextrequest.com/">public records portal</a>. Give the property address and parcel number. Ask for the septic layout and any later repair sketch. Include the permit number if you found one.</td></tr>
                            <tr><th scope="row">A redrawn plan using the file</th><td>Call Water and Sewage at <a href="tel:+19104333667">910-433-3667</a> and ask whether the file has enough detail for an office redraw. The county lists $25 for a redraw without a visit.</td></tr>
                            <tr><th scope="row">A redrawn plan that needs a visit</th><td>The county lists $125 for a redraw with a visit. Describe which feature you need located and ask what the visit includes before requesting it.</td></tr>
                        </tbody>
                    </table>
                    <p>For example, if the tank appears on the sketch but the drainfield is absent, ask whether the original file has another sheet. The <a href="https://www.cumberlandcountync.gov/departments/public-health-group/public-health/environmental/water-sewage">Water and Sewage fee schedule</a> prices the two redraw services separately. Confirm any charge for copying an existing record with the records office.</p>
                    <p>If you have the drawing and cannot tell which part it shows, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/cumberland-county/", "NC", "Cumberland County")}" data-record-help-cta data-track-click="nav" data-track-source-context="cumberland_layout_review" data-track-target-type="lead_form">ask for a free SepticPath drawing review</a>. Tell us which feature you need to identify. If you want its location confirmed on site, mention that separately.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "alamance-county".equals(countyPage.countySlug()))
                <section id="before-an-addition">
                    <h2>Planning an addition on septic in Alamance County?</h2>
                    <p>Before you take a drawing to Building Inspections, count the bedrooms the home will have after the work. That answer changes which application Alamance County tells you to use.</p>
                    <dl>
                        <dt>You need the old layout to draw your plans</dt>
                        <dd>Use the Environmental Health information request on the <a href="https://www.alamancecountync.gov/online_services/connect/public_records_request.php">county records page</a>. Ask for the septic permit and its drawing. Compare the proposed footprint with the house, tank and drainfield shown on the map. Mark any missing dimensions as unknown.</dd>
                        <dt>You plan an addition with the same bedroom count</dt>
                        <dd>Ask Environmental Health whether your project needs an Existing Wastewater System Authorization. For that review, identify the property corners and stake the proposed footprint. A county specialist checks the existing tank and drainfield on site. If approved, take the authorization to Building Inspections.</dd>
                        <dt>The addition increases the bedroom count</dt>
                        <dd>Alamance directs you to the soil evaluation and upgrade application. For example, an owner adding a fourth bedroom to a three-bedroom home should tell Environmental Health both counts before applying. See the <a href="https://www.alamancecountync.gov/health_human_services/environmental_health/programs/on_site_wastewater/applying_for_existing_wastewater_authorization.php">county instructions for additions and replacements</a>.</dd>
                    </dl>
                    <p>Can you match the permit sketch to the proposed addition? If a measurement or label is unclear, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/alamance-county/", "NC", "Alamance County")}" data-record-help-cta data-track-click="nav" data-track-source-context="alamance_addition_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. Include the parcel, your planned bedroom count and the part of the sketch you cannot place. If you want the system located on site, say which components you need identified.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "johnston-county".equals(countyPage.countySlug()))
                <section id="addition-documents">
                    <h2>Is the Johnston County septic search result enough for a home addition?</h2>
                    <p>If you have only a permit number or status, ask for the permit copy and lot drawing. <a href="https://www.johnstonnc.gov/insp/content.cfm?pageid=137">Johnston County’s additions checklist</a> lists the Environmental Health permit, site plan and digital construction plans separately. Put the three side by side before you submit.</p>
                    <table>
                        <caption>What to compare before submitting an addition in Johnston County</caption>
                        <thead><tr><th scope="col">Document</th><th scope="col">Check before you apply</th></tr></thead>
                        <tbody>
                            <tr><th scope="row">Environmental Health permit</th><td>Find the lot drawing, septic location and any well. If the search gives you a status without the drawing, call <a href="tel:+19199895180">919-989-5180</a> with the permit number and request the missing pages.</td></tr>
                            <tr><th scope="row">Site plan</th><td>Compare the proposed addition with the septic and well locations. If the sketch leaves the drainfield unclear, ask for any installation or repair layout. Check which site plan instructions apply to your lot with the county or municipality.</td></tr>
                            <tr><th scope="row">Digital floor plan</th><td>Check the room labels and count the bedrooms in the finished home, including existing ones. Compare that total with the bedroom count on the septic permit.</td></tr>
                        </tbody>
                    </table>
                    <p>For example, converting an attached garage into a fourth bedroom can leave the house outline unchanged. If the permit shows three bedrooms, ask Environmental Health whether a later approval covers four or what review is needed. The <a href="https://www.johnstonnc.gov/insp/content.cfm?pageid=85">county building permit requirements</a> call for the bedroom counts to match.</p>
                    <p>If the permit and plans disagree, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/johnston-county/", "NC", "Johnston County")}" data-record-help-cta data-track-click="nav" data-track-source-context="johnston_addition_review" data-track-target-type="lead_form">request a free review of the septic documents</a>. Include the permit date and proposed room use. If you also need someone to locate the tank or drainfield on site, specify which one.</p>
                </section>
                <section id="match-the-dwelling">
                    <h2>Does the Johnston County search result belong to your dwelling?</h2>
                    <p>The county’s <a href="https://www.johnstonnc.gov/envhealth/eh_permit_by_address1.cfm">septic and well address search</a> ignores a letter attached to the house number. For example, searching for a fictional address of 123A Main Street can return a record indexed under 123 Main. Before handing that result to a buyer or contractor, check which dwelling the file describes.</p>
                    <dl>
                        <dt>The street matches, but an address letter is missing</dt>
                        <dd>Keep the full address with the letter in your notes. Compare the parcel number, lot and house position on the permit drawing if available. If two dwellings share the parcel, the parcel number alone cannot settle which one the permit serves.</dd>
                        <dt>You have a permit number and inspection status, but no layout</dt>
                        <dd>Save the number and date. Ask Environmental Health for a copy of that septic permit and every drawing attached to it. Specify the full address and which dwelling you mean. If the result is a well record, ask for the separate wastewater file.</dd>
                        <dt>The result says “On Hold”</dt>
                        <dd>Call Environmental Health at <a href="tel:+19199895180">919-989-5180</a> with the permit number and ask which inspection is on hold and what the office needs next. The status label alone gives no reason for the hold.</dd>
                    </dl>
                    <p>For a copy request, email <a href="mailto:envhealth@johnstonnc.gov">envhealth@johnstonnc.gov</a>. For example: “I searched for [full address, including unit or lot letter]. Permit [number] came up under [returned address]. Does the file serve the dwelling on [parcel/lot]? Could you send its septic permit, layout and any later repair drawing?” <a href="https://www.johnstonnc.gov/septicpermitlookup">Johnston County permit status and copy instructions</a>.</p>
                    <p>If the county sends a scan and you still cannot match it to the house, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/johnston-county/", "NC", "Johnston County")}" data-record-help-cta data-track-click="nav" data-track-source-context="johnston_dwelling_review" data-track-target-type="lead_form">ask SepticPath for a free file review</a>. Include the address letter and the detail that differs. If you also want someone to locate the system on site, mention that separately.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "union-county".equals(countyPage.countySlug()))
                <section id="record-or-inspection">
                    <h2>Union County septic permit lookup: which service do you need?</h2>
                    <p>If you want the drawing for a home near Monroe, start with the county’s <a href="https://lfportal.unioncountync.gov/Forms/WellSepticPermitRequest">existing septic and well records request</a>. If you plan to build a deck or pool on that property, an old drawing is useful for planning, but there is a second step. Union County Environmental Health requires an existing-system inspection before new construction on a lot served by septic.</p>
                    <dl>
                        <dt>I found the house in Evolve. Where is the septic sketch?</dt>
                        <dd>Keep the building permit number, street address and parcel ID. Ask Environmental Health for the septic installation drawing and any later repair layout for that parcel. A building permit result can help identify the project. An empty search leaves the septic history open.</dd>
                        <dt>I need a copy for my buyer or contractor.</dt>
                        <dd>The county fee schedule lists $10 for permit record requests. Check which documents came back, including their dates and lot numbers. If a later repair is mentioned but the drawing is missing, reference that repair number when you ask for the remaining page.</dd>
                        <dt>I have the drawing and a contractor ready to build.</dt>
                        <dd>The county lists $125 for an existing-system compliance inspection. It includes decks, pools, garages and irrigation in its construction guidance. Ask Environmental Health how to request the visit and how to have underground utilities identified before staff arrive.</dd>
                    </dl>
                    <p>For example, a seller’s sketch may show the tank behind the house while your pool plan shows only the edge of the water. Give Environmental Health the parcel number, sketch date and proposed footprint. Ask which plan details staff need before the visit. If the records form will not open, call <a href="tel:+17042833553">704-283-3553</a>. Confirm the current charge for the service you need. <a href="https://www.unioncountync.gov/government/departments-a-e/environmental-health/environmental-health-fees">County fee schedule</a> · <a href="https://www.unioncountync.gov/government/departments-a-e/environmental-health/septic-systems">Existing-system inspection instructions</a>.</p>
                    <p>Have a permit but cannot match its sketch to the project area? <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/union-county/", "NC", "Union County")}" data-record-help-cta data-track-click="nav" data-track-source-context="union_nc_project_review" data-track-target-type="lead_form">Ask SepticPath to review the file for free</a>. Include the parcel and planned work. If you also want help locating the system on site, say so in your request.</p>
                </section>
            @endif
            @if ("NC".equals(state.stateCode()) && "davidson-county".equals(countyPage.countySlug()))
                <section id="find-the-installed-system">
                    <h2>Find the septic record for a Davidson County, NC home</h2>
                    <p>Start with <a href="https://webgis.co.davidson.nc.us/davidsongis/">Davidson County WebGIS</a>. Search by street address or parcel number, select the lot containing the house, and open its well and septic documents. Write down the parcel number before opening a scan. Compare the road, lot number and house location on the drawing with the home you are checking.</p>
                    <h3>Which page tells you what was installed?</h3>
                    <dl>
                        <dt>An improvement permit is the only page in the file</dt>
                        <dd>It describes the site's suitability for the proposed system. For an existing house, ask for the operation permit and installation sketch. Include the improvement permit number so staff can follow the same file.</dd>
                        <dt>You found an authorization to construct or a repair authorization</dt>
                        <dd>Check the proposed work and issue date. If a seller says the field was replaced, ask for the inspection or completion record for that repair. A dated approval to do the work leaves the installation date open.</dd>
                        <dt>The map shows your parcel, but the septic documents are missing or describe another lot</dt>
                        <dd>Keep the parcel number and note exactly which document you need. Use the <a href="https://lf.davidsoncountync.gov/Forms/EHRecordsRequest">Environmental Health records request</a>. Select <strong>Septic System</strong> and supply the owner name, parcel number, property address and your contact details. The form also has space for former owners and repair information.</dd>
                    </dl>
                    <p>For example, if the map shows two houses on one parcel and the drawing shows only one, tell staff which house you mean. Ask: “Does this operation permit cover the dwelling at my address, and is there a later repair drawing for its field?” The county form advises allowing up to two business days for the request. See the <a href="https://www.co.davidson.nc.us/205/Environmental-Health">county’s records and permit links</a> and its <a href="https://www.co.davidson.nc.us/DocumentCenter/View/165/Septic-Tank-Permitting-Information-PDF">explanation of permit types</a>.</p>
                    <p>Have the parcel number and a scan you cannot match? <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/davidson-county/", "NC", "Davidson County")}" data-record-help-cta data-track-click="nav" data-track-source-context="davidson_nc_scan_review" data-track-target-type="lead_form">Ask SepticPath to review the record for free</a>. Include the file date and the detail that differs. If you also want someone to locate the system on site, mention that separately.</p>
                </section>
            @endif
            @if ("TN".equals(state.stateCode()) && "davidson-county".equals(countyPage.countySlug()))
                <p>Looking for a property in Lexington, North Carolina? <a href="/septic-records-checklist/north-carolina/davidson-county/#find-the-installed-system">Search Davidson County, NC septic records</a>.</p>
            @endif
            @if ("NC".equals(state.stateCode()) && "harnett-county".equals(countyPage.countySlug()))
                <section id="lookup-by-address">
                    <h2>Look up a Harnett County septic permit by address</h2>
                    <p>Find the house on <a href="https://www.harnett.org/gis/">Harnett County GIS</a> using the street number and road name. Select the parcel containing the house and copy its PIN and PID as labeled. The county’s GIS page links to its Permit Search App under the question about septic permits.</p>
                    <dl>
                        <dt>The map shows the property but no septic drawing</dt>
                        <dd>Open the permit search for that parcel. Save any septic permit number and date. A parcel outline alone cannot locate the tank or drainfield.</dd>
                        <dt>The result is a building permit</dt>
                        <dd>Keep the number as a reference. Ask Environmental Health for the wastewater installation drawing and later repair records associated with the same parcel.</dd>
                        <dt>The address returns several homes or the app will not open</dt>
                        <dd>Give Environmental Health the street address, parcel identifiers and the specific home you mean. Call <a href="tel:+19108937547">910-893-7547</a> and ask which records they can search for that system.</dd>
                    </dl>
                    <p>Have a parcel or permit number but still need the drawing? <a href="${RecordHelpEntry.of("location").link("/septic-records-checklist/north-carolina/harnett-county/", "NC", "Harnett County")}" data-record-help-cta data-track-click="nav" data-track-source-context="harnett_address_sketch" data-track-target-type="lead_form">Ask us to find the septic layout</a>. If you need someone to locate it in the yard, mention that in your request.</p>
                </section>
            @endif
                    @if ("NC".equals(state.stateCode()) && "henderson-county".equals(countyPage.countySlug()))
                        <section id="henderson-archive">
                            <h2>Which Henderson County permit search covers your home?</h2>
                            <p>Start with the installation or repair year. The county lists its modern portal for 2004 onward and its legacy archive for 1968–2004. For a 2004 file, check both. A newer repair can have a separate entry from the original installation.</p>
                            <p>The county says many 1979–1983 records are missing. If you get an empty result, note the database and search terms you tried before requesting a file check. <a href="https://www.hendersoncountync.gov/health/page/search-septic-well-permits">Open the county’s two permit searches</a>.</p>
                            <a href="${RecordHelpEntry.of("missing").link("/septic-records-checklist/north-carolina/henderson-county/", "NC", "Henderson County")}" data-record-help-cta data-track-click="nav" data-track-source-context="henderson_archive_gap" data-track-target-type="lead_form">Get help with my missing permit →</a>
                        </section>
                        <section id="developer-name">
                            <h2>What if a developer owned the lot when the septic permit was issued?</h2>
                            <p>For an older Henderson County subdivision, the name on the original application may belong to the developer. Use the deed history in GIS to find a name to try, then use the subdivision and lot to narrow the result. One developer may have filed permits for several homes on the same road.</p>
                            <table>
                                <caption>Turning a subdivision deed into a legacy permit search</caption>
                                <thead><tr><th scope="col">Clue in the property file</th><th scope="col">How to use it</th></tr></thead>
                                <tbody>
                                    <tr><th scope="row">An individual owned the parcel</th><td>In the legacy Owner Name field, enter the surname, a comma and the first name without a space. Add the road name in Directions if several results share that owner.</td></tr>
                                    <tr><th scope="row">The deed names a company</th><td>The legacy archive instructs users to put periods between words in a business name. For a fictional developer called Cedar Ridge Homes, try <strong>cedar.ridge.homes</strong>.</td></tr>
                                    <tr><th scope="row">The developer appears on several lots</th><td>In Directions, enter the subdivision name followed by the lot number. Open the attached scan and compare the lot, section if shown, and drawing with your deed. A shared road and developer name alone leave the lot unresolved.</td></tr>
                                </tbody>
                            </table>
                            <p>Use the search fields in the <a href="https://ehlegacypermits.hendersoncountync.gov/">county legacy archive</a>. The <a href="https://www.hendersoncountync.gov/DocumentCenter/View/380/Permit-Search-Tips">county search guide</a> also explains how to find deed history and check for later repairs.</p>
                            <p>If two scans look plausible, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/henderson-county/", "NC", "Henderson County")}" data-record-help-cta data-track-click="nav" data-track-source-context="henderson_developer_review" data-track-target-type="lead_form">request a free SepticPath drawing review</a>. Include the lot number and the detail that differs. If you need a component located on site, specify which one.</p>
                        </section>
                    @endif
            @if (thurstonDrawingSearch)
                <p class="county-record-start__identifiers"><strong>Find the filed septic drawing</strong>Use your street address to get the 11-digit tax parcel number. If you already have it, start with the permit search.</p>
                <ol class="county-record-start__steps">
                    <li><a href="${countyPage.parcelAnchorUrl()}" target="_blank" rel="noreferrer" data-track-click="nav" data-track-source-context="thurston_as_built_parcel" data-track-target-type="official_source">${countyPage.parcelAnchorLabel()}</a></li>
                    <li><a href="${countyRecordStart.officialUrl()}" target="_blank" rel="noreferrer" data-county-record-start-official data-record-official-link data-track-click="nav" data-track-source-context="county_records_premium_official" data-track-target-type="official_source">${countyRecordStart.officialLabel()}</a></li>
                    <li><a href="${countyRecordStart.alternateUrl()}" target="_blank" rel="noreferrer" data-record-official-link data-track-click="nav" data-track-source-context="county_records_start_alternate" data-track-target-type="official_source">${countyRecordStart.alternateLabel()}</a> if the archive has no drawing.</li>
                </ol>
            @elseif (princeWilliamInspection)
                <p class="county-record-start__identifiers">
                    <strong>Find a past septic inspection or permit</strong>
                    Search by street address or GPIN. Look for a filed installation inspection or approval.
                    If the archive is unavailable,
                    <a href="${countyPage.officeUrl()}"
                       data-record-official-link
                       data-track-click="nav"
                       data-track-source-context="prince_william_records_fallback"
                       data-track-target-type="official_source">contact the Health District</a>.
                </p>
                <p class="county-record-start__note">
                    <strong>Need a current inspection for a sale or refinance?</strong>
                    Hire a Virginia-licensed onsite sewage system operator, installer, or soil evaluator.
                    Check your lender’s requirements and
                    <a href="https://www.dpor.virginia.gov/LicenseLookup"
                       data-track-click="nav"
                       data-track-source-context="prince_william_inspector_license"
                       data-track-target-type="official_source">verify the inspector’s license</a>.
                </p>
            @else
                <p class="county-record-start__identifiers"><strong>Have ready</strong> ${countyRecordStart.identifiers()}</p>
                @if (!countyRecordStart.note().isBlank())
                    <p class="county-record-start__note">${countyRecordStart.note()}</p>
                @endif
            @endif
            <div class="county-record-start__actions">
                @if (!thurstonDrawingSearch)
                <a class="button button--primary"
                   href="${countyRecordStart.officialUrl()}"
                   target="${countyRecordStart.opensNewWindow() ? "_blank" : null}"
                   rel="${countyRecordStart.opensNewWindow() ? "noreferrer" : null}"
                   data-county-record-start-official
                   data-record-official-link
                   data-track-click="nav"
                   data-track-source-context="county_records_premium_official"
                   data-track-target-type="official_source">${countyRecordStart.officialLabel()}</a>
                @if (!countyRecordStart.alternateUrl().isBlank())
                    <a class="county-record-start__help"
                       href="${countyRecordStart.alternateUrl()}"
                       data-record-official-link
                       data-track-click="nav"
                       data-track-source-context="county_records_start_alternate"
                       data-track-target-type="official_source">${countyRecordStart.alternateLabel()}</a>
                @endif
                @endif
                @if (princeWilliamInspection)
                    <a class="button button--secondary"
                       href="https://www.vdh.virginia.gov/environmental-health/onsite-sewage-water-services-updated/septic-system-and-private-well-service-providers/"
                       target="_blank"
                       rel="noreferrer"
                       data-track-click="nav"
                       data-track-source-context="prince_william_field_inspection_provider"
                       data-track-target-type="official_source">Find a local septic professional</a>
                @endif
                <a class="county-record-start__help"
                   href="${RecordHelpEntry.of("missing").link(countyPage.path(state.slug()), state.stateCode(), countyPage.countyName())}"
                   data-record-help-cta
                   data-track-click="nav"
                   data-track-source-context="county_records_premium_hero"
                   data-track-target-type="lead_form">Investigate my property</a>
            </div>
        </div>
    </section>

    @if (countySearchGuide != null || "AZ::maricopa-county".equals(countyPage.key())
            || "IN::tippecanoe-county".equals(countyPage.key()) || "NC::union-county".equals(countyPage.key())
            || "NC::guilford-county".equals(countyPage.key()))
        <details class="county-record-start__details container">
            <summary>Local search steps and fallback</summary>
            @if (countySearchGuide != null)
                @template.tags.countySearchGuide(entry = countySearchGuide, recordHelpUrl = RecordHelpEntry.of("missing").link(countyPage.path(state.slug()), state.stateCode(), countyPage.countyName()))
            @endif
            @template.tags.countySearchQuickStart(countyKey = countyPage.key(), recordHelpUrl = RecordHelpEntry.of("missing").link(countyPage.path(state.slug()), state.stateCode(), countyPage.countyName()))
        </details>
    @endif

    @if ("NC".equals(state.stateCode()) && "guilford-county".equals(countyPage.countySlug()))
        <section class="container section section--tight" id="off-parcel-drainfield">
            <h2>Why does my Guilford County septic drawing show the drainfield across the property line?</h2>
            <p><a href="https://www.guilfordcountync.gov/government/departments-and-agencies/health-and-human-services-agency/public-health/environmental-health/site-wastewater">Guilford County Environmental Health</a> says a system can be on another property. Before relying on a drawing that crosses a boundary, check which house the permit serves and which parcel contains the field. Start with the house address in <a href="https://gisdv.guilfordcountync.gov/guilford/">Guilford GIS</a> and select <strong>Well &amp; Septic</strong>.</p>
            <table>
                <caption>Which record to check when the field appears outside your lot</caption>
                <thead><tr><th scope="col">What the drawing shows</th><th scope="col">What to check next</th></tr></thead>
                <tbody>
                    <tr><th scope="row">A different house or lot number</th><td>Compare the permit address, subdivision and lot with your parcel. Give Environmental Health your REID, PIN and the permit number. Ask which dwelling the file serves before using its measurements.</td></tr>
                    <tr><th scope="row">Your house, but an older boundary</th><td>Compare the dated sketch with the recorded plat. If the tract was divided, ask for the original installation drawing and any later repair plan indexed under the earlier parcel.</td></tr>
                    <tr><th scope="row">A line leading to a second lot</th><td>Follow the labels to see whether the second lot contains the installed field or an area reserved for repairs. If the plan cites an easement, copy the book and page and look for the document through the <a href="https://www.guilfordcountync.gov/government/register-deeds/recording-and-real-estate">Guilford County Register of Deeds</a>.</td></tr>
                </tbody>
            </table>
            <p>For example, if the sketch labels Lot 8 as the house and Lot 9 as the repair area, keep the working drainfield location open until you find the installed lines. Ask the county, “Which drawing shows the trenches serving Lot 8, and was a later repair recorded on Lot 9?”</p>
            <p>If you have conflicting drawings, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/guilford-county/", "NC", "Guilford County")}" data-record-help-cta data-track-click="nav" data-track-source-context="guilford_off_parcel_review" data-track-target-type="lead_form">request a free septic drawing review</a>. Include the two lot references and the date of each drawing. If you also need the tank or drainfield located on site, specify which component you need confirmed.</p>
        </section>
    @endif

    @if ("NC".equals(state.stateCode()) && "iredell-county".equals(countyPage.countySlug()))
        <section class="container section section--tight" id="replacement-home">
            <h2>Can a replacement home use the existing septic system in Iredell County?</h2>
            <p>Check two things before choosing the county application. How many bedrooms does the operation permit cover, and where will the new house sit relative to the system? Iredell County requires Environmental Health approval before the building permit, even if you plan to keep the same bedroom count.</p>
            <p>Search the address in <a href="https://iredellcountync.mapgeo.io/datasets/properties">Iredell County GIS</a>, select the property and scroll to Septic Records in Property Information. Open the most recent operation permit for your lot. Compare the bedroom count with the floor plan and mark the proposed house footprint on a copy of the layout.</p>
            <table>
                <caption>Which Iredell County septic application fits your replacement home?</caption>
                <thead><tr><th scope="col">What you find</th><th scope="col">What to ask Environmental Health for</th></tr></thead>
                <tbody>
                    <tr><th scope="row">The bedroom count fits and the proposed house appears clear of the system</th><td>Request existing system approval. Include the house dimensions and location so the county can check well and septic setbacks.</td></tr>
                    <tr><th scope="row">The new home has more bedrooms than the permit allows</th><td>Ask for a Septic Expansion Improvement Permit, even if the house stays on its original footprint.</td></tr>
                    <tr><th scope="row">The new footprint comes too close to the system</th><td>Ask about a Septic Relocation Improvement Permit. Flag any extra bedrooms at the same time. The county lists soil evaluations and backhoe pits for both expansion and relocation.</td></tr>
                    <tr><th scope="row">No record turns up and both size and location are unknown</th><td>Apply for an Existing Septic System Inspection for the new home. After the visit, the specialist can tell you whether further evaluation is needed.</td></tr>
                </tbody>
            </table>
            <p>For example, a wider three-bedroom home could extend toward the drainfield even when the old permit covers three bedrooms. Measure how far the new wall moves toward the field and show both footprints on your sketch. Use the <a href="https://www.iredellcountync.gov/DocumentCenter/View/21906/New-or-Replacement-Homes-with-Existing-Septic-Systems-2023">county replacement-home checklist</a> for site preparation and application steps.</p>
            <p>If you found a permit but cannot tell which side of the house the field occupies, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/iredell-county/", "NC", "Iredell County")}" data-record-help-cta data-track-click="nav" data-track-source-context="iredell_replacement_review" data-track-target-type="lead_form">request a free drawing review</a>. Include the permit date and the change you plan to make. If you also need someone to locate the tank or field on site, specify which one.</p>
        </section>
    @endif

    @if ("NC".equals(state.stateCode()) && "pitt-county".equals(countyPage.countySlug()))
        <section class="container section section--tight" id="parcel-or-site-plan">
            <h2>Does this Pitt County septic drawing belong to my lot?</h2>
            <p>Start with the parcel in <a href="https://www.pittcountync.gov/1210/Real-Estate-Records">Pitt County’s Online Parcel Information System (OPIS)</a>. Search by address, owner or parcel number. Follow the deed or plat reference and write down the subdivision, lot and book/page when available. Compare those details with the heading and sketch on the septic file.</p>
            <table>
                <caption>What to request after a Pitt County parcel search</caption>
                <thead><tr><th scope="col">What you found</th><th scope="col">Your next step</th></tr></thead>
                <tbody>
                    <tr><th scope="row">An OPIS map or recorded plat with lot lines only</th><td>Give <a href="https://www.pittcountync.gov/378/On-Site-Wastewater-Septic-Systems">Pitt County Environmental Health</a> the parcel number and legal lot. Ask for the septic permit and any approved drawing showing the initial drainfield and designated repair area. A blank space on a plat does not establish that it is available for a shed.</td></tr>
                    <tr><th scope="row">A septic drawing with the right street but a different lot number</th><td>Send the permit number, the lot recorded on the drawing and the deed or plat reference for your lot. Ask which parcel the file serves and whether a later split or renumbering explains the difference. Keep the location unresolved until you can link the lots.</td></tr>
                    <tr><th scope="row">The lot matches, but the sketch says “proposed”</th><td>Ask for the final installation record and any later repair drawing for that lot. Check which components each document actually shows before using it to discuss work on the property.</td></tr>
                </tbody>
            </table>
            <p>For example, if your deed says Lot 7B and an older plan shows one undivided Lot 7, the same driveway on both maps is only a clue. Ask the county which current lot contains the approved system and repair area.</p>
            <p>If you have both documents and the lot or drawing still does not match, <a href="${RecordHelpEntry.of("review").link("/septic-records-checklist/north-carolina/pitt-county/", "NC", "Pitt County")}" data-record-help-cta data-track-click="nav" data-track-source-context="pitt_parcel_review" data-track-target-type="lead_form">request a free septic drawing review</a>. Include the parcel number and the detail you cannot reconcile. If you need someone to locate a tank or drainfield on site, say which component and why you need its position confirmed.</p>
        </section>
    @endif

    @if (countyAccessProfile != null)
        <section class="section section--tight county-access-workflow-section">
            <div class="container">
                <div class="county-access-workflow county-access-workflow--${countyAccessProfile.tone()}"
                     id="county-access-workflow"
                     data-county-access-workflow
                     data-county-key="${countyAccessProfile.countyKey()}"
                     data-county-mode="${countyAccessProfile.mode()}"
                     data-county-profile-scope="${countyAccessProfile.profileScope()}"
                     data-county-capability-tier="${countyAccessProfile.capabilityTier()}"
                     data-county-route-reviewed-at="${editorialLastReviewedAt}"
                     data-county-acquisition-method="${countyAcquisitionProfile != null ? countyAcquisitionProfile.acquisitionMethod() : ""}"
                     data-county-address-or-parcel="${countyAcquisitionProfile != null && countyAcquisitionProfile.requiresAddressOrParcel()}"
                     data-county-document-selection-required="${countyAcquisitionProfile != null && countyAcquisitionProfile.requiresOfficialDocumentSelection()}"
                     data-county-primary-url="${countyAccessProfile.primaryUrl()}"
                     data-county-secondary-url="${countyAccessProfile.secondaryUrl()}"
                     data-county-primary-label="${countyAccessProfile.primaryLabel()}"
                     data-county-agency="${countyAcquisitionProfile != null ? countyAcquisitionProfile.agency() : ""}"
                     data-county-fee="${countyAcquisitionProfile != null ? countyAcquisitionProfile.feeLabel() : ""}"
                     data-county-timing="${countyAcquisitionProfile != null ? countyAcquisitionProfile.timingLabel() : ""}"
                     data-county-manual-boundary="${countyAcquisitionProfile != null ? countyAcquisitionProfile.manualCompletionBoundary() : ""}"
                     data-county-recipient="${countyAcquisitionProfile != null && countyAcquisitionProfile.officialRecipientVerified() ? countyAcquisitionProfile.recipientEmail() : ""}"
                     data-county-email-subject="${countyAcquisitionProfile != null && countyAcquisitionProfile.officialRecipientVerified() ? countyAcquisitionProfile.emailSubject() : ""}">
                    <header class="county-access-workflow__header">
                        <div>
                            <h2>${countyAcquisitionProfile != null ? countyAcquisitionProfile.methodHeading() : "Prepare property details"}</h2>
                        </div>
                        <span class="county-access-workflow__badge">${countyAccessProfile.modeLabel()}</span>
                    </header>

                    @if (countyAcquisitionProfile == null)
                    <div class="county-access-workflow__layout">
                        <form class="county-access-workflow__case" data-county-access-case>
                            <label>
                                <span>Property address</span>
                                <input type="text"
                                       maxlength="180"
                                       autocomplete="street-address"
                                       placeholder="Street, city, state, ZIP"
                                       data-county-access-address>
                            </label>
                            <label>
                                <span>Parcel, GPIN, PIN, or Tax ID <small>optional</small></span>
                                <input type="text"
                                       maxlength="100"
                                       autocomplete="off"
                                       placeholder="Use the local property identifier"
                                       data-county-access-parcel>
                            </label>
                            <button class="button button--secondary" type="button" data-county-access-copy>Copy search details</button>
                            <p class="county-access-workflow__privacy">Your details stay on this device while you prepare.</p>
                            <p class="county-access-workflow__status" data-county-access-status aria-live="polite"></p>
                        </form>

                        <div class="county-access-workflow__plan">
                            <div>
                                <span class="county-access-workflow__step">02 · Complete the official action</span>
                                <ol>
                                    @for (var step : countyAccessProfile.steps())
                                        <li>${step}</li>
                                    @endfor
                                </ol>
                            </div>
                            <div class="county-access-workflow__actions">
                                <a class="button button--primary"
                                   href="${countyAccessProfile.primaryUrl()}"
                                   target="_blank"
                                   rel="noreferrer"
                                   data-county-access-official
                                   data-track-click="nav"
                                   data-track-source-context="county_access_workflow_primary"
                                   data-track-target-type="official_source">${countyAccessProfile.primaryLabel()}</a>
                                @if (countyAccessProfile.hasSecondaryAction())
                                    @if (countyAccessProfile.secondaryUrl().startsWith("http"))
                                        <a class="button button--secondary"
                                           href="${countyAccessProfile.secondaryUrl()}"
                                           target="_blank"
                                           rel="noreferrer"
                                           data-county-access-official
                                           data-track-click="nav"
                                           data-track-source-context="county_access_workflow_secondary"
                                           data-track-target-type="official_source">${countyAccessProfile.secondaryLabel()}</a>
                                    @else
                                        <a class="button button--secondary"
                                           href="${countyAccessProfile.secondaryUrl()}"
                                           data-track-click="nav"
                                           data-track-source-context="county_access_workflow_secondary"
                                           data-track-target-type="internal_tool">${countyAccessProfile.secondaryLabel()}</a>
                                    @endif
                                @endif
                            </div>
                        </div>

                        <aside class="county-access-workflow__evidence">
                            <span class="county-access-workflow__step">03 · Know what counts</span>
                            <h3>Expected property evidence</h3>
                            <ul>
                                @for (var artifact : countyAccessProfile.expectedArtifacts())
                                    <li>${artifact}</li>
                                @endfor
                            </ul>
                            <p><strong>Completion:</strong> ${countyAccessProfile.completionLabel()}</p>
                            <p class="county-access-workflow__limit">${countyAccessProfile.limitation()}</p>
                        </aside>
                    </div>
                    @endif

                    @if (countyAcquisitionProfile != null)
                        <section class="county-acquisition-workspace"
                                 id="county-acquisition-workspace"
                                 data-county-acquisition-workspace>
                            @if ("TN::hamilton-county".equals(countyAccessProfile.countyKey()))
                                <section class="hamilton-quick-search" aria-labelledby="hamilton-quick-search-heading" data-hamilton-quick-search>
                                    <div>
                                        <span class="eyebrow">Start with the official search</span>
                                        <h4 id="hamilton-quick-search-heading">Enter the street name, then choose the exact address</h4>
                                        <p>Hamilton's search works best with the street name only. Your entry stays in this browser until you open the county site.</p>
                                    </div>
                                    <div class="hamilton-quick-search__action">
                                        <label for="hamilton-quick-street">
                                            <span>Street name</span>
                                            <input id="hamilton-quick-street"
                                                   type="text"
                                                   maxlength="120"
                                                   autocomplete="address-line1"
                                                   placeholder="For example: Oakwood"
                                                   data-hamilton-quick-street>
                                        </label>
                                        <a class="button button--primary"
                                           href="${countyAccessProfile.primaryUrl()}"
                                           target="_blank"
                                           rel="noreferrer"
                                           data-county-access-official
                                           data-county-route-position="hamilton_quick_search"
                                           data-hamilton-quick-open>Open Hamilton's official search</a>
                                        <p class="hamilton-quick-search__hint" data-hamilton-quick-status aria-live="polite">Don't enter the house number here. Select the full address in the county search.</p>
                                    </div>
                                </section>
                            @endif

                            @if ("NC::alamance-county".equals(countyAccessProfile.countyKey()))
                                <section class="alamance-request-start" aria-labelledby="alamance-request-start-heading" data-alamance-request-start>
                                    <div>
                                        <span class="eyebrow">Existing file request</span>
                                        <h4 id="alamance-request-start-heading">Start with an address or GPIN</h4>
                                        <p>Request an existing septic permit or soil evaluation — not a new permit or a paid inspection. The county says to allow three business days.</p>
                                    </div>
                                    <div class="alamance-request-start__fields">
                                        <label for="county-acquisition-address">
                                            <span>Property address <small>or use the GPIN below</small></span>
                                            <input id="county-acquisition-address"
                                                   type="text"
                                                   maxlength="180"
                                                   autocomplete="street-address"
                                                   placeholder="Street, city, state, ZIP"
                                                   data-county-access-address>
                                        </label>
                                        <label for="county-acquisition-parcel">
                                            <span>GPIN / parcel ID <small>or use the address above</small></span>
                                            <input id="county-acquisition-parcel"
                                                   type="text"
                                                   maxlength="100"
                                                   autocomplete="off"
                                                   placeholder="If known"
                                                   data-county-access-parcel>
                                        </label>
                                        <a class="button button--primary"
                                           href="${countyAccessProfile.primaryUrl()}"
                                           target="_blank"
                                           rel="noreferrer"
                                           data-county-access-official
                                           data-county-route-position="alamance_request_start"
                                           data-alamance-request-open>Open the official information-request form</a>
                                        <p class="alamance-request-start__hint" data-alamance-request-status aria-live="polite">Use either identifier. Add owner, old tax-map, and date details only if the county needs them.</p>
                                    </div>
                                </section>
                            @endif

                            <div class="county-acquisition-workspace__body">
                                @if (countyAcquisitionProfile.hasPreparedFieldPack())
                                <form class="county-acquisition-fields" data-county-acquisition-fields>
                                    <div class="county-acquisition-fields__heading">
                                        <span class="county-access-workflow__step">${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "County-authored preparation fields" : "Verified route inputs"}</span>
                                        <strong>${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "Fill the fields preserved from the county form" : "Enter the details the official route accepts"}</strong>
                                        <p data-county-acquisition-readiness aria-live="polite">Start with the property, then complete the required fields.</p>
                                    </div>
                                    @if (!"NC::alamance-county".equals(countyAccessProfile.countyKey()) && (countyAcquisitionProfile.officialUsesPropertyAddress() || countyAcquisitionProfile.officialUsesParcelIdentifier()))
                                        <fieldset class="county-acquisition-fieldset">
                                            <legend>Property to identify</legend>
                                            <p>Use the same property clues you will carry into the official route.</p>
                                            <div class="county-acquisition-fieldset__grid">
                                                @if (countyAcquisitionProfile.officialUsesPropertyAddress())
                                                <div class="county-acquisition-field">
                                                    <label for="county-acquisition-address">
                                                        <span>Property address@if (!countyAcquisitionProfile.officialPropertyAddressRequired()) <small>${countyAcquisitionProfile.officialUsesParcelIdentifier() ? "optional if using the parcel ID" : "optional on the official form"}</small>@endif</span>
                                                        <input id="county-acquisition-address"
                                                               type="text"
                                                               maxlength="180"
                                                               autocomplete="street-address"
                                                               placeholder="Street, city, state, ZIP"
                                                               data-county-access-address
                                                               required="${countyAcquisitionProfile.officialPropertyAddressRequired()}">
                                                    </label>
                                                    <button class="county-acquisition-field__copy"
                                                            type="button"
                                                            data-county-acquisition-field-copy
                                                            aria-label="Copy property address">Copy</button>
                                                </div>
                                                @endif
                                                @if (countyAcquisitionProfile.officialUsesParcelIdentifier())
                                                <div class="county-acquisition-field">
                                                    <label for="county-acquisition-parcel">
                                                        <span>Parcel, GPIN, PIN, or Tax ID@if (!countyAcquisitionProfile.officialParcelIdentifierRequired()) <small>optional unless used instead of address</small>@endif</span>
                                                        <input id="county-acquisition-parcel"
                                                               type="text"
                                                               maxlength="100"
                                                               autocomplete="off"
                                                               placeholder="Use the local property identifier"
                                                               data-county-access-parcel
                                                               required="${countyAcquisitionProfile.officialParcelIdentifierRequired()}">
                                                    </label>
                                                    <button class="county-acquisition-field__copy"
                                                            type="button"
                                                            data-county-acquisition-field-copy
                                                            aria-label="Copy parcel or local ID">Copy</button>
                                                </div>
                                                @endif
                                            </div>
                                        </fieldset>
                                    @endif

                                    @if (countyAcquisitionProfile.fallbackFieldPack())
                                        <details class="county-acquisition-optional county-acquisition-optional--fallback"
                                                 data-county-acquisition-fallback>
                                            <summary>
                                                <span>
                                                    <strong>${countyAcquisitionProfile.fallbackFieldPackHeading()}</strong>
                                                    <small>${countyAcquisitionProfile.fallbackFieldPackInstruction()}</small>
                                                </span>
                                                <span>${countyAcquisitionProfile.fields().size()} fields</span>
                                            </summary>
                                            @if (!countyAcquisitionProfile.requiredFields().isEmpty())
                                            <fieldset class="county-acquisition-fieldset county-acquisition-fieldset--required">
                                                <legend>Required by the fallback form</legend>
                                                <p>These do not block the free search. They become required only while this fallback is open.</p>
                                                <div class="county-acquisition-fieldset__grid">
                                                    @for (var field : countyAcquisitionProfile.requiredFields())
                                                        @template.tags.countyAcquisitionField(field = field)
                                                    @endfor
                                                </div>
                                            </fieldset>
                                            @endif
                                            @if (!countyAcquisitionProfile.optionalFields().isEmpty())
                                            <fieldset class="county-acquisition-fieldset">
                                                <legend>Optional fallback details</legend>
                                                <div class="county-acquisition-fieldset__grid">
                                                    @for (var field : countyAcquisitionProfile.optionalFields())
                                                        @template.tags.countyAcquisitionField(field = field)
                                                    @endfor
                                                </div>
                                            </fieldset>
                                            @endif
                                        </details>
                                    @else
                                    @if (!countyAcquisitionProfile.requiredFields().isEmpty())
                                        <fieldset class="county-acquisition-fieldset county-acquisition-fieldset--required">
                                            <legend>${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "Preparation essentials" : "Required by the county"}</legend>
                                            <p>${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "The county-authored form asked for these details. Completing these essentials makes the handoff actionable; it does not claim the old PDF is still accepted." : "Complete these before opening the official form."}</p>
                                            <div class="county-acquisition-fieldset__grid">
                                                @for (var field : countyAcquisitionProfile.requiredFields())
                                                    @template.tags.countyAcquisitionField(field = field)
                                                @endfor
                                            </div>
                                        </fieldset>
                                    @endif

                                    @if (!countyAcquisitionProfile.optionalFields().isEmpty())
                                        <details class="county-acquisition-optional">
                                            <summary>
                                                <span>
                                                    <strong>${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "All other county-authored fields" : "Optional details"}</strong>
                                                    <small>${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "Add every detail you know so the office does not have to call back for basic property history." : "Add only if they help identify the record."}</small>
                                                </span>
                                                <span>${countyAcquisitionProfile.optionalFields().size()} fields</span>
                                            </summary>
                                            <div class="county-acquisition-fieldset__grid">
                                                @for (var field : countyAcquisitionProfile.optionalFields())
                                                    @template.tags.countyAcquisitionField(field = field)
                                                @endfor
                                            </div>
                                        </details>
                                    @endif
                                    @endif
                                </form>
                                @else
                                    <form class="county-acquisition-fields county-acquisition-fields--unverified"
                                          data-county-acquisition-fields>
                                        <div class="county-acquisition-fields__heading">
                                            <span class="county-access-workflow__step">Property facts to carry</span>
                                            <strong>Keep the address and parcel clue ready without pretending these are county form fields</strong>
                                        </div>
                                        <p>${countyAcquisitionProfile.methodInstruction()} These are routing facts for your own handoff, not claimed county submission fields.</p>
                                        <label>
                                            <span>Property address <small>your reference</small></span>
                                            <input type="text"
                                                   maxlength="180"
                                                   autocomplete="street-address"
                                                   placeholder="Street, city, state, ZIP"
                                                   data-county-access-address>
                                        </label>
                                        <label>
                                            <span>Parcel, GPIN, PIN, or Tax ID <small>if known</small></span>
                                            <input type="text"
                                                   maxlength="100"
                                                   autocomplete="off"
                                                   placeholder="Keep the local property identifier with the task"
                                                   data-county-access-parcel>
                                        </label>
                                        @if (!countyAcquisitionProfile.fields().isEmpty())
                                        <fieldset class="county-acquisition-fieldset">
                                            <legend>Routing facts to confirm</legend>
                                            <p>Use these to identify the responsible office before asking for the file.</p>
                                            <div class="county-acquisition-fieldset__grid">
                                                @for (var field : countyAcquisitionProfile.fields())
                                                    @template.tags.countyAcquisitionField(field = field)
                                                @endfor
                                            </div>
                                        </fieldset>
                                        @endif
                                    </form>
                                @endif

                                <div class="county-acquisition-request">
                                    @if ("TN::knox-county".equals(countyAccessProfile.countyKey()))
                                        <section class="knox-form-handoff" aria-labelledby="knox-form-handoff-heading" data-knox-form-handoff>
                                            <div>
                                                <span class="county-access-workflow__step">Live county form</span>
                                                <strong id="knox-form-handoff-heading">Check the field pack, then open the Knox SSDS search</strong>
                                                <p data-knox-form-status>Complete the verified fields on the left first. They stay on this device; the county form opens separately.</p>
                                            </div>
                                            <div class="knox-form-handoff__actions">
                                                <button class="button button--secondary" type="button" data-knox-form-copy>Copy all prepared values</button>
                                                <a class="button button--primary"
                                                   href="${countyAccessProfile.primaryUrl()}"
                                                   target="_blank"
                                                   rel="noreferrer"
                                                   data-county-access-official
                                                   data-county-route-position="knox_form_handoff"
                                                   data-knox-form-open>Open the live Knox SSDS form</a>
                                            </div>
                                        </section>
                                    @endif
                                    @if (countyAcquisitionProfile.generatedRequestEnabled())
                                    <div class="county-acquisition-request__heading">
                                        <span class="county-access-workflow__step">Prepared output</span>
                                        <strong>Ready to paste, email, or carry into the official form</strong>
                                    </div>
                                    <template data-county-acquisition-template>${countyAcquisitionProfile.requestTemplate()}</template>
                                    <textarea readonly
                                              rows="18"
                                              aria-label="Prepared county request"
                                              data-county-acquisition-preview></textarea>
                                    <div class="county-acquisition-request__actions">
                                        <button class="button button--primary"
                                                type="button"
                                                data-county-acquisition-copy>Copy prepared request</button>
                                        <a class="button button--secondary"
                                           href="${countyAccessProfile.primaryUrl()}"
                                           target="_blank"
                                           rel="noreferrer"
                                           data-county-access-official
                                           data-track-click="nav"
                                           data-track-source-context="county_acquisition_official"
                                           data-track-target-type="official_source">${countyAccessProfile.primaryLabel()}</a>
                                        @if (countyAcquisitionProfile.hasEmail())
                                            <button class="button button--secondary"
                                                    type="button"
                                                    data-county-acquisition-email>Open email draft</button>
                                        @endif
                                        <button class="button button--secondary"
                                                type="button"
                                                data-county-acquisition-download>Download request text</button>
                                        <button class="button button--secondary"
                                                type="button"
                                                data-county-acquisition-print>Print or save PDF</button>
                                        @if (countyAcquisitionProfile.hasPhone())
                                            <a class="button button--secondary"
                                               href="tel:${countyAcquisitionProfile.phone()}">Call ${countyAcquisitionProfile.phone()}</a>
                                        @endif
                                    </div>
                                    <p class="county-acquisition-request__status"
                                       data-county-acquisition-status
                                       aria-live="polite"></p>
                                    @else
                                        <div class="county-acquisition-request__heading">
                                            <span class="county-access-workflow__step">Next official action</span>
                                            <strong>Finish on the official route</strong>
                                        </div>
                                        <p class="county-acquisition-request__guardrail">${countyAcquisitionProfile.methodInstruction()}</p>
                                        <div class="county-acquisition-manual-boundary">
                                            <span>Your final manual step</span>
                                            <strong>${countyAcquisitionProfile.manualCompletionBoundary()}</strong>
                                            <small>SepticPath does not sign in, accept charges, sign, or press the county's final submit button for you.</small>
                                        </div>
                                        @if (countyAcquisitionProfile.hasPreparedHandoffScript())
                                        <section class="county-handoff-script">
                                            <div class="county-acquisition-request__heading">
                                                <span class="county-access-workflow__step">What to say when they answer</span>
                                                <strong>Ask only what the broken website cannot tell you</strong>
                                            </div>
                                            <p class="county-acquisition-request__guardrail">This call script is written by SepticPath from the county-authored field list. It is not county submission wording.</p>
                                            <template data-county-handoff-template>${countyAcquisitionProfile.requestTemplate()}</template>
                                            <textarea readonly
                                                      rows="18"
                                                      aria-label="Prepared county handoff script"
                                                      data-county-handoff-preview></textarea>
                                            <div class="county-acquisition-request__actions">
                                                <button class="button button--primary"
                                                        type="button"
                                                        data-county-handoff-copy>Copy prepared call script</button>
                                                <a class="button button--secondary"
                                                   href="tel:${countyAcquisitionProfile.phone()}">Call ${countyAcquisitionProfile.phone()}</a>
                                            </div>
                                            <div class="county-handoff-script__channels">
                                                <strong>Contacts printed on the county-authored form</strong>
                                                <span>Email: ${countyAcquisitionProfile.recipientEmail()}</span>
                                                <span>Fax: ${countyAcquisitionProfile.publishedFaxPendingIntakeConfirmation()}</span>
                                                <small>Confirm that either channel still accepts file-search requests before sending personal or property information.</small>
                                            </div>
                                        </section>
                                        @endif
                                        <section class="county-preparation-sheet" data-county-preparation-sheet>
                                            <div class="county-preparation-sheet__heading">
                                                <span class="county-access-workflow__step">Preparation aid — not an official county form</span>
                                                <strong>${countyAcquisitionProfile.preparationSheetLabel()}</strong>
                                                <p>Download or print the values above. The government page remains the official route.</p>
                                            </div>
                                            <div class="county-preparation-sheet__actions">
                                                @if (countyAcquisitionProfile.supportsPreparedOfficialPdf())
                                                <button class="button button--primary"
                                                        type="button"
                                                        data-county-official-pdf-prepare>Fill the county's original PDF</button>
                                                @if (!countyAcquisitionProfile.preparedPdfRemainder().isBlank())
                                                    <p class="county-preparation-sheet__remainder">${countyAcquisitionProfile.preparedPdfRemainder()}</p>
                                                @endif
                                                @endif
                                                @if (countyAcquisitionProfile.hasPreparedFieldPack())
                                                <button class="button button--secondary"
                                                        type="button"
                                                        data-county-acquisition-next-copy>Copy next prepared field</button>
                                                @endif
                                                <button class="button button--quiet"
                                                        type="button"
                                                        data-county-preparation-download>Download preparation sheet</button>
                                                <button class="button button--quiet"
                                                        type="button"
                                                        data-county-preparation-print>Print or save preparation sheet</button>
                                            </div>
                                        </section>
                                        <div class="county-acquisition-request__actions">
                                            <a class="button button--primary"
                                               href="${countyAccessProfile.primaryUrl()}"
                                               target="${countyAccessProfile.primaryOpensNewWindow() ? "_blank" : null}"
                                               rel="${countyAccessProfile.primaryOpensNewWindow() ? "noreferrer" : null}"
                                               data-county-access-official
                                               data-track-click="nav"
                                               data-track-source-context="county_acquisition_official_only"
                                               data-track-target-type="official_source">${countyAccessProfile.primaryLabel()}</a>
                                            @if (!countyAccessProfile.primaryAccessNote().isBlank())
                                                <p class="county-route-access-note">${countyAccessProfile.primaryAccessNote()}</p>
                                            @endif
                                            @if (countyAccessProfile.hasSecondaryAction() && (countyAccessProfile.secondaryUrl().startsWith("http") || countyAccessProfile.secondaryUrl().startsWith("mailto:")))
                                                <a class="button button--quiet"
                                                   href="${countyAccessProfile.secondaryUrl()}"
                                                   target="${countyAccessProfile.secondaryUrl().startsWith("http") ? "_blank" : null}"
                                                   rel="${countyAccessProfile.secondaryUrl().startsWith("http") ? "noreferrer" : null}"
                                                   data-county-access-official>${countyAccessProfile.secondaryLabel()}</a>
                                                @if (!countyAccessProfile.secondaryAccessNote().isBlank())
                                                    <p class="county-route-access-note county-route-access-note--warning">${countyAccessProfile.secondaryAccessNote()}</p>
                                                @endif
                                            @endif
                                            @if (countyAcquisitionProfile.hasEmail()
                                                    && countyAcquisitionProfile.officialRecipientVerified()
                                                    && !countyAccessProfile.secondaryUrl().equals("mailto:" + countyAcquisitionProfile.recipientEmail()))
                                                <a class="button button--quiet"
                                                   href="mailto:${countyAcquisitionProfile.recipientEmail()}"
                                                   data-county-access-official>Open official email recipient</a>
                                            @endif
                                            @if (countyAcquisitionProfile.hasPublishedContactEmailPendingIntakeConfirmation())
                                                <a class="button button--quiet"
                                                   href="mailto:${countyAcquisitionProfile.recipientEmail()}">Open the listed email after the office confirms intake</a>
                                            @endif
                                            @if (countyAcquisitionProfile.hasPhone() && (countyAcquisitionProfile.hasPreparedFieldPack() || countyAcquisitionProfile.officialRecipientVerified()))
                                                <a class="button button--quiet"
                                                   href="tel:${countyAcquisitionProfile.phone()}">Call ${countyAcquisitionProfile.phone()}</a>
                                            @endif
                                            <button class="button button--quiet"
                                                    type="button"
                                                    data-county-acquisition-input-copy>${countyAcquisitionProfile.hasPreparedFieldPack() ? "Copy all filled inputs" : "Copy property facts"}</button>
                                        </div>
                                        <details class="county-acquisition-route-steps">
                                            <summary>Show the county-specific steps</summary>
                                            <ol>
                                                @for (var step : countyAccessProfile.steps())
                                                    <li>${step}</li>
                                                @endfor
                                            </ol>
                                        </details>
                                        <p class="county-acquisition-request__status"
                                           data-county-acquisition-status
                                           aria-live="polite"></p>
                                    @endif
                                </div>
                            </div>

                            <details class="county-acquisition-context">
                                <summary>
                                    <span>Route details</span>
                                    <strong>Fees, timing, and responsibility</strong>
                                </summary>
                                <div class="county-acquisition-context__body">
                                <dl class="county-acquisition-facts" aria-label="Request facts">
                                    <div>
                                        <dt>File owner</dt>
                                        <dd>${countyAcquisitionProfile.agency()}</dd>
                                    </div>
                                    <div>
                                        <dt>Fee</dt>
                                        <dd>${countyAcquisitionProfile.feeLabel()}</dd>
                                    </div>
                                    <div>
                                        <dt>Timing</dt>
                                        <dd>${countyAcquisitionProfile.timingLabel()}</dd>
                                    </div>
                                    <div>
                                        <dt>You still do</dt>
                                        <dd>${countyAcquisitionProfile.userCheckpoint()}</dd>
                                    </div>
                                    @if (countyAcquisitionProfile.archivedOfficialFieldPackVerified())
                                    <div>
                                        <dt>Field verification</dt>
                                        <dd>${countyAcquisitionProfile.archivedFieldVerificationLabel()}</dd>
                                    </div>
                                    @else
                                    @if (!countyAcquisitionProfile.officialFieldPackVerified())
                                    <div>
                                        <dt>Field verification</dt>
                                        <dd>Official route confirmed; exact submission fields are not published or independently verified</dd>
                                    </div>
                                    @endif
                                    @endif
                                </dl>
                                <div class="county-acquisition-handoff">
                                    <div>
                                        <span>SepticPath prepares</span>
                                        <strong>${countyAcquisitionProfile.preparationSummary()}</strong>
                                    </div>
                                    <div>
                                        <span>You finish at the county</span>
                                        <strong>${countyAcquisitionProfile.userOnlyAction()}</strong>
                                    </div>
                                </div>
                                </div>
                            </details>

                            <footer class="county-acquisition-documents">
                                <div>
                                    <strong>Task scope to review</strong>
                                    <small>This is your saved job scope, not county-authored request wording.</small>
                                </div>
                                @if (!countyAcquisitionProfile.requestedDocuments().isEmpty())
                                <ul>
                                    @for (var document : countyAcquisitionProfile.requestedDocuments())
                                        <li>${document}</li>
                                    @endfor
                                </ul>
                                @else
                                <p>No detailed document checklist is published for this route. SepticPath does not invent one.</p>
                                @endif
                            </footer>
                        </section>
                    @endif

                    @if ("NC::brunswick-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup" id="brunswick-permit-search" data-brunswick-permit-lookup>
                            <div>
                                <span class="eyebrow">Official public query</span>
                                <h3>Search Brunswick permit metadata here</h3>
                                <p>Uses the address or parcel ID above to query Brunswick County's public ArcGIS permit index. A matching row is a lead to the source file, not the septic document itself.</p>
                            </div>
                            <button class="button button--primary" type="button" data-brunswick-permit-search>
                                Search official permit metadata
                            </button>
                            <div class="brunswick-permit-lookup__results" data-brunswick-permit-results aria-live="polite"></div>
                        </section>
                    @endif

                    @if ("CO::adams-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup adams-septic-lookup" id="adams-septic-search" data-adams-septic-lookup>
                            <div>
                                <span class="eyebrow">Official public query</span>
                                <h3>Search Adams County septic records here</h3>
                                <p>Enter one address, APN, or county record number. Results come from the county's public septic index and remain candidates until you match the property.</p>
                            </div>
                            <label>
                                <span>Address, APN, or record number</span>
                                <input type="text" maxlength="100" autocomplete="off" placeholder="Enter one search clue" data-adams-septic-clue>
                            </label>
                            <button class="button button--primary" type="button" data-adams-septic-search>Search official Adams records</button>
                            <div class="brunswick-permit-lookup__results" data-adams-septic-results aria-live="polite"></div>
                        </section>
                    @endif

                    @if ("CA::san-diego-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup san-diego-document-lookup" id="san-diego-document-search" data-san-diego-document-lookup>
                            <div>
                                <span class="eyebrow">Official public query</span>
                                <h3>Search San Diego County documents here</h3>
                                <p>Choose one search method. The query goes directly from your browser to the county's public Environmental Health document library.</p>
                            </div>
                            <div class="san-diego-document-lookup__form">
                                <label>
                                    <span>Search by</span>
                                    <select data-san-diego-search-method>
                                        <option value="parcel_number">Assessor parcel number (APN)</option>
                                        <option value="record_id">County record ID</option>
                                        <option value="street">Street</option>
                                    </select>
                                </label>
                                <label data-san-diego-single-field>
                                    <span data-san-diego-clue-label>Assessor parcel number (APN)</span>
                                    <input type="text" maxlength="100" autocomplete="off" placeholder="xxx-xxx-xx-xx" data-san-diego-clue>
                                </label>
                                <div class="san-diego-document-lookup__street" data-san-diego-street-fields hidden>
                                    <label>
                                        <span>Street number</span>
                                        <input type="text" inputmode="numeric" maxlength="12" autocomplete="off" placeholder="1234" data-san-diego-street-number>
                                    </label>
                                    <label>
                                        <span>Street name</span>
                                        <input type="text" maxlength="80" autocomplete="off" placeholder="Main (leave out Street, Road, Dr, etc.)" data-san-diego-street-name>
                                    </label>
                                </div>
                                <button class="button button--primary" type="button" data-san-diego-document-search>Search official county documents</button>
                            </div>
                            <p class="san-diego-document-lookup__privacy">Your search terms are sent only to San Diego County's official public document service.</p>
                            <div class="brunswick-permit-lookup__results" data-san-diego-document-results aria-live="polite"></div>
                        </section>
                    @endif

                    @if ("MI::washtenaw-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup washtenaw-permit-lookup" id="washtenaw-permit-search" data-washtenaw-permit-lookup>
                            <div>
                                <span class="eyebrow">Official embedded search</span>
                                <h3>Search Washtenaw permit records without leaving this page</h3>
                                <p>The county recommends starting with only the street number. SepticPath prepares that clue, then loads the county's own public search below.</p>
                            </div>
                            <div class="washtenaw-permit-lookup__start">
                                <label>
                                    <span>Street number</span>
                                    <input type="text" inputmode="numeric" maxlength="8" autocomplete="off" placeholder="Example: 1234" data-washtenaw-street-number>
                                </label>
                                <button class="button button--primary" type="button" data-washtenaw-permit-load>Copy number and load official search</button>
                            </div>
                            <p class="washtenaw-permit-lookup__status" data-washtenaw-permit-status aria-live="polite">The official search stays unloaded until you are ready.</p>
                            <div class="washtenaw-permit-lookup__frame" data-washtenaw-permit-frame-wrap hidden>
                                <div class="washtenaw-permit-lookup__frame-heading">
                                    <div>
                                        <strong>Washtenaw County Public Access</strong>
                                        <small>Paste the copied number into Search Value, then confirm the full property address in the results.</small>
                                    </div>
                                    <a class="button button--quiet" href="${countyAccessProfile.primaryUrl()}" target="_blank" rel="noreferrer" data-county-access-official>Open the county page instead</a>
                                </div>
                                <iframe title="Washtenaw County permit records search"
                                        data-washtenaw-permit-frame
                                        data-src="https://publicaccess24.ewashtenaw.org/PublicAccessServer/city-cq.html?CQID=113"
                                        loading="lazy"
                                        referrerpolicy="strict-origin-when-cross-origin"></iframe>
                            </div>
                        </section>
                    @endif

                    @if ("MT::gallatin-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup washtenaw-permit-lookup" id="gallatin-permit-search" data-gallatin-permit-lookup>
                            <div>
                                <span class="eyebrow">Official embedded archive</span>
                                <h3>Search Gallatin wastewater permits without leaving this page</h3>
                                <p>Choose the strongest clue you have. SepticPath copies it, then loads Gallatin County's own guest archive below.</p>
                            </div>
                            <div class="county-guided-lookup__start">
                                <label>
                                    <span>Search field</span>
                                    <select data-gallatin-permit-method>
                                        <option value="RoadAddress">Road address</option>
                                        <option value="PropertyOwnerID">Property owner</option>
                                        <option value="Subdivision">Subdivision</option>
                                        <option value="COSNumber">Certificate of survey (COS)</option>
                                        <option value="TractLotID">Tract or lot</option>
                                        <option value="PermitID">Permit number</option>
                                    </select>
                                </label>
                                <label>
                                    <span data-gallatin-permit-clue-label>Road address</span>
                                    <input type="text" maxlength="120" autocomplete="off" placeholder="Enter the property road address" data-gallatin-permit-clue>
                                </label>
                                <button class="button button--primary" type="button" data-gallatin-permit-load>Copy clue and load official archive</button>
                            </div>
                            <p class="washtenaw-permit-lookup__status" data-gallatin-permit-status aria-live="polite">The official archive stays unloaded until you are ready.</p>
                            <div class="washtenaw-permit-lookup__frame" data-gallatin-permit-frame-wrap hidden>
                                <div class="washtenaw-permit-lookup__frame-heading">
                                    <div>
                                        <strong>Gallatin County Document Search</strong>
                                        <small>Choose Enter in the official panel, then paste the copied clue into the matching field. Start with the least information.</small>
                                    </div>
                                    <a class="button button--quiet" href="${countyAccessProfile.primaryUrl()}" target="_blank" rel="noreferrer" data-county-access-official>Open the archive separately</a>
                                </div>
                                <iframe title="Gallatin County wastewater permit archive"
                                        data-gallatin-permit-frame
                                        data-src="https://gallatincountymt-tcmweb.tylerhost.net/eaglecm/web/"
                                        loading="lazy"
                                        referrerpolicy="strict-origin-when-cross-origin"></iframe>
                            </div>
                            <p class="county-guided-lookup__note"><strong>If a match says No Images:</strong> it identifies an unscanned permit, not an empty search. Save the permit reference and use <a href="${countyAccessProfile.secondaryUrl()}" target="_blank" rel="noreferrer">Gallatin's official copy instructions</a>.</p>
                        </section>
                    @endif

                    @if ("MN::st-louis-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup washtenaw-permit-lookup" id="st-louis-septic-search" data-st-louis-septic-lookup>
                            <div>
                                <span class="eyebrow">Guided official search</span>
                                <h3>Carry one property clue into Land Explorer</h3>
                                <p>Prepare the parcel PIN or location here, then follow the exact county path to the scanned sanitary permit.</p>
                            </div>
                            <div class="county-guided-lookup__start county-guided-lookup__start--handoff">
                                <label>
                                    <span>Search field</span>
                                    <select data-st-louis-septic-method>
                                        <option value="parcel">Parcel PIN</option>
                                        <option value="address">Property location</option>
                                    </select>
                                </label>
                                <label>
                                    <span data-st-louis-septic-clue-label>Parcel PIN</span>
                                    <input type="text" maxlength="120" autocomplete="off" placeholder="Enter the parcel PIN" data-st-louis-septic-clue>
                                </label>
                                <button class="button button--primary" type="button" data-st-louis-septic-copy>Copy property clue</button>
                                <a class="button button--quiet" href="${countyAccessProfile.primaryUrl()}" target="_blank" rel="noreferrer" data-st-louis-land-explorer>Open official Land Explorer</a>
                            </div>
                            <p class="washtenaw-permit-lookup__status" data-st-louis-septic-status aria-live="polite">Then choose On-Site Wastewater → select the parcel → Septic Records → accept the disclaimer → View Doc.</p>
                            <p class="county-guided-lookup__note"><strong>No scanned document is not an official no-record result.</strong> Confirm the parcel and popup records, then use the <a href="${countyAccessProfile.secondaryUrl()}" target="_blank" rel="noreferrer">county's septic-record instructions</a> if the scan is missing.</p>
                        </section>
                    @endif

                    @if ("TN::sumner-county".equals(countyAccessProfile.countyKey())
                            || "TN::rutherford-county".equals(countyAccessProfile.countyKey())
                            || "TN::bradley-county".equals(countyAccessProfile.countyKey())
                            || "TN::cumberland-county".equals(countyAccessProfile.countyKey())
                            || "TN::williamson-county".equals(countyAccessProfile.countyKey()))
                        <section class="brunswick-permit-lookup washtenaw-permit-lookup" id="tennessee-record-handoff" data-tennessee-record-handoff>
                            <div>
                                <span class="eyebrow">Guided official handoff</span>
                                @if ("TN::williamson-county".equals(countyAccessProfile.countyKey()))
                                    <h3>Carry one property clue into Williamson's record-copy request</h3>
                                    <p>Prepare the address or parcel clue here, then open the county's dedicated Inspection Duplication of Records Request—not the new-work plan-review portal.</p>
                                @else
                                    <h3>Carry one property clue into the TDEC septic search</h3>
                                    <p>Prepare the address or parcel clue here before opening Tennessee's official file search. The search currently may return 403, so the county fallback remains visible.</p>
                                @endif
                            </div>
                            <div class="county-guided-lookup__start county-guided-lookup__start--handoff">
                                <label>
                                    <span>Property clue</span>
                                    <select data-tennessee-record-method>
                                        <option value="address">Property address</option>
                                        <option value="parcel">Parcel or tax-map ID</option>
                                    </select>
                                </label>
                                <label>
                                    <span data-tennessee-record-clue-label>Property address</span>
                                    <input type="text" maxlength="120" autocomplete="off" placeholder="Enter the property address" data-tennessee-record-clue>
                                </label>
                                <button class="button button--primary" type="button" data-tennessee-record-copy>Copy property clue</button>
                                <a class="button button--quiet" href="${countyAccessProfile.primaryUrl()}" target="_blank" rel="noreferrer" data-tennessee-record-open data-county-access-official>
                                    @if ("TN::williamson-county".equals(countyAccessProfile.countyKey()))
                                        Open official records form
                                    @else
                                        Open official TDEC search
                                    @endif
                                </a>
                            </div>
                            @if ("TN::williamson-county".equals(countyAccessProfile.countyKey()))
                                <p class="washtenaw-permit-lookup__status" data-tennessee-record-status aria-live="polite">On the county form, identify the property and request the existing inspection or sewage-disposal records you need.</p>
                                <p class="county-guided-lookup__note"><strong>Existing records and new plan review are different lanes.</strong> Call Sewage Disposal at 615-790-5751 if the form does not resolve the file; use electronic plan review only for an actual new-work submittal.</p>
                            @elseif ("TN::sumner-county".equals(countyAccessProfile.countyKey()))
                                <p class="washtenaw-permit-lookup__status" data-tennessee-record-status aria-live="polite">Search with the copied clue. If TDEC is blocked or incomplete, email septicsystem.files@tn.gov or call 615-687-7000.</p>
                                <p class="county-guided-lookup__note"><strong>A 403 or empty search is not an official no-record result.</strong> For building work, confirm the septic approval and certificate of completion through <a href="${countyAccessProfile.secondaryUrl()}" target="_blank" rel="noreferrer">Sumner's published instructions</a>.</p>
                            @elseif ("TN::rutherford-county".equals(countyAccessProfile.countyKey()))
                                <p class="washtenaw-permit-lookup__status" data-tennessee-record-status aria-live="polite">Search with the copied clue. If TDEC is blocked or incomplete, follow Rutherford's Tennessee Environmental records guidance.</p>
                                <p class="county-guided-lookup__note"><strong>A 403 or empty search is not an official no-record result.</strong> Before an addition or remodel, confirm the <a href="${countyAccessProfile.secondaryUrl()}" target="_blank" rel="noreferrer">Rutherford septic record</a> supports the proposed bedroom count.</p>
                            @else
                                <p class="washtenaw-permit-lookup__status" data-tennessee-record-status aria-live="polite">Search with the copied clue. If TDEC is blocked, incomplete, or does not match the parcel, continue through the verified regional field office.</p>
                                <p class="county-guided-lookup__note"><strong>A 403 or empty search is not an official no-record result.</strong> Use <a href="${countyAccessProfile.secondaryUrl()}" target="_blank" rel="noreferrer">${countyAccessProfile.secondaryLabel()}</a> for the permit, layout, closeout, repair file, or written response.</p>
                            @endif
                        </section>
                    @endif

                    @if ("WA::thurston-county".equals(countyAccessProfile.countyKey()))
                        <section class="thurston-record-lookup" id="thurston-record-search" data-thurston-record-lookup>
                            <div>
                                <span class="eyebrow">Official public query</span>
                                <h3>Search Thurston County records by parcel</h3>
                                <p>Uses the parcel number above to query the county's public Laserfiche archive. A result is an official document candidate, not proof that the file is a septic record for the property.</p>
                            </div>
                            <button class="button button--primary" type="button" data-thurston-record-search>
                                Search official county records
                            </button>
                            <div class="thurston-record-lookup__results" data-thurston-record-results aria-live="polite"></div>
                        </section>
                    @endif

                    <section class="county-access-return" id="county-access-return" data-county-access-return hidden>
                        <div>
                            <span class="eyebrow">Back from the official route?</span>
                            <h3>Record the real outcome</h3>
                            <p>An empty online search is not an official no-record response. If you share what happened, it helps us keep this county guide accurate. Please do not enter an address, parcel number, or personal details here.</p>
                            @if ("NC::alamance-county".equals(countyAccessProfile.countyKey()))
                                <button class="county-access-return__sent" type="button" data-alamance-request-sent>I sent the request — add a 3-business-day reminder</button>
                            @endif
                        </div>
                        <div class="county-access-return__outcomes" aria-label="Official route outcome">
                            @if ("TN::hamilton-county".equals(countyAccessProfile.countyKey()))
                                <button type="button" data-county-access-outcome="artifact">I found the permit or certificate</button>
                                <button type="button" data-county-access-outcome="not_found_online">The address was not listed</button>
                                <button type="button" data-county-access-outcome="blocked">The official search was blocked</button>
                            @else
                            @if ("NC::alamance-county".equals(countyAccessProfile.countyKey()))
                                <button type="button" data-county-access-outcome="artifact">I received a file</button>
                                <button type="button" data-county-access-outcome="partial">The county needs another property clue</button>
                                <button type="button" data-county-access-outcome="followup_due">Three business days passed with no response</button>
                            @else
                                <button type="button" data-county-access-outcome="artifact">I downloaded a document</button>
                                <button type="button" data-county-access-outcome="partial">I found only part of the file</button>
                                <button type="button" data-county-access-outcome="not_found_online">Nothing appeared online</button>
                                <button type="button" data-county-access-outcome="blocked">The route was blocked</button>
                                <button type="button" data-county-access-outcome="request_submitted">I submitted a request</button>
                            @endif
                            @endif
                            <button type="button" data-county-access-outcome="no_record_response">The office sent a written no-record response</button>
                            <button type="button" data-county-access-outcome="wrong_agency">This office does not own the file</button>
                            <button type="button" data-county-access-outcome="repair_issue">The file shows a repair or failure issue</button>
                            <button type="button" data-county-access-outcome="professional_help">I need help with the next decision</button>
                        </div>
                        <label class="county-access-return__reference">
                            <span>Confirmation, case, or request number <small>if the county issued one</small></span>
                            <input type="text"
                                   maxlength="120"
                                   autocomplete="off"
                                   placeholder="Save it here on this device"
                                   data-county-access-reference>
                        </label>
                        <div class="county-access-return__next" data-county-access-next></div>
                        <button class="county-access-return__clear" type="button" data-county-access-clear>Clear this task</button>
                    </section>
                </div>
            </div>
        </section>
    @endif

    @if ("NC".equals(state.stateCode()) || "TN".equals(state.stateCode()))
        @template.tags.regionalRecordGoals(sourcePath = countyPage.path(state.slug()), stateCode = state.stateCode(), regionName = countyPage.countyName(), countyName = countyPage.countyName())
    @endif

    <div data-sticky-trigger="county-records-after-hero" aria-hidden="true"></div>

    <details class="county-reference-library">
        <summary>
            <strong>Sources, examples and related records</strong>
        </summary>
        <div class="county-reference-library__body">
        <div class="container">@template.tags.localArchiveSteps(stateCode = countyPage.stateCode(), countySlug = countyPage.countySlug())</div>
    <section class="section section--heroish county-route-console-section">
        <div class="container state-hero">
            <div>
                <h2>Records, sources and local guidance</h2>
                <details class="county-route-brief">
                    <summary>
                        <span>Route details</span>
                        <small>Responsibility, limits, and completion</small>
                    </summary>
                    <div class="county-route-brief__body">
                @if (countyQuickAnswer != null && !countyQuickAnswer.isBlank())
                    <div class="content-quick-answer" aria-label="Quick answer">
                        <span class="content-quick-answer__label">Start here</span>
                        @if (countyAccessProfile != null)
                            <p>${countyAccessProfile.summary()}</p>
                        @else
                            <p>Start with the official county record path. Search with the property address${countyPage.hasParcelAnchor() ? " and parcel ID" : ""}, then contact ${countyPage.officeLabel()} before treating an empty result as proof that no file exists.</p>
                        @endif
                        <p class="content-quick-answer__source">
                            @if (countyAccessProfile != null)
                                Current route: <a href="${countyAccessProfile.primaryUrl()}" target="_blank" rel="noreferrer">${countyAccessProfile.primaryLabel()}</a>
                            @else
                                Official route: <a href="${countyPage.recordsUrl()}" target="_blank" rel="noreferrer">${countyPage.recordsLabel()}</a>
                            @endif
                            @if (editorialLastReviewedAt != null && !editorialLastReviewedAt.isBlank())
                                · reviewed ${editorialLastReviewedAt}
                            @endif
                        </p>
                        <details class="content-quick-answer__detail">
                            <summary>Local route note</summary>
                            <p>${countyQuickAnswer}</p>
                        </details>
                    </div>
                @endif
                @if (countyAccessProfile != null)
                    <details class="county-service-scope county-service-scope--${countyAccessProfile.countySpecific() ? "verified" : "baseline"}">
                        <summary>
                            <span>What this route can do</span>
                            <strong>${countyAccessProfile.officialAccessLabel()}</strong>
                        </summary>
                        <div class="county-service-scope__details" aria-label="What SepticPath can do on this route">
                            <div>
                                <span>Official access</span>
                                <strong>${countyAccessProfile.officialAccessLabel()}</strong>
                            </div>
                            <div>
                                <span>SepticPath can</span>
                                <strong>${countyAccessProfile.capabilityLabel()}: ${countyAcquisitionProfile != null && countyAcquisitionProfile.hasPreparedFieldPack() ? "published fields and handoff" : "property clues and route"}</strong>
                            </div>
                            <div>
                                <span>You complete</span>
                                <strong>${countyAcquisitionProfile != null ? countyAcquisitionProfile.userOnlyAction() : "The current government-site or office action"}</strong>
                            </div>
                            <div>
                                <span>Done means</span>
                                <strong>${countyAccessProfile.completionLabel()}</strong>
                            </div>
                            <p><strong>${countyAccessProfile.scopeLabel()}.</strong> ${countyAccessProfile.scopeSummary()}@if (editorialLastReviewedAt != null && !editorialLastReviewedAt.isBlank()) <span>Route reviewed ${editorialLastReviewedAt}.</span>@endif</p>
                        </div>
                    </details>
                @endif
                    </div>
                </details>
                @if (countyPage.operationalProof() == null)
                    @template.tags.recordEvidence(sourceContext = "county_records_" + state.stateCode().toLowerCase(), variant = "county", recordHelpUrl = RecordHelpEntry.of("missing").link(countyPage.path(state.slug()), state.stateCode(), countyPage.countyName()))
                @endif
                <p class="county-assisted-next"><a href="${RecordHelpEntry.of("missing").link("/septic-records-checklist/" + state.slug() + "/" + countyPage.countySlug() + "/", state.stateCode(), countyPage.countyName())}" data-record-help-cta data-track-click="nav" data-track-source-context="county_free_record_help" data-track-target-type="lead_form">Search stuck? Get free record help →</a> <span>Or, if the next step is on site,</span> <a href="/septic-system-cost-calculator/?quoteMode=true&amp;state=${state.stateCode()}#quote-request" rel="nofollow">request local service help</a>.</p>
                @if (countySearchResponse != null)
                    <p><a href="/septic-permit-search-by-address/" data-track-click="nav" data-track-source-context="county_records_address_entry" data-track-target-type="internal_page">Unsure of the county? Find the official permit route by address →</a></p>
                    @template.tags.searchIntentNextSteps(
                        officialPath = countyAccessProfile != null ? countyAccessProfile.primaryUrl() : countyPage.recordsUrl(),
                        officialLabel = countyAccessProfile != null ? countyAccessProfile.primaryLabel() : countyPage.recordsActionLabel(),
                        sourceContext = "county_search_intent_" + state.stateCode().toLowerCase(java.util.Locale.ROOT) + "_" + countyPage.countySlug(),
                        officialTargetType = "official_source",
                        openOfficialInNewTab = true,
                        recordHelpUrl = RecordHelpEntry.of("missing").link(countyPage.path(state.slug()), state.stateCode(), countyPage.countyName())
                    )
                @endif
                <div class="county-command-bar" aria-label="Immediate county records actions">
                    @if (countyAccessProfile != null)
                        @if (countyAcquisitionProfile != null && countyAcquisitionProfile.hasPreparedFieldPack())
                            <a class="button button--secondary"
                               href="#county-acquisition-workspace"
                               data-track-click="nav"
                               data-track-source-context="county_acquisition_prepare"
                               data-track-target-type="internal_tool">${countyAcquisitionProfile.archivedOfficialFieldPackVerified() ? "Prepare everything before the county handoff" : "Prepare for the official county route"}</a>
                            <a class="button button--secondary"
                               href="${countyAccessProfile.primaryUrl()}"
                               target="_blank"
                               rel="noreferrer"
                               data-county-access-official
                               data-track-click="nav"
                               data-track-source-context="county_access_primary"
                               data-track-target-type="official_source">${countyAccessProfile.primaryLabel()}</a>
                        @else
                            @if (!countyAccessProfile.countySpecific())
                                <a class="button button--secondary"
                                   href="#county-access-workflow"
                                   data-track-click="nav"
                                   data-track-source-context="county_baseline_prepare"
                                   data-track-target-type="internal_tool">Prepare property details</a>
                                <a class="button button--secondary"
                                   href="${countyAccessProfile.primaryUrl()}"
                                   target="_blank"
                                   rel="noreferrer"
                                   data-county-access-official
                                   data-track-click="nav"
                                   data-track-source-context="county_access_primary"
                                   data-track-target-type="official_source">Open official next step</a>
                            @else
                                <a class="button button--secondary"
                                   href="${countyAccessProfile.primaryUrl()}"
                                   target="_blank"
                                   rel="noreferrer"
                                   data-county-access-official
                                   data-track-click="nav"
                                   data-track-source-context="county_access_primary"
                                   data-track-target-type="official_source">${countyAccessProfile.primaryLabel()}</a>
                            @endif
                        @endif
                        @if (countyAccessProfile.hasSecondaryAction() && (countyAcquisitionProfile == null || countyAccessProfile.secondaryUrl().startsWith("http") || countyAccessProfile.secondaryUrl().startsWith("mailto:")))
                            @if (countyAccessProfile.secondaryUrl().startsWith("http"))
                                <a class="button button--secondary"
                                   href="${countyAccessProfile.secondaryUrl()}"
                                   target="_blank"
                                   rel="noreferrer"
                                   data-county-access-official
                                   data-track-click="nav"
                                   data-track-source-context="county_access_secondary"
                                   data-track-target-type="official_source">${countyAccessProfile.secondaryLabel()}</a>
                            @else
                                <a class="button button--secondary"
                                   href="${countyAccessProfile.secondaryUrl()}"
                                   data-county-access-official="${countyAccessProfile.secondaryUrl().startsWith("mailto:")}"
                                   data-track-click="nav"
                                   data-track-source-context="county_access_secondary"
                                   data-track-target-type="internal_tool">${countyAccessProfile.secondaryLabel()}</a>
                            @endif
                        @endif
                    @else
                        @if (countyPage.hasParcelAnchor())
                            <a class="button button--secondary"
                               href="${countyPage.parcelAnchorUrl()}"
                               target="_blank"
                               rel="noreferrer"
                               data-track-click="nav"
                               data-track-source-context="county_records_command_parcel_anchor"
                               data-track-target-type="official_source">Find parcel/TMS</a>
                        @endif
                        <a class="button button--secondary"
                           href="${countyPage.recordsUrl()}"
                           target="_blank"
                           rel="noreferrer"
                           data-track-click="nav"
                           data-record-official-link
                           data-track-source-context="county_records_command_records"
                           data-track-target-type="official_source">${countyPage.recordsActionLabel()}</a>
                    @endif
                    <button class="button button--quiet"
                            type="button"
                            data-share-route
                            data-share-url="${page.canonicalUrl()}"
                            data-share-title="${page.title()}"
                            data-share-text="${countySeoIntro}"
                            data-track-source-context="county_records_share_route">Share county route</button>
                </div>
                <details class="county-route-evidence">
                    <summary>
                        <span>Verification and local notes</span>
                        <small>${editorialLastReviewedAt != null && !editorialLastReviewedAt.isBlank() ? "Reviewed " + editorialLastReviewedAt : "Official-source context"}</small>
                    </summary>
                    <div class="county-route-evidence__body">
                @if (countyAvailabilitySummary != null)
                    <details class="county-route-proof-details">
                        <summary>Why we trust this route</summary>
                        <div class="county-proof-strip" aria-label="County record route proof">
                            <div>
                                <span>Access type</span>
                                <strong>${countyAccessProfile != null ? countyAccessProfile.modeLabel() : countyAvailabilitySummary.requestMethodLabel()}</strong>
                            </div>
                            <div>
                                <span>Completion</span>
                                <strong>${countyAccessProfile != null ? countyAccessProfile.completionLabel() : "The county file or a written office response"}</strong>
                            </div>
                            <div>
                                <span>First file to pull</span>
                                <strong>${countyAvailabilitySummary.firstArtifactLabel()}</strong>
                            </div>
                            <div>
                                <span>Sources checked</span>
                                <strong>${countyAvailabilitySummary.sourceDepthLabel()}</strong>
                                <small>${countyAvailabilitySummary.lastVerifiedAt()}</small>
                            </div>
                        </div>
                    </details>
                @endif
                @if (countySeoIntro != null && !countySeoIntro.isBlank())
                    <p class="lede">${countySeoIntro}</p>
                    @if (!countyLocalContent.priorityPage())
                        <p class="county-records-page__support-copy">${countyLocalContent.introCopy()}</p>
                    @endif
                    <p class="county-records-page__local-signal"><strong>Local signal:</strong> ${countyPage.metaDescription()}</p>
                @else
                    <p class="lede">${countyLocalContent.introCopy()}</p>
                @endif
                    </div>
                </details>
            </div>

            <article class="hero-sidecard county-file-sidecard">
                <span class="eyebrow">Record route</span>
                <dl class="county-file-sidecard__facts">
                    <div>
                        <dt>File owner</dt>
                        <dd>${countyPage.officeLabel()}</dd>
                    </div>
                    <div>
                        <dt>Access</dt>
                        <dd>${countyAccessProfile != null ? countyAccessProfile.modeLabel() : "Official office route"}</dd>
                    </div>
                    <div>
                        <dt>Done when</dt>
                        <dd>${countyAccessProfile != null ? countyAccessProfile.completionLabel() : "You have the file or a written office response"}</dd>
                    </div>
                    @if (countyAcquisitionProfile != null && countyAccessProfile != null && countyAccessProfile.limitation() != null && !countyAccessProfile.limitation().isBlank())
                    <div>
                        <dt>Watch for</dt>
                        <dd>${countyAccessProfile.limitation()}</dd>
                    </div>
                    @endif
                </dl>
                <details class="county-review-details">
                    <summary>How this route was checked</summary>
                    <dl class="review-meta">
                        <div>
                            <dt>Maintained by</dt>
                            <dd>
                                <span class="review-meta__name">${editorialPreparedBy.displayName()}</span>
                                <span>${editorialPreparedBy.roleTitle()}</span>
                            </dd>
                        </div>
                        <div>
                            <dt>Source review</dt>
                            <dd>
                                <span class="review-meta__name">${editorialReviewedBy.displayName()}</span>
                                <span>${editorialReviewedBy.roleTitle()}</span>
                            </dd>
                        </div>
                        <div>
                            <dt>Reviewed against</dt>
                            <dd>${editorialReviewedAgainst}</dd>
                        </div>
                        <div>
                            <dt>Latest review</dt>
                            <dd>${editorialLastReviewedAt}</dd>
                        </div>
                    </dl>
                    <p>${editorialNote}</p>
                </details>
            </article>
        </div>
    </section>

    @template.tags.caseRouteInsight(stateCode = state.stateCode(), countySlug = countyPage.countySlug())

    @if (countyPage.operationalProof() != null)
        @template.tags.countyOperationalProof(
            proof = countyPage.operationalProof(),
            countyName = countyPage.countyName(),
            sourceContext = "county_operational_proof_" + state.stateCode().toLowerCase() + "_" + countyPage.countySlug()
        )
    @endif

    @if ("TN".equals(state.stateCode()) && "davidson-county".equals(countyPage.countySlug()))
        <section class="section section--tight"><div class="container">@template.tags.workStorySpotlight(slug = "davidson", sourcePath = countyPage.path(state.slug()))</div></section>
    @elseif ("NC".equals(state.stateCode()) && "harnett-county".equals(countyPage.countySlug()))
        <section class="section section--tight"><div class="container">@template.tags.workStorySpotlight(slug = "harnett", sourcePath = countyPage.path(state.slug()))</div></section>
    @elseif ("TN".equals(state.stateCode()) && "williamson-county".equals(countyPage.countySlug()))
        <section class="section section--tight"><div class="container">@template.tags.workStorySpotlight(slug = "williamson", sourcePath = countyPage.path(state.slug()))</div></section>
    @endif

    @if (countyLocalContent.priorityPage() && countyLocalContent.hasEvidenceFacts())
        <section class="section section--tight county-local-evidence"
                 data-county-local-evidence
                 data-replaced-unit-count="${countyLocalContent.replacedRepeatedUnitCount()}"
                 data-local-fact-count="${countyLocalContent.countyLocalFactCount()}">
            <div class="container">
                <div class="county-local-evidence__heading">
                    <span class="eyebrow">Verified local evidence</span>
                    <h2>What the official sources actually document for ${countyPage.countyName()}</h2>
                    <p>These source notes replace repeated county-template copy. They describe the real lookup, permit, map, inspection, or request path found in the cited government material.</p>
                </div>
                <ol class="county-local-evidence__list">
                    @for (var fact : countyLocalContent.evidenceFacts())
                        <li>
                            <div class="county-local-evidence__meta">
                                <span>${fact.scopeLabel()}</span>
                                @if (fact.verifiedAt() != null && !fact.verifiedAt().isBlank())
                                    <time datetime="${fact.verifiedAt()}">Content checked ${fact.verifiedAt()}</time>
                                @endif
                            </div>
                            <div>
                                <h3><a href="${fact.sourceUrl()}" target="_blank" rel="noreferrer">${fact.sourceTitle()}</a></h3>
                                <p>${fact.summary()}</p>
                                <small>${fact.agencyName()}</small>
                            </div>
                        </li>
                    @endfor
                </ol>
            </div>
        </section>
    @endif

    <section class="section section--tight county-research-disclosure-section">
        <div class="container">
            <details class="state-money-disclosure county-research-disclosure">
                <summary>
                    <strong>Document types and request links</strong>
                </summary>
                <div class="county-research-disclosure__content">

    @if (countySearchResponse != null)
        <section class="section section--tight">
            <div class="container">
                <div class="county-response-dossier" aria-label="Search response county records dossier">
                    <div class="county-response-dossier__intro">
                        <span class="eyebrow">${countySearchResponse.badgeLabel()}</span>
                        <h2>${countySearchResponse.heading()}</h2>
                        <p>For the ${countyPage.countyName()} search path: ${countySearchResponse.summary()}</p>
                    </div>

                    <div class="county-response-dossier__rows" role="list" aria-label="County search response checklist">
                        @for (var row : countySearchResponse.dossierRows())
                            <article role="listitem">
                                <span>${row.label()}</span>
                                <p>${row.value()}</p>
                            </article>
                        @endfor
                    </div>

                    <div class="county-response-dossier__actions" aria-label="Response county handoff links">
                        <a class="button button--primary"
                           href="${countyPage.recordsUrl()}"
                           target="_blank"
                           rel="noreferrer"
                           data-track-click="nav"
                           data-track-source-context="county_search_response_official"
                           data-track-target-type="official_source">Open official county route</a>
                        @for (var link : countySearchResponse.actionLinks())
                            <a class="button button--secondary"
                               href="${link.path()}"
                               data-track-click="nav"
                               data-track-source-context="county_search_response_handoff"
                               data-track-target-type="internal_page">${link.title()}</a>
                        @endfor
                    </div>
                </div>
            </div>
        </section>
    @endif

        <section class="section section--tight">
            <div class="container">
                <div class="county-response-dossier">
                    <div class="county-response-dossier__intro">
                        <h2>Official county file path</h2>
                        @if (countyAccessProfile != null && !countyAccessProfile.countySpecific())
                            <p>If you find no match, ask the records office to confirm who holds the file for your parcel.</p>
                        @endif
                    </div>

                    <div class="county-response-dossier__actions" aria-label="${countyPage.countyName()} official file path actions">
                        <a class="button button--primary"
                           href="${countyPage.recordsUrl()}"
                           target="_blank"
                           rel="noreferrer"
                           data-track-click="nav"
                           data-track-source-context="county_official_file_path_records"
                           data-track-target-type="official_source">${countyPage.recordsActionLabel()}</a>
                        @if (countyPage.hasParcelAnchor())
                            <a class="button button--secondary"
                               href="${countyPage.parcelAnchorUrl()}"
                               target="_blank"
                               rel="noreferrer"
                               data-track-click="nav"
                               data-track-source-context="county_official_file_path_parcel"
                               data-track-target-type="official_source">${countyPage.parcelAnchorLabel()}</a>
                        @else
                            <a class="button button--secondary"
                               href="/septic-permit-search-by-address/"
                               data-track-click="nav"
                               data-track-source-context="county_official_file_path_address_record_finder"
                               data-track-target-type="internal_page">Find county from address</a>
                        @endif
                        <a class="button button--secondary"
                           href="/septic-permit-records-request/"
                           data-track-click="nav"
                           data-track-source-context="county_official_file_path_request"
                           data-track-target-type="internal_page">Open records request wording</a>
                        <a class="button button--secondary"
                           href="/septic-records-checklist/${state.slug()}/"
                           data-track-click="nav"
                           data-track-source-context="county_official_file_path_state"
                           data-track-target-type="state_money_page">Open ${state.stateName()} records route</a>
                    </div>
                </div>
            </div>
        </section>

    @if (countyAvailabilitySummary != null && !countyAvailabilityRows.isEmpty())
        <section class="section section--tight">
            <div class="container">
                <div class="county-data-console">
                    <div class="county-data-console__header">
                        <div>
                            <span class="eyebrow">County record availability matrix</span>
                            <h2>${countyPage.countyName()} file path, request method, and expected evidence</h2>
                            <p>Availability describes the documented official route. It does not predict whether a property-specific file exists.</p>
                        </div>
                        <div class="county-confidence-meter">
                            <span class="county-confidence-meter__label">Documented access type</span>
                            <strong>${countyAccessProfile != null ? countyAccessProfile.modeLabel() : countyAvailabilitySummary.requestMethodLabel()}</strong>
                        </div>
                    </div>

                    <div class="county-data-strip" aria-label="County record route metrics">
                        <div>
                            <span>Primary route</span>
                            <strong>${countyAvailabilitySummary.primaryRouteLabel()}</strong>
                        </div>
                        <div>
                            <span>Request method</span>
                            <strong>${countyAvailabilitySummary.requestMethodLabel()}</strong>
                        </div>
                        <div>
                            <span>First artifact</span>
                            <strong>${countyAvailabilitySummary.firstArtifactLabel()}</strong>
                        </div>
                        <div>
                            <span>Evidence depth</span>
                            <strong>${countyAvailabilitySummary.sourceDepthLabel()}</strong>
                        </div>
                    </div>

                    <div class="county-availability-matrix" role="list" aria-label="County septic record availability rows">
                        @for (var row : countyAvailabilityRows)
                            <article class="county-availability-row county-availability-row--${row.statusTone()}" role="listitem">
                                <div>
                                    <span class="county-availability-row__label">${row.artifactLabel()}</span>
                                    <strong>${row.availabilityLabel()}</strong>
                                </div>
                                <div>
                                    <span>Method</span>
                                    <strong>${row.methodLabel()}</strong>
                                </div>
                                <p>${row.evidenceNote()}</p>
                                @if (row.external())
                                    <a class="button button--secondary"
                                       href="${row.actionUrl()}"
                                       target="_blank"
                                       rel="noreferrer"
                                       data-track-click="nav"
                                       data-track-source-context="county_availability_matrix"
                                       data-track-target-type="${row.targetType()}">${row.actionLabel()}</a>
                                @else
                                    <a class="button button--secondary"
                                       href="${row.actionUrl()}"
                                       data-track-click="nav"
                                       data-track-source-context="county_availability_matrix"
                                       data-track-target-type="${row.targetType()}">${row.actionLabel()}</a>
                                @endif
                            </article>
                        @endfor
                    </div>
                </div>
            </div>
        </section>
    @endif

                </div>
            </details>
        </div>
    </section>

    @if (countyAcquisitionProfile == null && !countyRequestOptions.isEmpty())
        <section class="section section--tight">
            <div class="container">
                <details class="county-request-builder county-request-builder--disclosure" data-choice-group>
                    <summary>
                        <span class="eyebrow">Need to contact the office?</span>
                        <strong>Prepare a records-request draft</strong>
                        <span>Use it only after checking whether the official source requires its own form.</span>
                    </summary>
                    <div class="county-request-builder__intro">
                        <span class="eyebrow">Plain-language draft · not an official form</span>
                        <h2>Prepare the details before you contact the office.</h2>
                        <p>Choose the ${countyPage.countyName()} job context, then send ${countyPage.officeLabel()} a request for the artifacts that can change pricing, buyer risk, or permit scope.</p>
                        <p>Keep the ${countyPage.countyName()} parcel, APN, owner, address, or legal description ready for every request mode below.</p>
                        <p><strong>Before sending:</strong> if the official source publishes a required PDF, portal, signature, attachment, or payment step, use that official route. This draft does not prove that email or free-form text is accepted.</p>
                    </div>
                    <div class="county-request-builder__tabs" role="group" aria-label="Choose request context">
                        @for (var option : countyRequestOptions)
                            <button type="button"
                                    class="county-request-builder__tab ${"buyer".equals(option.key()) ? "is-active" : ""}"
                                    data-choice="${option.key()}"
                                    aria-pressed="${"buyer".equals(option.key()) ? "true" : "false"}">${option.label()}</button>
                        @endfor
                    </div>
                    @for (var option : countyRequestOptions)
                        <article class="county-request-panel ${"buyer".equals(option.key()) ? "is-active" : ""}"
                                 data-choice-panel="${option.key()}">
                            <div class="county-request-panel__script">
                                <span class="county-request-panel__label">Subject</span>
                                <h3>${option.subjectLine()}</h3>
                                @for (var line : option.scriptLines())
                                    @if (!line.contains("I can provide the parcel, APN, owner, address, or legal description"))
                                        <p>${line}</p>
                                    @endif
                                @endfor
                            </div>
                            <div class="county-request-panel__checklist">
                                <span class="county-request-panel__label">Attach or ask for</span>
                                <ul class="detail-list">
                                    @for (var item : option.checklist())
                                        <li>${item}</li>
                                    @endfor
                                </ul>
                                @if (option.external())
                                    <a class="button button--primary"
                                       href="${option.actionUrl()}"
                                       target="_blank"
                                       rel="noreferrer"
                                       data-track-click="nav"
                                       data-track-source-context="county_request_builder"
                                       data-track-target-type="official_source">${option.actionLabel()}</a>
                                @else
                                    <a class="button button--primary"
                                       href="${option.actionUrl()}"
                                       data-track-click="nav"
                                       data-track-source-context="county_request_builder"
                                       data-track-target-type="internal_page">${option.actionLabel()}</a>
                                @endif
                            </div>
                        </article>
                    @endfor
                </details>
            </div>
        </section>
    @endif

    @if (countyPage.hasActionPlaybook())
        <section class="section section--tight" id="county-action-playbook">
            <div class="container">
                <div class="section-heading">
                    <span class="eyebrow">County Action Playbook</span>
                    <h2>Use this before anyone talks price.</h2>
                    <p class="lede">This is the working script and role-by-role checklist for turning the county parcel anchor into an SCDES file request, not another generic septic explainer.</p>
                </div>
                <div class="detail-grid">
                    @if (countyPage.requestScriptBody() != null && !countyPage.requestScriptBody().isBlank())
                        <article class="trust-box trust-box--large detail-card--full">
                            <span class="trust-box__label">Copy-ready request draft · not an official form</span>
                            <h3>${countyPage.requestScriptHeading() == null || countyPage.requestScriptHeading().isBlank() ? "Use only when the official contact accepts free text" : countyPage.requestScriptHeading()}</h3>
                            <p>${countyPage.requestScriptBody()}</p>
                            <small>This wording was drafted by SepticPath from the cited official material. It is not a county form and should not replace required portal fields, PDFs, signatures, or identity checks.</small>
                        </article>
                    @endif
                    @if (countyPage.buyerActions() != null && !countyPage.buyerActions().isEmpty())
                        <article class="detail-card">
                            <h3>Buyer move</h3>
                            <ul class="detail-list">
                                @for (var action : countyPage.buyerActions())
                                    <li>${action}</li>
                                @endfor
                            </ul>
                        </article>
                    @endif
                    @if (countyPage.sellerActions() != null && !countyPage.sellerActions().isEmpty())
                        <article class="detail-card">
                            <h3>Seller move</h3>
                            <ul class="detail-list">
                                @for (var action : countyPage.sellerActions())
                                    <li>${action}</li>
                                @endfor
                            </ul>
                        </article>
                    @endif
                    @if (countyPage.contractorActions() != null && !countyPage.contractorActions().isEmpty())
                        <article class="detail-card">
                            <h3>Contractor move</h3>
                            <ul class="detail-list">
                                @for (var action : countyPage.contractorActions())
                                    <li>${action}</li>
                                @endfor
                            </ul>
                        </article>
                    @endif
                    @if (countyPage.redFlagChecklist() != null && !countyPage.redFlagChecklist().isEmpty())
                        <article class="detail-card">
                            <h3>Stop if you see this</h3>
                            <ul class="detail-list">
                                @for (var flag : countyPage.redFlagChecklist())
                                    <li>${flag}</li>
                                @endfor
                            </ul>
                        </article>
                    @endif
                </div>
            </div>
        </section>
    @endif

    <section class="section section--tight state-money-disclosure-section">
        <div class="container">
            <details class="state-money-disclosure">
                <summary>
                    <span class="eyebrow">County detail</span>
                    <strong>Workflow structure, requests, and low-end breakers</strong>
                    <span>Open when you need the full county file logic behind the answer panel.</span>
                </summary>

        <div class="detail-grid">
            <article class="detail-card">
                <h2>What to check in ${countyPage.countyName()}</h2>
                <p>${countyLocalContent.uniqueAngle()}</p>
                <p>${countyLocalContent.targetReader()}</p>
            </article>

            <article class="detail-card">
                <h2>County office and records path</h2>
                @if (countyPage.hasParcelAnchor())
                    <p><strong>Parcel anchor.</strong> <a href="${countyPage.parcelAnchorUrl()}" target="_blank" rel="noreferrer">${countyPage.parcelAnchorLabel()}</a></p>
                    <p>${countyPage.parcelAnchorNote()}</p>
                @endif
                <p><strong>Office path.</strong> <a href="${countyPage.officeUrl()}" target="_blank" rel="noreferrer">${countyPage.officeLabel()}</a></p>
                <p><strong>Records path.</strong> <a href="${countyPage.recordsUrl()}" target="_blank" rel="noreferrer">${countyPage.recordsLabel()}</a></p>
                <p>${countyPage.countyName()} office routing detail: ${countyPage.contactLine()}</p>
            </article>

            @if (countyWorkflowStructure != null)
                <article class="detail-card detail-card--full">
                    <h2>County workflow structure</h2>
                    <div class="detail-grid">
                        @for (var field : countyWorkflowStructure.fields())
                            <article class="detail-card">
                                <h3>${field.label()}</h3>
                                <p>${field.value()}</p>
                            </article>
                        @endfor
                        <article class="detail-card">
                            <h3>Do not price yet when</h3>
                            <p>Final ${countyPage.countyName()} workflow gate: ${countyWorkflowStructure.quoteGate()}</p>
                        </article>
                    </div>
                </article>
            @endif

            <article class="detail-card detail-card--full">
                <h2>How this county workflow usually unfolds</h2>
                <ol class="detail-list detail-list--numbered">
                    @for (var step : countyLocalContent.decisionSteps())
                        <li>${step}</li>
                    @endfor
                </ol>
            </article>

            <article class="detail-card">
                <h2>What to ask the county for</h2>
                <ul class="detail-list">
                    @for (var record : countyLocalContent.recordsToRequest())
                        <li>${record}</li>
                    @endfor
                </ul>
            </article>

            <article class="detail-card">
                <h2>What breaks the low-end story</h2>
                <ul class="detail-list">
                    @for (var breaker : countyLocalContent.lowEndBreakers())
                        <li>${breaker}</li>
                    @endfor
                </ul>
            </article>
        </div>
            </details>
        </div>
    </section>

    <section class="section section--muted state-money-disclosure-section">
        <div class="container">
            <details class="state-money-disclosure">
                <summary>
                    <span class="eyebrow">Source layer</span>
                    <strong>FAQs and official county sources</strong>
                    <span>Open when you need the source list or county-specific FAQ answers.</span>
                </summary>

        <div class="detail-grid">
            @for (var faq : countyPage.faqBlocks())
                <article class="detail-card">
                    <h3>${faq.question()}</h3>
                    <p>${faq.answer()}</p>
                </article>
            @endfor

            <article class="trust-box trust-box--large">
                <span class="trust-box__label">Official county sources</span>
                <ul class="source-list">
                    @for (var source : sources)
                        <li>
                            <strong>${source.agencyName()}</strong>
                            <a href="${source.url()}" target="_blank" rel="noreferrer">${source.title()}</a>
                            <div class="source-meta">
                                @if (source.trustLevel() != null && !source.trustLevel().isBlank())
                                    <span>Trust: ${source.trustLevel()}</span>
                                @endif
                                @template.tags.sourceVerification(source = source)
                            </div>
                        </li>
                    @endfor
                </ul>
                <div class="hero__actions">
                    <a class="button button--secondary"
                       href="/source-policy/"
                       data-track-click="nav"
                       data-track-source-context="county_records_source_policy"
                       data-track-target-type="trust_page">Read source policy</a>
                    <a class="button button--secondary"
                       href="/methodology/"
                       data-track-click="nav"
                       data-track-source-context="county_records_methodology"
                       data-track-target-type="trust_page">Read methodology</a>
                </div>
            </article>
        </div>
            </details>
        </div>
    </section>

    <section class="section">
        <div class="container content-grid content-grid--county-next">
            <article class="trust-box trust-box--large">
                <span class="trust-box__label">Next best action</span>
                <h2>Use the state workflow after the county file is clearer</h2>
                <div class="hero__actions">
                    <a class="button button--primary"
                       href="/septic-records-checklist/${state.slug()}/"
                       data-track-click="nav"
                       data-track-source-context="county_records_next_best_state"
                       data-track-target-type="state_money_page">Open ${state.stateName()} records lookup</a>
                    <a class="button button--secondary"
                       href="${RecordHelpEntry.of("missing").link("/septic-records-checklist/" + state.slug() + "/" + countyPage.countySlug() + "/", state.stateCode(), countyPage.countyName())}"
                       data-record-help-cta
                       data-track-click="nav"
                       data-track-source-context="county_records_next_best_record_help"
                       data-track-target-type="lead_form">Ask SepticPath to investigate</a>
                    <a class="button button--secondary"
                       href="/septic-system-cost-calculator/${state.slug()}/"
                       data-track-click="nav"
                       data-track-source-context="county_records_next_best_guide"
                       data-track-target-type="state_guide">Open the ${state.stateName()} guide</a>
                    @if ("TN".equals(state.stateCode()))
                        <a class="button button--secondary"
                           href="/tdec-septic-records/"
                           data-track-click="nav"
                           data-track-source-context="county_records_next_best_tdec"
                           data-track-target-type="internal_page">Open the TDEC septic permit search guide</a>
                    @endif
                </div>
            </article>

            @if (!internalLinks.isEmpty())
                <article class="detail-card">
                    <h2>Related ${state.stateName()} pages</h2>
                    <ul class="detail-list">
                        @for (var link : internalLinks.stream().limit(6).toList())
                            <li>
                                <a href="${link.path()}"
                                   data-track-click="nav"
                                   data-track-source-context="county_records_related_link"
                                   data-track-target-type="related_internal">${link.title()}</a>
                            </li>
                        @endfor
                        @if (internalLinks.size() > 6)
                            <li>
                                <details class="county-link-overflow">
                                    <summary>Show more related pages</summary>
                                    <ul class="detail-list">
                                        @for (var link : internalLinks.stream().skip(6).toList())
                                            <li><a href="${link.path()}" data-track-click="nav" data-track-source-context="county_records_related_link_all" data-track-target-type="related_internal">${link.title()}</a></li>
                                        @endfor
                                    </ul>
                                </details>
                            </li>
                        @endif
                    </ul>
                </article>
            @endif

            @if (!siblingCountyRoutes.isEmpty())
                <article class="detail-card detail-card--full">
                    <h2>Other strong ${state.stateName()} county routes</h2>
                    <div class="county-sibling-routes" aria-label="Related county records routes">
                        @for (var route : siblingCountyRoutes)
                            <a href="${route.path()}"
                               data-track-click="nav"
                               data-track-source-context="county_records_sibling_route"
                               data-track-target-type="county_records_page">
                                <span>${route.stateCode()}</span>
                                <strong>${route.countyName()} records</strong>
                                <small>${route.note()}</small>
                            </a>
                        @endfor
                    </div>
                </article>
            @endif
        </div>
    </section>
        </div>
    </details>
    <div class="sticky-mobile-cta-spacer" aria-hidden="true"></div>
    <section class="sticky-mobile-cta sticky-mobile-cta--single"
             aria-label="Open county septic record path"
             data-sticky-mobile-cta
             data-show-after='[data-sticky-trigger="county-records-after-hero"]'>
        <div class="sticky-mobile-cta__inner">
            @if(countyAcquisitionProfile != null)
                <a class="button button--primary"
                   href="#county-acquisition-workspace"
                   data-track-click="nav"
                   data-track-source-context="county_records_sticky_prepare"
                   data-track-target-type="internal_tool">Prepare for the county step</a>
            @else
                <a class="button button--primary"
                   href="${countyRecordStart.officialUrl()}"
                   target="${countyRecordStart.opensNewWindow() ? "_blank" : null}"
                   rel="${countyRecordStart.opensNewWindow() ? "noreferrer" : null}"
                   data-track-click="nav"
                   data-track-source-context="county_records_sticky_records"
                   data-track-target-type="official_source">${countyRecordStart.officialLabel()}</a>
            @endif
        </div>
    </section>
    </div>
`)
