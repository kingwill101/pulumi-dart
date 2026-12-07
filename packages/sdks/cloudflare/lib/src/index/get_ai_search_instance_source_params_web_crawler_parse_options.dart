// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_ai_search_instance_source_params_web_crawler_parse_options_content_selector.dart';

class GetAiSearchInstanceSourceParamsWebCrawlerParseOptions {
  /// Page load event Browser Rendering waits for before capturing content. Defaults to `networkidle2` when omitted. Use `load` or `domcontentloaded` for pages that keep network connections open and never reach network idle. Ignored when `useBrowserRendering` is false.
  /// Available values: "load", "domcontentloaded", "networkidle0", "networkidle2".
  final pulumi.Input<String> browserRenderingWaitUntil;
  /// List of path-to-selector mappings for extracting specific content from crawled pages. Each entry pairs a URL glob pattern with a CSS selector. The first matching path wins. The crawler stores and indexes only the matched HTML fragment. Omit the field to disable content selection; the API rejects empty arrays.
  final pulumi.Input<List<GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector>> contentSelectors;
  /// Up to 5 custom HTTP headers sent with each crawl request. Names must use RFC-7230 token characters, excluding spaces, colons, and control characters. Values must use HTAB and printable ASCII only, excluding CR and LF.
  final pulumi.Input<Map<String, String>> includeHeaders;
  final pulumi.Input<bool> includeImages;
  /// List of specific sitemap URLs to use for crawling. Only valid when parseType is 'sitemap'.
  final pulumi.Input<List<String>> specificSitemaps;
  final pulumi.Input<bool> useBrowserRendering;

  /// Creates a new [GetAiSearchInstanceSourceParamsWebCrawlerParseOptions].
  /// [browserRenderingWaitUntil] Page load event Browser Rendering waits for before capturing content. Defaults to `networkidle2` when omitted. Use `load` or `domcontentloaded` for pages that keep network connections open and never reach network idle. Ignored when `useBrowserRendering` is false.
  /// [contentSelectors] List of path-to-selector mappings for extracting specific content from crawled pages. Each entry pairs a URL glob pattern with a CSS selector. The first matching path wins. The crawler stores and indexes only the matched HTML fragment. Omit the field to disable content selection; the API rejects empty arrays.
  /// [includeHeaders] Up to 5 custom HTTP headers sent with each crawl request. Names must use RFC-7230 token characters, excluding spaces, colons, and control characters. Values must use HTAB and printable ASCII only, excluding CR and LF.
  /// [includeImages] Required.
  /// [specificSitemaps] List of specific sitemap URLs to use for crawling. Only valid when parseType is 'sitemap'.
  /// [useBrowserRendering] Required.
  const GetAiSearchInstanceSourceParamsWebCrawlerParseOptions({
    required this.browserRenderingWaitUntil,
    required this.contentSelectors,
    required this.includeHeaders,
    required this.includeImages,
    required this.specificSitemaps,
    required this.useBrowserRendering,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserRenderingWaitUntil': browserRenderingWaitUntil,
      'contentSelectors': pulumi.Input.mapInputValue<List<GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector>, List<Map<String, dynamic>>>(contentSelectors, (value) => pulumi.Input.encodeList<GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector, Map<String, dynamic>>(value, (value) => value.toMap())),
      'includeHeaders': includeHeaders,
      'includeImages': includeImages,
      'specificSitemaps': specificSitemaps,
      'useBrowserRendering': useBrowserRendering,
    };
  }

  factory GetAiSearchInstanceSourceParamsWebCrawlerParseOptions.fromMap(Map<String, dynamic> map) {
    return GetAiSearchInstanceSourceParamsWebCrawlerParseOptions(
      browserRenderingWaitUntil: pulumi.Input.fromValue(map['browserRenderingWaitUntil'] as String),
      contentSelectors: pulumi.Input.fromValue(pulumi.Input.decodeList<GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector>(map['contentSelectors']!, (value) => GetAiSearchInstanceSourceParamsWebCrawlerParseOptionsContentSelector.fromMap((value as Map).cast<String, dynamic>()))),
      includeHeaders: pulumi.Input.fromValue((map['includeHeaders'] as Map).cast<String, String>()),
      includeImages: pulumi.Input.fromValue(map['includeImages'] as bool),
      specificSitemaps: pulumi.Input.fromValue((map['specificSitemaps'] as List).cast<String>()),
      useBrowserRendering: pulumi.Input.fromValue(map['useBrowserRendering'] as bool),
    );
  }
}
