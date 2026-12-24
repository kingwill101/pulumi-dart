// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_source_params_web_crawler_discover_options.dart';
import 'get_ai_search_instance_source_params_web_crawler_parse_options.dart';

class const GetAiSearchInstanceSourceParamsWebCrawler({
  /// Options for parse*type 'discover', where Browser Run discovers URLs through link following and sitemaps. Ignored for 'sitemap'.
  required final pulumi.Input<
    GetAiSearchInstanceSourceParamsWebCrawlerDiscoverOptions
  >
  discoverOptions,
  required final pulumi.Input<
    GetAiSearchInstanceSourceParamsWebCrawlerParseOptions
  >
  parseOptions,

  /// How the crawler finds URLs. 'sitemap' reads XML sitemaps; 'discover' follows links recursively and requires the source to belong to a Verified zone on this account.
  /// Available values: "sitemap", "discover".
  required final pulumi.Input<String> parseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstanceSourceParamsWebCrawlerDiscoverOptions,
            Map<String, dynamic>
          >(discoverOptions, (value) => value.toMap()),
      'parseOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstanceSourceParamsWebCrawlerParseOptions,
            Map<String, dynamic>
          >(parseOptions, (value) => value.toMap()),
      'parseType': parseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverOptions: pulumi.decodeObjectInput(
        map['discoverOptions'],
        GetAiSearchInstanceSourceParamsWebCrawlerDiscoverOptions.fromMap,
      ),
      parseOptions: pulumi.decodeObjectInput(
        map['parseOptions'],
        GetAiSearchInstanceSourceParamsWebCrawlerParseOptions.fromMap,
      ),
      parseType: pulumi.decodeInput(map['parseType'], pulumi.decodeString),
    );
  }
}
