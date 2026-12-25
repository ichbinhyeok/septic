package com.example.septic.service;

import com.example.septic.data.model.ContentPage;
import com.example.septic.data.model.CountyRecordsPage;
import com.example.septic.data.model.SourceRecord;
import com.example.septic.data.model.StateMoneyPage;
import com.example.septic.data.model.StateProfile;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import org.springframework.stereotype.Service;

@Service
public class SitemapService {
    /*
     * The shared content, state, and county workflow surfaces were materially
     * rebuilt through this date. Keep this as a manual editorial revision
     * marker: advance it only when a shared template changes page meaning or
     * user-visible workflow content, never for cosmetic-only releases.
     */
    private static final String SHARED_WORKFLOW_REVISION_DATE = "2026-09-01";
    private static final String RECORDS_CONTENT_REVISION_DATE = "2026-09-01";
    private static final String STATE_RECORDS_REVISION_DATE = "2026-09-01";
    private static final String COUNTY_RECORDS_REVISION_DATE = "2026-09-01";
    private static final String NC_TN_COUNTY_GOALS_REVISION_DATE = "2026-10-05";
    private static final String SEARCH_INTENT_HANDOFF_REVISION_DATE = "2026-09-14";
    /*
     * Page-specific material revisions keep lastmod accurate without making a
     * cosmetic or narrowly scoped release look like a sitewide content update.
     */
    private static final Map<String, String> MATERIAL_PAGE_REVISIONS = Map.ofEntries(
            Map.entry("/perc-test-cost/arkansas/", "2026-11-19"),
            Map.entry("/perc-test-cost/california/", "2026-11-19"),
            Map.entry("/perc-test-cost/colorado/", "2026-11-19"),
            Map.entry("/perc-test-cost/indiana/", "2026-11-19"),
            Map.entry("/perc-test-cost/maryland/", "2026-11-19"),
            Map.entry("/perc-test-cost/nevada/", "2026-11-19"),
            Map.entry("/perc-test-cost/new-york/", "2026-11-19"),
            Map.entry("/perc-test-cost/ohio/", "2026-11-19"),
            Map.entry("/perc-test-cost/oklahoma/", "2026-11-19"),
            Map.entry("/perc-test-cost/tennessee/", "2026-11-19"),
            Map.entry("/perc-test-cost/texas/", "2026-11-19"),
            Map.entry("/perc-test-cost/utah/", "2026-11-19"),
            Map.entry("/perc-test-cost/wisconsin/", "2026-11-19"),
            Map.entry("/perc-test-cost/wyoming/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/aiken-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/beaufort-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/berkeley-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/dorchester-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/florence-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/lexington-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/pickens-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/richland-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/sumter-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/south-carolina/york-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/anderson-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/bradley-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/cumberland-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/loudon-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/maury-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/overton-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/putnam-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/roane-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/rutherford-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/tennessee/sumner-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/ohio/", "2026-11-18"),
            Map.entry("/septic-records-checklist/ohio/lake-county/", "2026-11-18"),
            Map.entry("/septic-records-checklist/ohio/hamilton-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/indiana/tippecanoe-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/north-carolina/henderson-county/", "2026-12-23"),
            Map.entry("/septic-records-checklist/north-carolina/onslow-county/", "2026-12-15"),
            Map.entry("/perc-test-cost/oregon/", "2026-11-18"),
            Map.entry("/perc-test-cost/south-carolina/", "2026-11-18"),
            Map.entry("/septic-records-checklist/michigan/livingston-county/", "2026-11-18"),
            Map.entry("/septic-records-checklist/virginia/prince-william-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/illinois/", "2026-11-18"),
            Map.entry("/septic-records-checklist/west-virginia/", "2026-11-18"),
            Map.entry("/septicsearch-records/", "2026-11-18"),
            Map.entry("/", "2026-09-17"),
            Map.entry("/septic-record-finder/", "2026-11-18"),
            Map.entry("/septic-records-access-index/", "2026-11-19"),
            Map.entry("/septic-record-brief-example/", "2026-10-11"),
            Map.entry("/septic-record-brief-example/davidson/", "2026-10-11"),
            Map.entry("/septic-record-brief-example/harnett/", "2026-10-11"),
            Map.entry("/septic-record-brief-example/williamson/", "2026-10-11"),
            Map.entry("/septic-repair-records/", "2026-10-11"),
            Map.entry("/septic-records-before-pool/", "2026-10-11"),
            Map.entry("/adu-septic-permit/", "2026-11-19"),
            Map.entry("/septic-final-approval-records/", "2026-10-11"),
            Map.entry("/septic-records-checklist/texas/hays-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/north-carolina/iredell-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/california/san-diego-county/", "2026-10-11"),
            Map.entry("/offer-prep-septic-file-check/", "2026-09-17"),
            Map.entry("/official-septic-lookup-tools/", "2026-10-11"),
            Map.entry("/tdec-septic-records/", "2026-11-19"),
            Map.entry("/no-septic-records-found/", "2026-10-11"),
            Map.entry("/how-to-read-septic-as-built/", "2026-11-19"),
            Map.entry("/septic-records-checklist/wisconsin/dane-county/", "2026-11-19"),
            Map.entry("/septic-records-checklist/north-carolina/randolph-county/", "2026-12-19"),
            Map.entry("/septic-records-checklist/north-carolina/wake-county/", "2026-12-18"),
            Map.entry("/septic-records-checklist/north-carolina/lincoln-county/", "2026-12-17"),
            Map.entry("/septic-bedroom-permit-checker/", "2026-10-11"),
            Map.entry("/septic-records-checklist/tennessee/davidson-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/tennessee/", "2026-10-05"),
            Map.entry("/septic-records-checklist/north-carolina/", "2026-11-19"),
            Map.entry("/septic-records-checklist/alabama/", "2026-10-21"),
            Map.entry("/septic-records-checklist/arkansas/", "2026-10-21"),
            Map.entry("/septic-records-checklist/maine/", "2026-10-21"),
            Map.entry("/septic-records-checklist/rhode-island/", "2026-10-21"),
            Map.entry("/septic-records-checklist/virginia/", "2026-10-21"),
            Map.entry("/septic-records-checklist/indiana/", "2026-11-18"),
            Map.entry("/septic-records-checklist/north-carolina/guilford-county/", "2026-10-05"),
            Map.entry("/north-carolina-septic-permit-lookup/", "2026-11-19"),
            Map.entry("/onlinerme-septic-records/", "2026-11-18"),
            Map.entry("/texas-ossf-records-search/", "2026-11-05"),
            Map.entry("/florida-ostds-permit-lookup/", "2026-10-11"),
            Map.entry("/dhec-septic-permit-lookup/", "2026-11-18"),
            Map.entry("/septic-as-built-records/", "2026-11-18"),
            Map.entry("/septic-tank-location-records/", "2026-11-18"),
            Map.entry("/how-to-find-septic-records-online/", "2026-11-05"),
            Map.entry("/septic-permit-search-by-address/", "2026-11-19"),
            Map.entry("/septic-permit-lookup/", "2026-11-19"),
            Map.entry("/septic-records-checklist/colorado/el-paso-county/", "2026-11-19"),
            Map.entry("/septic-permit-process/", "2026-10-11"),
            Map.entry("/septic-permit-records-request/", "2026-09-17"),
            Map.entry("/septic-transfer-compliance/", "2026-09-17"),
            Map.entry("/buying-a-house-with-a-septic-system/", "2026-10-11"),
            Map.entry("/septic-records-checklist/alabama/morgan-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/wisconsin/st-croix-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/washington/king-county/", "2026-10-11"),
            Map.entry("/septic-records-checklist/new-hampshire/", "2026-11-18"),
            Map.entry("/septic-records-checklist/vermont/", "2026-10-21"),
            Map.entry("/septic-records-checklist/oregon/", "2026-10-21"),
            Map.entry("/septic-permit-process/tennessee/", "2026-10-01"),
            Map.entry("/septic-system-cost-calculator/alabama/", "2026-11-18"),
            Map.entry("/perc-test-cost/", "2026-11-19"),
            Map.entry("/perc-test-cost/georgia/", "2026-11-19"),
            Map.entry("/septic-records-checklist/arizona/maricopa-county/", "2026-11-18"),
            Map.entry("/septic-records-checklist/north-carolina/cumberland-county/", "2026-12-14"),
            Map.entry("/septic-records-checklist/north-carolina/alamance-county/", "2026-12-13"),
            Map.entry("/septic-records-checklist/north-carolina/forsyth-county/", "2026-12-16"),
            Map.entry("/septic-records-checklist/north-carolina/carteret-county/", "2026-12-24"),
            Map.entry("/septic-records-checklist/north-carolina/brunswick-county/", "2026-12-22"),
            Map.entry("/septic-records-checklist/north-carolina/craven-county/", "2026-12-21"),
            Map.entry("/septic-records-checklist/north-carolina/pender-county/", "2026-12-20"),
            Map.entry("/septic-records-checklist/north-carolina/pitt-county/", "2026-12-25"),
            Map.entry("/septic-records-checklist/north-carolina/davidson-county/", "2026-12-09"),
            Map.entry("/septic-records-checklist/north-carolina/harnett-county/", "2026-12-05"),
            Map.entry("/septic-records-checklist/north-carolina/johnston-county/", "2026-12-12"),
            Map.entry("/septic-records-checklist/north-carolina/union-county/", "2026-12-11"),
            Map.entry("/septic-records-checklist/tennessee/wilson-county/", "2026-09-22"),
            Map.entry("/septic-records-checklist/tennessee/blount-county/", "2026-10-05")
    );

