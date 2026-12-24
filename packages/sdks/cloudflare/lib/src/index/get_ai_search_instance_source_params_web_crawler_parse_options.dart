// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_source_params_web_crawler_parse_options_content_selector.dart';

class const GetAiSearchInstanceSourceParamsWebCrawlerParseOptions({
  /// Page load event Browser Rendering waits for before capturing content. Defaults to `networkidle2` when omitted. Use `load` or `domcontentloaded` for pages that keep network connections open and never reach network idle. Ignored when `useBrowserRendering` is false.
  /// Available values: "load", "domcontentloaded", "networkidle0", "networkidle2".
  required final pulumi.Input<String> browserRenderingWaitUntil,

  /// List of path-to-selector mappings for extracting specific content from crawled pages. Each entry pairs a URL glob pattern with a CSS selector. The first matching path wins. The crawler stores and indexes only the matched HTML fragment. Omit the field to disable content selection; the API rejects empty arrays.
  required final pulumi.Input<
    List<GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector>
  >
  contentSelectors,

  /// Up to 5 custom HTTP headers sent with each crawl request. Names must use RFC-7230 token characters, excluding spaces, colons, and control characters. Values must use HTAB and printable ASCII only, excluding CR and LF.
  required final pulumi.Input<Map<String, String>> includeHeaders,
  required final pulumi.Input<bool> includeImages,

  /// List of specific sitemap URLs to use for crawling. Only valid when parseType is 'sitemap'.
  required final pulumi.Input<List<String>> specificSitemaps,
  required final pulumi.Input<bool> useBrowserRendering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserRenderingWaitUntil': browserRenderingWaitUntil,
      'contentSelectors':
          pulumi.Input.mapInputValue<
            List<
              GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector
            >,
            List<Map<String, dynamic>>
          >(
            contentSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includeHeaders': includeHeaders,
      'includeImages': includeImages,
      'specificSitemaps': specificSitemaps,
      'useBrowserRendering': useBrowserRendering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserRenderingWaitUntil: pulumi.decodeInput(
        map['browserRenderingWaitUntil'],
        pulumi.decodeString,
      ),
      contentSelectors: pulumi.decodeInput(
        map['contentSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector
              .fromMap,
        ),
      ),
      includeHeaders: pulumi.decodeInput(
        map['includeHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      includeImages: pulumi.decodeInput(
        map['includeImages'],
        pulumi.decodeBool,
      ),
      specificSitemaps: pulumi.decodeInput(
        map['specificSitemaps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useBrowserRendering: pulumi.decodeInput(
        map['useBrowserRendering'],
        pulumi.decodeBool,
      ),
    );
  }
}
