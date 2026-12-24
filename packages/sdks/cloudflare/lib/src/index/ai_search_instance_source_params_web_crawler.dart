// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_source_params_web_crawler_discover_options.dart';
import 'ai_search_instance_source_params_web_crawler_parse_options.dart';

class const AiSearchInstanceSourceParamsWebCrawler({
  /// Options for parse*type 'discover', where Browser Run discovers URLs through link following and sitemaps. Ignored for 'sitemap'.
  final pulumi.Input<AiSearchInstanceSourceParamsWebCrawlerDiscoverOptions?>?
  discoverOptions,
  final pulumi.Input<AiSearchInstanceSourceParamsWebCrawlerParseOptions?>?
  parseOptions,

  /// How the crawler finds URLs. 'sitemap' reads XML sitemaps; 'discover' follows links recursively and requires the source to belong to a Verified zone on this account.
  /// Available values: "sitemap", "discover".
  final pulumi.Input<String?>? parseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceSourceParamsWebCrawlerDiscoverOptions,
            Map<String, dynamic>
          >(discoverOptions, (value) => value.toMap()),
      'parseOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceSourceParamsWebCrawlerParseOptions,
            Map<String, dynamic>
          >(parseOptions, (value) => value.toMap()),
      'parseType': ?parseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverOptions: pulumi.decodeOptionalObjectInput(
        map['discoverOptions'],
        AiSearchInstanceSourceParamsWebCrawlerDiscoverOptions.fromMap,
      ),
      parseOptions: pulumi.decodeOptionalObjectInput(
        map['parseOptions'],
        AiSearchInstanceSourceParamsWebCrawlerParseOptions.fromMap,
      ),
      parseType: pulumi.decodeOptionalInput(
        map['parseType'],
        pulumi.decodeString,
      ),
    );
  }
}