    private final ResearchDataService researchDataService;
    private final PublishingPolicyService publishingPolicyService;
    private final SeoService seoService;
    private final CountyContentQualityService countyContentQualityService;

    public SitemapService(
            ResearchDataService researchDataService,
            PublishingPolicyService publishingPolicyService,
            SeoService seoService,
            CountyContentQualityService countyContentQualityService
    ) {
        this.researchDataService = researchDataService;
        this.publishingPolicyService = publishingPolicyService;
        this.seoService = seoService;
        this.countyContentQualityService = countyContentQualityService;
    }

    public String robotsTxt() {
        return String.join("\n",
                "User-agent: *",
                "Allow: /",
                "Disallow: /quote-request/",
                "Sitemap: " + seoService.absoluteUrl("/sitemap.xml"),
                "Sitemap: " + seoService.absoluteUrl("/sitemap-county.xml"),
                ""
        );
    }

    public String sitemapXml() {
        List<SitemapEntry> entries = new ArrayList<>();
        entries.add(entry(seoService.absoluteUrl("/randolph-county-nc-septic-records-no-address/"), "2026-12-03"));
        entries.add(entry(seoService.absoluteUrl("/randolph-county-subdivide-land-existing-septic/"), "2026-12-08"));
        entries.add(entry(seoService.absoluteUrl("/guilford-county-septic-pump-inspection/"), "2026-12-10"));
        entries.add(entry(seoService.absoluteUrl("/randolph-county-septic-repair-permit/"), "2026-12-08"));
        entries.add(entry(seoService.absoluteUrl("/buncombe-county-99999-septic-permit/"), "2026-12-07"));
        entries.add(entry(seoService.absoluteUrl("/randolph-county-replacement-mobile-home-septic/"), "2026-12-07"));
        entries.add(entry(seoService.absoluteUrl("/randolph-county-move-house-after-septic-permit/"), "2026-12-07"));
        entries.add(entry(seoService.absoluteUrl("/orange-county-nc-pool-septic-site-plan/"), "2026-12-03"));
        entries.add(entry(seoService.absoluteUrl("/randolph-county-nc-find-septic-tank/"), "2026-12-03"));
        entries.add(entry(seoService.absoluteUrl("/orange-county-nc-bonus-room-septic-bedroom/"), "2026-12-04"));
        entries.add(entry(seoService.absoluteUrl("/"), materialRevision("/")));
        entries.add(entry(seoService.absoluteUrl("/septic-system-cost-calculator/"), ""));
        seoService.staticPagePaths().stream()
                .map(path -> entry(seoService.absoluteUrl(path), materialRevision(path)))
                .forEach(entries::add);

        for (ContentPage contentPage : researchDataService.getPublicContentPages()) {
            if (!"septic-system-cost-calculator".equals(contentPage.slug())) {
                entries.add(entry(
                        seoService.absoluteUrl("/" + contentPage.slug() + "/"),
                        latestValidDate(Stream.of(
                                contentPage.updatedAt(),
                                materialRevision("/" + contentPage.slug() + "/"),
                                SHARED_WORKFLOW_REVISION_DATE,
                                isRecordsWorkflowContentPage(contentPage.slug()) ? RECORDS_CONTENT_REVISION_DATE : ""
                        ))
                ));
            }
        }

        for (StateProfile state : researchDataService.getPublicStateProfiles()) {
            if (publishingPolicyService.isIndexableStateGuide(state)) {
                entries.add(entry(
                        seoService.absoluteUrl("/septic-system-cost-calculator/" + state.slug() + "/"),
                        statePageLastMod(state)
                ));
            }
        }

        for (StateMoneyPage stateMoneyPage : researchDataService.getPublicStateMoneyPages()) {
            researchDataService.findStateByCode(stateMoneyPage.stateCode())
                    .filter(state -> !stateMoneyPage.isCanonicalAlias())
                    .filter(state -> publishingPolicyService.isIndexableStateMoneyPage(stateMoneyPage, state))
                    .map(StateProfile::slug)
                    .map(stateMoneyPage::path)
                    .map(seoService::absoluteUrl)
                    .ifPresent(url -> entries.add(entry(
                            url,
                            researchDataService.findStateByCode(stateMoneyPage.stateCode())
                                    .map(state -> stateMoneyPageLastMod(stateMoneyPage, state))
                                    .orElse("")
                    )));
        }

        return renderUrlSet(entries);
    }

