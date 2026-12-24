// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_source_params_web_crawler_parse_options_content_selector.dart';

class const GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptions({
  /// Available values: "load", "domcontentloaded", "networkidle0", "networkidle2".
  required final pulumi.Input<String> browserRenderingWaitUntil,
  required final pulumi.Input<
    List<
      GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptionsContentSelector
    >
  >
  contentSelectors,
  required final pulumi.Input<Map<String, String>> includeHeaders,
  required final pulumi.Input<bool> includeImages,
  required final pulumi.Input<List<String>> specificSitemaps,
  required final pulumi.Input<bool> useBrowserRendering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserRenderingWaitUntil': browserRenderingWaitUntil,
      'contentSelectors':
          pulumi.Input.mapInputValue<
            List<
              GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptionsContentSelector
            >,
            List<Map<String, dynamic>>
          >(
            contentSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptionsContentSelector,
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
          GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptionsContentSelector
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
