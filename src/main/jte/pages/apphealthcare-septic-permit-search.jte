@import com.example.septic.data.model.ContentPage
@import com.example.septic.web.PageMeta
@import com.example.septic.web.RecordHelpEntry
@param PageMeta page
@param ContentPage contentPage
!{String permitSearchUrl = "https://public.cdpehs.com/NCENVPBLo/OSW_PROPERTY/ShowOSW_PROPERTYTablePage.aspx?ESTTST_CTY=D5";}
@template.layouts.app(page = page, designFamily = "editorial", pageStyles = "/record-problem-guide.css", content = @`
<div class="problem-guide">
    <section class="problem-hero">
        <div class="container problem-hero__inner">
            <div class="problem-hero__copy">
                <span class="eyebrow">North Carolina · Appalachian District</span>
                <h1>${contentPage.title()}</h1>
                <p class="lede">${contentPage.introCopy()}</p>
                <a class="button button--primary" href="${permitSearchUrl}" target="_blank" rel="noreferrer">Open the official permit search ↗</a>
                <nav class="policy-related" aria-label="Jump to county search tips">
                    <a href="#ashe">Ashe ↓</a><a href="#watauga">Watauga ↓</a><a href="#alleghany">Alleghany ↓</a>
                </nav>
            </div>
            <aside class="trust-box trust-box--large">
                <span class="trust-box__label">Start with the right PIN</span>
                <h2>Searching in Ashe County?</h2>
                <p>AppHealthCare says to use the old parcel ID from Ashe County GIS while the permit index is being updated. The change took place in October 2025.</p>
                <a href="#ashe">See the Ashe search steps ↓</a>
            </aside>
        </div>
    </section>
    <section class="section problem-body" aria-labelledby="apphealth-search">
        <div class="container problem-body__grid">
            <div>
                <span class="eyebrow">How to use Property Criteria</span>
                <h2 id="apphealth-search">Find the property, then open its forms.</h2>
                <ol class="checklist">
                    @for (var step : contentPage.decisionSteps())
                        <li>${step}</li>
                    @endfor
                </ol>
                <article class="problem-step" id="ashe"><span>01</span><div><h3>Ashe County</h3><p>Look up the old parcel ID through Ashe County’s mapping office. Select Ashe in the permit portal and use the old PIN as printed, including the dash. Try the original applicant or subdivision if the PIN misses. <a href="https://www.ashecountygov.com/tax-administration/tax-administration">Contact Ashe County Tax Administration ↗</a></p></div></article>
                <article class="problem-step" id="watauga">
                    <span>02</span>
                    <div>
                        <h3>Watauga County</h3>
                        <a href="${permitSearchUrl}" target="_blank" rel="noreferrer"
                           data-track-click="nav" data-track-source-context="apphealthcare_watauga_search"
                           data-track-target-type="official_lookup">Open Watauga permit search ↗</a>
                        <p>In Property Criteria, select Watauga and enter the parcel PIN with its dashes (0000-00-0000). Select the matching property and choose <strong>View Forms</strong>.</p>
                        <p>If the PIN search misses an older file, try the original owner’s last name or subdivision and lot. For missing permits or drawings, call Watauga Environmental Health at <a href="tel:+18282644995">828-264-4995</a>.</p>
                    </div>
                </article>
                <article class="problem-step" id="alleghany"><span>03</span><div><h3>Alleghany County</h3><p>Select Alleghany and try the permit number or the PIN from your tax bill. If the street address is missing on older records, try the original applicant or subdivision and lot.</p></div></article>
                <p><a href="/septic-as-built-records/">How to identify the installed drawing in the file →</a></p>
            </div>
            <aside class="problem-help">
                <span class="eyebrow">If the file is missing</span>
                <h2>Give the county the keys you tried.</h2>
                <p>Ask the office that issued the permit to search the earlier owner, PIN, subdivision and approximate installation year.</p>
                <ul class="checklist">
                    <li>Ashe · <a href="tel:+13362463356">336-246-3356</a></li>
                    <li>Watauga · <a href="tel:+18282644995">828-264-4995</a></li>
                    <li>Alleghany · <a href="tel:+13363728813">336-372-8813</a></li>
                </ul>
                <a class="button button--primary" href="${RecordHelpEntry.of("missing").link("/apphealthcare-septic-permit-search/", "NC", null)}" data-record-help-cta data-track-click="nav" data-track-source-context="apphealthcare_existing_file" data-track-target-type="lead_form">Get help finding the existing file</a>
            </aside>
        </div>
    </section>
    <section class="section container" id="watauga-forms" aria-labelledby="watauga-forms-title">
        <h2 id="watauga-forms-title">Which Watauga County form confirms the septic system was installed?</h2>
        <p>After selecting <strong>View Forms</strong>, look for an <strong>Operation Permit</strong> for the house you are checking. If the owner used the private permitting process, look for an <strong>Authorization to Operate</strong>. Check the property and project on the form before relying on the date. A newer document may cover a different project on the same parcel.</p>
        <table>
            <caption>How to read the documents in a Watauga County septic file</caption>
            <thead><tr><th scope="col">Form you found</th><th scope="col">What to check next</th></tr></thead>
            <tbody>
                <tr><th scope="row">Improvement Permit</th><td>AppHealthCare approved the site for the proposed system. Look for the later construction and operation documents for that project.</td></tr>
                <tr><th scope="row">Authorization for Wastewater System Construction</th><td>This covers the approved plan. If you need the installed layout, ask for the Operation Permit and any final sketch.</td></tr>
                <tr><th scope="row">Notice of Intent</th><td>Under the private process, this covers the site and construction stages. Request the corresponding Authorization to Operate.</td></tr>
                <tr><th scope="row">Operation Permit or Authorization to Operate</th><td>Check the final approval against the house and lot. If the drawing is missing, give Watauga Environmental Health the permit number and date and ask for the associated layout and any later repair records.</td></tr>
            </tbody>
        </table>
        <p>For example, if a seller gives you a Notice of Intent and a sketch showing a proposed drainfield, ask for the Authorization to Operate for that project before treating the sketch as the installed layout. <a href="https://www.apphealthcare.com/environmental-health/septic-system-program/">AppHealthCare describes both permit processes here.</a></p>
        <p>If the forms show different locations, <a href="${RecordHelpEntry.of("review").link("/apphealthcare-septic-permit-search/", "NC", "Watauga County")}" data-record-help-cta data-track-click="nav" data-track-source-context="watauga_forms_review" data-track-target-type="lead_form">request a free review of your Watauga septic file</a>. Include the form titles and dates. If you need the tank or drainfield located on site, say which one you need confirmed.</p>
    </section>
    <section class="section problem-faq">
        <div class="container problem-body__grid">
            <div><h2>Common search problems</h2>
            @for (var faq : contentPage.faqBlocks())
                <details><summary>${faq.question()}</summary><p>${faq.answer()}</p></details>
            @endfor
            </div>
            <div class="problem-sources"><h3>Official sources</h3><p><a href="https://www.apphealthcare.com/environmental-health/septic-system-program/">AppHealthCare search instructions</a></p><p><a href="${permitSearchUrl}">Public property search</a></p><p>Reviewed ${contentPage.reviewedAt()}.</p><p><a href="/north-carolina-septic-permit-lookup/">Looking in another North Carolina county? →</a></p></div>
        </div>
    </section>
</div>
`)