    public String countySitemapXml() {
        List<SitemapEntry> entries = new ArrayList<>();
        addCountyRecordsEntries(entries);
        return renderUrlSet(entries);
    }

    private void addCountyRecordsEntries(List<SitemapEntry> entries) {
        for (CountyRecordsPage countyPage : researchDataService.getPublicCountyRecordsPages()) {
            researchDataService.findStateByCode(countyPage.stateCode())
                    .ifPresent(state -> entries.add(entry(
                            seoService.absoluteUrl(countyPage.path(state.slug())),
                            countyRecordsPageLastMod(countyPage, state)
                    )));
        }
    }

    private String renderUrlSet(List<SitemapEntry> entries) {
        StringBuilder xml = new StringBuilder();
        xml.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
        xml.append("<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\" xmlns:image=\"http://www.google.com/schemas/sitemap-image/1.1\">\n");
        for (SitemapEntry entry : entries.stream().distinct().sorted((left, right) -> left.url().compareTo(right.url())).toList()) {
            xml.append("  <url><loc>").append(entry.url()).append("</loc>");
            if (entry.lastMod() != null && !entry.lastMod().isBlank()) {
                xml.append("<lastmod>").append(entry.lastMod()).append("</lastmod>");
            }
            for (String pagePath : List.of("/septic-as-built-records/", "/how-to-read-septic-as-built/")) {
                if (entry.url().endsWith(pagePath)) {
                    String origin = entry.url().substring(0, entry.url().length() - pagePath.length());
                    xml.append("<image:image><image:loc>").append(origin)
                            .append("/images/guides/septic-as-built-dimensions-explained.webp")
                            .append("</image:loc></image:image>");
                }
            }
            xml.append("</url>\n");
        }
        xml.append("</urlset>\n");
        return xml.toString();
    }

