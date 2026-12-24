@import com.example.septic.data.model.SourceRecord
@import com.example.septic.data.model.StateMoneyPage
@import com.example.septic.data.model.StateProfile
@import com.example.septic.web.PageMeta
@import com.example.septic.web.StateRecordsSearchResponseView
@import com.example.septic.web.AssetPaths
@param PageMeta page
@param StateMoneyPage stateMoneyPage
@param StateProfile state
@param SourceRecord primaryLocalAuthoritySource = null
@param SourceRecord primaryRecordsLookupSource = null
@param java.util.List<com.example.septic.web.PageLink> countyRecordLinks = java.util.List.of()
@param java.util.List<com.example.septic.web.PageLink> featuredCountyRecordLinks = java.util.List.of()
@param java.util.List<com.example.septic.web.PageLink> internalLinks = java.util.List.of()
@param StateRecordsSearchResponseView stateRecordsSearchResponse = null
@param String editorialLastReviewedAt = ""
@param int totalCountyRouteCount = 0
@param java.util.List<com.example.septic.web.CountySearchGuideView> countySearchGuides = java.util.List.of()

@template.layouts.app(page = page, designFamily = "regional", content = @`
    <div class="state-records-page">
        <section class="state-records-hero">
            <div class="container state-records-hero__inner">
                <div class="state-records-hero__copy">
                    <span class="eyebrow">${state.stateCode()} property records</span>
                    @if ("NC".equals(state.stateCode()))
                        <h1>North Carolina septic records by county</h1>
                        <p>Not sure where your tank or drainfield is? We look for the county permit and layout, request available files, and explain what they show, free. Start with your address—even if you have no drawing.</p>
                    @elseif ("TN".equals(state.stateCode()))
                        <h1>Tennessee septic records by county</h1>
                        <p>Choose the office that holds your permit and septic layout. Most counties use TDEC; nine contract counties run their own programs. Start with the county or use the address finder if you are unsure.</p>
                        <p><a href="#county-record-routes">Choose your Tennessee county ↓</a> · <a href="/tdec-septic-records/">TDEC permit search and request steps →</a></p>
                    @elseif ("IN".equals(state.stateCode()))
                        <h1>Indiana septic records by county and address</h1>
                        <p>Find the local health department route for a permit, site sketch, or installation record. Search yourself, or send us the property and we’ll research the file and explain what we find, free.</p>
                    @else
                        <h1>Find ${state.stateName()} septic records</h1>
                        <p>Enter the property address to identify the county, file owner, official search or request route, and the permit documents to ask for.</p>
                    @endif
                    <div class="state-records-hero__promise" role="note">
                        <strong>Start here</strong>
                        <span>Enter the property address. SepticPath identifies the county and the best verified public route; it does not claim that a permit exists or retrieve a government file automatically.</span>
                    </div>
                    @if (java.util.Set.of("NC", "TN", "IN", "WV", "IL").contains(state.stateCode()))
                        <p><a class="button button--primary" href="${com.example.septic.web.RecordHelpEntry.of("records").link(stateMoneyPage.path(state.slug()), state.stateCode(), null)}" data-record-help-cta data-track-click="nav" data-track-source-context="state_records_free_help" data-track-target-type="lead_form">Get free record help →</a></p>
                        <small>Research, located records and explanation are free. Agency fees need your approval.</small>
                    @endif
                </div>
                @template.tags.addressRecordFinder(
                    finderId = "state-records-" + state.stateCode().toLowerCase(),
                    eyebrow = "Find the file owner",
                    heading = "Enter the property address",
                    intro = "Use the full street address, city, state, and ZIP so the county route can be resolved accurately.",
                    totalCountyRouteCount = totalCountyRouteCount,
                    minimal = true,
                    expectedStateCode = state.stateCode()
                )
            </div>
        </section>

        @template.tags.stateRecordSearchStart(stateCode = state.stateCode())

        @if ("TN".equals(state.stateCode()))
            <section class="section section--tight" aria-labelledby="tn-file-owner-title">
                <div class="container record-search-guide">
                    <h2 id="tn-file-owner-title">TDEC or a county office: who holds the file?</h2>
                    <p><strong>Local septic programs:</strong> Blount, Davidson, Hamilton, Jefferson, Knox, Madison, Sevier, Shelby and Williamson. Choose their county guide below for the local archive or request contact.</p>
                    <p><strong>Other Tennessee counties:</strong> start with TDEC’s SSDS Record Search. If it is blocked or incomplete, use the county’s assigned Environmental Field Office. <a href="/tdec-septic-records/#tdec-record-search">Our TDEC selector covers all Tennessee counties</a>, including counties without a detailed guide here.</p>
                    <p><strong>Ask for the document you need:</strong> an existing permit and layout for location clues; a completion or final inspection record for installation history; repair records for later changes. Ask the office whether an Inspection Letter or other current service is needed for your decision.</p>
                    <p><a href="https://www.tn.gov/environment/permits/water/septic-systems-permits/ssp/wr-sds-contacts-by-region.html" target="_blank" rel="noreferrer">Official TDEC field offices and contract counties ↗</a></p>
                </div>
            </section>
        @endif

        @if (java.util.Set.of("NC", "TN", "IN", "WV", "IL").contains(state.stateCode()))
            @template.tags.regionalRecordGoals(sourcePath = stateMoneyPage.path(state.slug()), stateCode = state.stateCode(), regionName = state.stateName())
        @endif

        @if (stateRecordsSearchResponse != null)
            <div class="container state-records-intent-band">
                @template.tags.searchIntentNextSteps(
                    officialPath = "/septic-permit-search-by-address/",
                    officialLabel = "Find the official septic permit route by address",
                    sourceContext = "state_records_intent_" + state.stateCode().toLowerCase(java.util.Locale.ROOT),
                    officialTargetType = "internal_page"
                )
            </div>
        @endif

        <div class="container record-evidence-band">
            @template.tags.recordEvidence(sourceContext = "state_records_" + state.stateCode().toLowerCase())
            @if ("NC".equals(state.stateCode()))
                <p><a href="/septic-record-brief-example/harnett/">Read a North Carolina file review</a> · <a href="/septic-records-checklist/north-carolina/harnett-county/">Open the Harnett County search and request route</a></p>
            @endif
        </div>

        <section class="state-records-route">
            <div class="container state-records-route__grid">
                <div>
                    <span class="eyebrow">What happens next</span>
                    <h2>Use the office that owns this property file</h2>
                    @if ("NC".equals(state.stateCode()))
                        <p>Checking an existing home in Davidson County? <a href="/septic-records-checklist/north-carolina/davidson-county/#find-the-installed-system">Find the parcel’s septic file and check which page documents installation</a>.</p>
                        <p>Looking up a Union County septic permit before a deck or pool project? <a href="/septic-records-checklist/north-carolina/union-county/#record-or-inspection">Compare the records request with the county’s preconstruction inspection</a>.</p>
                        <p>Missing an Onslow County septic drawing after an address search? <a href="/septic-records-checklist/north-carolina/onslow-county/#paper-permit">Prepare a paper-file request using a prior owner, subdivision lot or mobile home park name</a>.</p>
                        <p>Found a Cumberland County permit but still need the layout? <a href="/septic-records-checklist/north-carolina/cumberland-county/#layout-or-redraw">Compare a copy of the original sketch with the county’s two plot-plan redraw options</a>.</p>
                        <p>Adding a room to a home on septic in Alamance County? <a href="/septic-records-checklist/north-carolina/alamance-county/#before-an-addition">Check which county application fits your planned bedroom count</a>.</p>
                        <p>Did a Johnston County search drop the letter from your house number? <a href="/septic-records-checklist/north-carolina/johnston-county/#match-the-dwelling">Match the permit to the dwelling before you rely on the drawing</a>.</p>
                        <p>Searching in Harnett County? <a href="/septic-records-checklist/north-carolina/harnett-county/#lookup-by-address" data-track-click="nav" data-track-source-context="nc_state_harnett_address" data-track-target-type="guide">Look up the property by address and check whether the permit includes a septic drawing</a>.</p>
                    @endif
                    @if ("NC".equals(state.stateCode()))
                        <p>Finishing a bonus room in Orange County? <a href="/orange-county-nc-bonus-room-septic-bedroom/">Compare your septic permit with the proposed bedroom count</a>.</p>
                        <p>If you need the tank location at a Randolph County home, <a href="/randolph-county-nc-find-septic-tank/" data-track-click="nav" data-track-source-context="nc_state_tank_location" data-track-target-type="guide">see how to read the installation sketch</a> and what to do when the house has changed.</p>
                        <p>Splitting off land in Randolph County? <a href="/randolph-county-subdivide-land-existing-septic/">Compare the proposed lot line with the drainfield and repair area</a> before finalizing the plat.</p>
                        <p>If a Randolph County contractor recommends replacing the tank, <a href="/randolph-county-septic-repair-permit/">check which work needs a repair permit</a> and which record to request afterward.</p>
                    @endif
                    @if (stateRecordsSearchResponse != null)
                        <p>${stateRecordsSearchResponse.summary()}</p>
                    @else
                        <p>Septic records may be held by a state program, county health office, local authorized agent, or an older archive. The county result determines the correct next step.</p>
                    @endif
                    @if ("NC".equals(state.stateCode()))
                        <a class="state-records-route__workspace" href="/north-carolina-septic-permit-lookup/">Use the NC county permit workspace</a>
                    @elseif ("SC".equals(state.stateCode()))
                        <a class="state-records-route__workspace" href="/dhec-septic-permit-lookup/">Use the SCDES records workspace</a>
                    @elseif ("TX".equals(state.stateCode()))
                        <a class="state-records-route__workspace" href="/texas-ossf-records-search/">Find the Texas OSSF permitting authority</a>
                    @elseif ("TN".equals(state.stateCode()))
                        <a class="state-records-route__workspace" href="/tdec-septic-records/">Use the Tennessee SSDS records workspace</a>
                    @endif
                    @if (primaryRecordsLookupSource != null)
                        <a class="button button--secondary" href="${primaryRecordsLookupSource.url()}" target="_blank" rel="noreferrer" data-track-click="official_source" data-track-source-context="state_records_hub" data-track-target-type="official_source">Open ${primaryRecordsLookupSource.agencyName()}</a>
                        <small>Official statewide starting point. A county route may still be required.</small>
                    @elseif (primaryLocalAuthoritySource != null)
                        <a class="button button--secondary" href="${primaryLocalAuthoritySource.url()}" target="_blank" rel="noreferrer" data-track-click="official_source" data-track-source-context="state_records_hub" data-track-target-type="official_source">Open ${primaryLocalAuthoritySource.agencyName()}</a>
                        <small>Official agency source. Confirm the property county before requesting a file.</small>
                    @endif
                </div>
                <div class="state-records-route__steps">
                    <ol>
                        @for (var step : stateMoneyPage.decisionSteps().stream().limit(3).toList())
                            <li><span>${step}</span></li>
                        @endfor
                    </ol>
                </div>
            </div>
        </section>

        <section class="section section--tight closing-risk-cta-section">
            <div class="container">
                @template.tags.closingRiskCta(
                    sourceContext = "state_records_" + state.stateCode().toLowerCase(),
                    heading = "Have a property address but no usable septic record?"
                )
            </div>
        </section>

        @template.tags.stateRecordsReturn(
            stateCode = state.stateCode(),
            stateName = state.stateName(),
            officeLabel = state.stateName() + " septic records office"
        )

        @if (!countyRecordLinks.isEmpty())
            <section class="state-records-counties" id="county-pages">
                <div class="container">
                    <span class="eyebrow">Already know the county?</span>
                    <h2>Find your ${state.stateName()} county</h2>
                    <p>County pages tell you whether the working route is an online search, form, email, call, or public-records request.</p>
                    @if (!featuredCountyRecordLinks.isEmpty())
                        <nav class="state-records-priority-counties" aria-label="Popular ${state.stateName()} county permit searches">
                            @for (var link : featuredCountyRecordLinks.stream().limit(8).toList())
                                <a href="${link.path()}">@if("NC".equals(state.stateCode()) && link.path().contains("/johnston-county/"))Johnston County septic permit search@elseif("NC".equals(state.stateCode()) && link.path().contains("/forsyth-county/"))Forsyth County NC septic records@elseif("NC".equals(state.stateCode()) && link.path().contains("/pender-county/"))Pender County septic permit lookup@elseif("NC".equals(state.stateCode()) && link.path().contains("/pitt-county/"))Pitt County septic permit search@elseif("NC".equals(state.stateCode()) && link.path().contains("/henderson-county/"))Henderson County septic permit search@else${link.compactTitle()}@endif</a>
                            @endfor
                        </nav>
                    @endif
                    <form id="county-record-routes" class="state-records-county-picker" data-county-route-picker data-county-route-prefix="/septic-records-checklist/${state.slug()}/" data-county-route-state="${state.stateName()}">
                        <label for="${state.stateCode().toLowerCase()}-records-county">County</label>
                        <div>
                            <select id="${state.stateCode().toLowerCase()}-records-county" data-county-route-select required>
                                <option value="">Choose a county</option>
                                @for (var link : countyRecordLinks)
                                    <option value="${link.path()}">${link.compactTitle()}</option>
                                @endfor
                            </select>
                            <button class="button button--primary" type="submit" data-county-route-submit disabled>Open county route</button>
                        </div>
                        <p data-county-route-status aria-live="polite">Choose a county to open its local permit-record workflow.</p>
                    </form>
                    @if ("NC".equals(state.stateCode()))
                        <p>Does a Carteret County listing show more bedrooms than the septic permit? <a href="/septic-records-checklist/north-carolina/carteret-county/#bedroom-count">Check which approval to request for the extra bedroom</a>.</p>
                        <p>Found a Brunswick County permit near your house? <a href="/septic-records-checklist/north-carolina/brunswick-county/#nearby-permit">Check whether it covers your parcel and your septic system</a>.</p>
                        <p>Searching for septic records for a Craven County home built before 2003? <a href="/septic-records-checklist/north-carolina/craven-county/#older-home">Use the permit date to decide whether to request an older drawing</a>.</p>
                        <p>Did Pender County return a septic drawing for a home you plan to buy? <a href="/septic-records-checklist/north-carolina/pender-county/#installed-system">Check whether it shows the proposed installation or the final inspection</a>.</p>
                        <p>Does a Wake County home on sewer still have an old septic tank? <a href="/septic-records-checklist/north-carolina/wake-county/#sewer-and-old-tank">Check the connection and abandonment records before planning work</a>.</p>
                        <p>Moving a manufactured home onto a Lincoln County lot? <a href="/septic-records-checklist/north-carolina/lincoln-county/#manufactured-home">Check which septic paperwork goes with the destination lot</a>.</p>
                        <p>Planning a deck on septic in Forsyth County? <a href="/septic-records-checklist/north-carolina/forsyth-county/#deck-site-plan">See what to carry from the old septic file into the county release site plan</a>.</p>
                    @endif
                    <details class="state-records-county-index">
                        <summary>Browse all ${countyRecordLinks.size()} verified county routes</summary>
                        <nav aria-label="All verified ${state.stateName()} county record routes">
                            @for (var link : countyRecordLinks)
                                <a href="${link.path()}">${link.compactTitle()}</a>
                            @endfor
                        </nav>
                    </details>
                </div>
            </section>
        @endif

        @template.tags.recordSearchComparison(entries = countySearchGuides, heading = "Choose the right archive for your " + state.stateName() + " property")

        @if ("IN".equals(state.stateCode()))
            @template.tags.indianaRecordsFieldGuide()
        @endif

        <section class="state-records-documents">
            <div class="container state-records-documents__grid">
                <div>
                    <span class="eyebrow">Request the useful artifact</span>
                    <h2>Do not stop at “a record was found”</h2>
                    <p>The useful answer is usually inside the actual permit packet, drawing, approval, or repair history.</p>
                </div>
                <ul>
                    @if (state.recordsToRequest() != null)
                        @for (var record : state.recordsToRequest().stream().limit(6).toList())
                            <li>${record}</li>
                        @endfor
                    @endif
                </ul>
                <a class="state-records-documents__location" href="/septic-tank-location-records/" data-track-click="nav" data-track-source-context="state_records_tank_location" data-track-target-type="internal_page">
                    <strong>Need the tank or drain field location?</strong>
                    <span>Use the recorded plan or site sketch before arranging a current field locate.</span>
                </a>
            </div>
        </section>

        <section class="state-records-outcomes">
            <div class="container">
                <span class="eyebrow">If the first route fails</span>
                <h2>An empty search is not a no-record determination</h2>
                <div>
                    <details><summary>No result appeared</summary><p>Retry with parcel ID, current and prior owner, subdivision, lot, legal description, or permit number. Then ask the file owner for a written response.</p></details>
                    <details><summary>The government site was blocked</summary><p>Use the county page or agency contact route. A browser block does not establish that the property has no file.</p></details>
                    <details><summary>The file is incomplete or conflicts with the property</summary><p>Save every document and identify the exact missing fact: installed layout, final approval, bedroom use, repair history, or current condition. That determines whether an office follow-up or professional inspection is next.</p></details>
                </div>
            </div>
        </section>

        <section class="state-records-reference">
            <div class="container">
                <p><strong>Independent routing guide.</strong> SepticPath is not a government agency and does not certify permit existence, compliance, or system condition. Last route review activity: ${editorialLastReviewedAt}</p>
                <details>
                    <summary>Questions and source context</summary>
                    @if (stateRecordsSearchResponse != null && !stateRecordsSearchResponse.responseRows().isEmpty())
                        <dl class="state-records-reference__facts">
                            @for (var row : stateRecordsSearchResponse.responseRows())
                                <div><dt>${row.label()}</dt><dd>${row.value()}</dd></div>
                            @endfor
                        </dl>
                    @endif
                    <div class="state-records-reference__supporting">
                        @for (var item : stateMoneyPage.fitBullets())
                            <p>${item}</p>
                        @endfor
                        @for (var item : stateMoneyPage.quotePrepChecklist())
                            <p>${item}</p>
                        @endfor
                    </div>
                    @if (!internalLinks.isEmpty())
                        <nav class="state-records-reference__links" aria-label="Related ${state.stateName()} septic workflows">
                            @for (var link : internalLinks)
                                <a href="${link.path()}">${link.compactTitle()}</a>
                            @endfor
                        </nav>
                    @endif
                    @for (var faq : stateMoneyPage.faqBlocks())
                        <article><h2>${faq.question()}</h2><p>${faq.answer()}</p></article>
                    @endfor
                </details>
            </div>
        </section>
        <script src="${AssetPaths.versioned("/state-records-return.js")}" defer></script>
    </div>
`)
