// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_source_params_web_crawler_discover_options.dart';
import 'get_ai_search_instances_result_source_params_web_crawler_parse_options.dart';

class const GetAiSearchInstancesResultSourceParamsWebCrawler({
  required final pulumi.Input<
    GetAiSearchInstancesResultSourceParamsWebCrawlerDiscoverOptions
  >
  discoverOptions,
  required final pulumi.Input<
    GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptions
  >
  parseOptions,

  /// Available values: "sitemap", "discover".
  required final pulumi.Input<String> parseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultSourceParamsWebCrawlerDiscoverOptions,
            Map<String, dynamic>
          >(discoverOptions, (value) => value.toMap()),
      'parseOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptions,
            Map<String, dynamic>
          >(parseOptions, (value) => value.toMap()),
      'parseType': parseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverOptions: pulumi.decodeObjectInput(
        map['discoverOptions'],
        GetAiSearchInstancesResultSourceParamsWebCrawlerDiscoverOptions.fromMap,
      ),
      parseOptions: pulumi.decodeObjectInput(
        map['parseOptions'],
        GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptions.fromMap,
      ),
      parseType: pulumi.decodeInput(map['parseType'], pulumi.decodeString),
    );
  }
}