    private SitemapEntry entry(String url, String lastMod) {
        return new SitemapEntry(url, lastMod);
    }

    private String stateMoneyPageLastMod(StateMoneyPage stateMoneyPage, StateProfile state) {
        Stream<String> pageAndStateDates = Stream.of(
                stateMoneyPage.updatedAt(),
                stateMoneyPage.reviewedAt(),
                state.lastVerifiedAt(),
                materialRevision(stateMoneyPage.path(state.slug())),
                "septic-records-checklist".equals(stateMoneyPage.contentSlug())
                        ? STATE_RECORDS_REVISION_DATE
                        : SHARED_WORKFLOW_REVISION_DATE,
                hasSearchIntentHandoff(stateMoneyPage, state)
                        ? SEARCH_INTENT_HANDOFF_REVISION_DATE
                        : ""
        );
        Stream<String> sourceDates = researchDataService.getSources(stateMoneyPage.officialSourceIds()).stream()
                .map(SourceRecord::contentVerifiedAt);
        return latestValidDate(Stream.concat(pageAndStateDates, sourceDates));
    }

    private String countyRecordsPageLastMod(CountyRecordsPage countyPage, StateProfile state) {
        return latestValidDate(Stream.of(
                countyContentQualityService.effectiveUpdatedAt(countyPage),
                COUNTY_RECORDS_REVISION_DATE,
                "NC".equals(countyPage.stateCode()) || "TN".equals(countyPage.stateCode())
                        ? NC_TN_COUNTY_GOALS_REVISION_DATE : "",
                materialRevision(countyPage.path(state.slug())),
                countyPage.searchGuide() == null ? "" : countyPage.searchGuide().reviewedAt(),
                researchDataService.findSearchResponseTarget(
                                "county_records",
                                countyPage.stateCode() + "::" + countyPage.countySlug()
                        ).isPresent()
                        ? SEARCH_INTENT_HANDOFF_REVISION_DATE
                        : ""
        ));
    }

