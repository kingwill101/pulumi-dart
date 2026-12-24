// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_source_params_d1.dart';
import 'get_ai_search_instance_source_params_web_crawler.dart';

class const GetAiSearchInstanceSourceParams({
  /// D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  required final pulumi.Input<GetAiSearchInstanceSourceParamsD1> d1,

  /// List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  required final pulumi.Input<List<String>> excludeItems,

  /// List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  required final pulumi.Input<List<String>> includeItems,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<String> r2Jurisdiction,
  required final pulumi.Input<GetAiSearchInstanceSourceParamsWebCrawler>
  webCrawler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'd1':
          pulumi.Input.mapInputValue<
            GetAiSearchInstanceSourceParamsD1,
            Map<String, dynamic>
          >(d1, (value) => value.toMap()),
      'excludeItems': excludeItems,
      'includeItems': includeItems,
      'prefix': prefix,
      'r2Jurisdiction': r2Jurisdiction,
      'webCrawler':
          pulumi.Input.mapInputValue<
            GetAiSearchInstanceSourceParamsWebCrawler,
            Map<String, dynamic>
          >(webCrawler, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      d1: pulumi.decodeObjectInput(
        map['d1'],
        GetAiSearchInstanceSourceParamsD1.fromMap,
      ),
      excludeItems: pulumi.decodeInput(
        map['excludeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeItems: pulumi.decodeInput(
        map['includeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      r2Jurisdiction: pulumi.decodeInput(
        map['r2Jurisdiction'],
        pulumi.decodeString,
      ),
      webCrawler: pulumi.decodeObjectInput(
        map['webCrawler'],
        GetAiSearchInstanceSourceParamsWebCrawler.fromMap,
      ),
    );
  }
}
