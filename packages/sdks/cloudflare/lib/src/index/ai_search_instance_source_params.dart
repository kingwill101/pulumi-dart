// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_source_params_d1.dart';
import 'ai_search_instance_source_params_web_crawler.dart';

class const AiSearchInstanceSourceParams({
  /// D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  final pulumi.Input<AiSearchInstanceSourceParamsD1?>? d1,

  /// List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>?>? excludeItems,

  /// List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>?>? includeItems,
  final pulumi.Input<String?>? prefix,
  final pulumi.Input<String?>? r2Jurisdiction,
  final pulumi.Input<AiSearchInstanceSourceParamsWebCrawler?>? webCrawler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'd1':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceSourceParamsD1,
            Map<String, dynamic>
          >(d1, (value) => value.toMap()),
      'excludeItems': ?excludeItems,
      'includeItems': ?includeItems,
      'prefix': ?prefix,
      'r2Jurisdiction': ?r2Jurisdiction,
      'webCrawler':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceSourceParamsWebCrawler,
            Map<String, dynamic>
          >(webCrawler, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      d1: pulumi.decodeOptionalObjectInput(
        map['d1'],
        AiSearchInstanceSourceParamsD1.fromMap,
      ),
      excludeItems: pulumi.decodeOptionalInput(
        map['excludeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeItems: pulumi.decodeOptionalInput(
        map['includeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      r2Jurisdiction: pulumi.decodeOptionalInput(
        map['r2Jurisdiction'],
        pulumi.decodeString,
      ),
      webCrawler: pulumi.decodeOptionalObjectInput(
        map['webCrawler'],
        AiSearchInstanceSourceParamsWebCrawler.fromMap,
      ),
    );
  }
}