    private boolean hasSearchIntentHandoff(StateMoneyPage stateMoneyPage, StateProfile state) {
        if (researchDataService.findSearchResponseTarget(
                "state_workflow",
                state.stateCode() + "::" + stateMoneyPage.contentSlug()
        ).isPresent()) {
            return true;
        }
        return "septic-records-checklist".equals(stateMoneyPage.contentSlug())
                && researchDataService.findSearchResponseTarget("state_records", state.stateCode()).isPresent();
    }

    private boolean isRecordsWorkflowContentPage(String slug) {
        return switch (slug) {
            case "official-septic-lookup-tools",
                    "tdec-septic-records",
                    "north-carolina-septic-permit-lookup",
                    "texas-ossf-records-search",
                    "florida-ostds-permit-lookup",
                    "dhec-septic-permit-lookup",
                    "how-to-find-septic-records-online",
                    "septic-records-by-county",
                    "septic-permit-search-by-address",
                    "septic-permit-lookup",
                    "septic-as-built-records",
                    "septic-tank-location-records" -> true;
            default -> false;
        };
    }

    private String materialRevision(String path) {
        return MATERIAL_PAGE_REVISIONS.getOrDefault(path, "");
    }

    private String statePageLastMod(StateProfile state) {
        return latestValidDate(Stream.of(
                state.lastVerifiedAt(),
                SHARED_WORKFLOW_REVISION_DATE,
                materialRevision("/septic-system-cost-calculator/" + state.slug() + "/")
        ));
    }

    private String latestValidDate(Stream<String> dates) {
        return dates.filter(this::isIsoDate)
                .max(String::compareTo)
                .orElse("");
    }

    private boolean isIsoDate(String value) {
        if (value == null || value.isBlank()) {
            return false;
        }
        try {
            LocalDate.parse(value);
            return true;
        } catch (java.time.format.DateTimeParseException exception) {
            return false;
        }
    }

    private record SitemapEntry(String url, String lastMod) {
    }
}
