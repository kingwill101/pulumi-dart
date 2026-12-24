// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_source_params_web_crawler_parse_options_content_selector.dart';

class const AiSearchInstanceSourceParamsWebCrawlerParseOptions({
  /// Page load event Browser Rendering waits for before capturing content. Defaults to `networkidle2` when omitted. Use `load` or `domcontentloaded` for pages that keep network connections open and never reach network idle. Ignored when `useBrowserRendering` is false.
  /// Available values: "load", "domcontentloaded", "networkidle0", "networkidle2".
  final pulumi.Input<String?>? browserRenderingWaitUntil,

  /// List of path-to-selector mappings for extracting specific content from crawled pages. Each entry pairs a URL glob pattern with a CSS selector. The first matching path wins. The crawler stores and indexes only the matched HTML fragment. Omit the field to disable content selection; the API rejects empty arrays.
  final pulumi.Input<
    List<AiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector>?
  >?
  contentSelectors,

  /// Up to 5 custom HTTP headers sent with each crawl request. Names must use RFC-7230 token characters, excluding spaces, colons, and control characters. Values must use HTAB and printable ASCII only, excluding CR and LF.
  final pulumi.Input<Map<String, String>?>? includeHeaders,
  final pulumi.Input<bool?>? includeImages,

  /// List of specific sitemap URLs to use for crawling. Only valid when parseType is 'sitemap'.
  final pulumi.Input<List<String>?>? specificSitemaps,
  final pulumi.Input<bool?>? useBrowserRendering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserRenderingWaitUntil': ?browserRenderingWaitUntil,
      'contentSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector
            >,
            List<Map<String, dynamic>>
          >(
            contentSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  AiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includeHeaders': ?includeHeaders,
      'includeImages': ?includeImages,
      'specificSitemaps': ?specificSitemaps,
      'useBrowserRendering': ?useBrowserRendering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserRenderingWaitUntil: pulumi.decodeOptionalInput(
        map['browserRenderingWaitUntil'],
        pulumi.decodeString,
      ),
      contentSelectors: pulumi.decodeOptionalInput(
        map['contentSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          AiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector
              .fromMap,
        ),
      ),
      includeHeaders: pulumi.decodeOptionalInput(
        map['includeHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      includeImages: pulumi.decodeOptionalInput(
        map['includeImages'],
        pulumi.decodeBool,
      ),
      specificSitemaps: pulumi.decodeOptionalInput(
        map['specificSitemaps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useBrowserRendering: pulumi.decodeOptionalInput(
        map['useBrowserRendering'],
        pulumi.decodeBool,
      ),
    );
  }
}
