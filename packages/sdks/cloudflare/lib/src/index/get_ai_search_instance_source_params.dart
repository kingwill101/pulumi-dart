// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_ai_search_instance_source_params_d1.dart';
import 'get_ai_search_instance_source_params_web_crawler.dart';

class GetAiSearchInstanceSourceParams {
  /// D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  final pulumi.Input<GetAiSearchInstanceSourceParamsD1> d1;
  /// List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>> excludeItems;
  /// List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>> includeItems;
  final pulumi.Input<String> prefix;
  final pulumi.Input<String> r2Jurisdiction;
  final pulumi.Input<GetAiSearchInstanceSourceParamsWebCrawler> webCrawler;

  /// Creates a new [GetAiSearchInstanceSourceParams].
  /// [d1] D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  /// [excludeItems] List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  /// [includeItems] List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  /// [prefix] Required.
  /// [r2Jurisdiction] Required.
  /// [webCrawler] Required.
  const GetAiSearchInstanceSourceParams({
    required this.d1,
    required this.excludeItems,
    required this.includeItems,
    required this.prefix,
    required this.r2Jurisdiction,
    required this.webCrawler,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'd1': pulumi.Input.mapInputValue<GetAiSearchInstanceSourceParamsD1, Map<String, dynamic>>(d1, (value) => value.toMap()),
      'excludeItems': excludeItems,
      'includeItems': includeItems,
      'prefix': prefix,
      'r2Jurisdiction': r2Jurisdiction,
      'webCrawler': pulumi.Input.mapInputValue<GetAiSearchInstanceSourceParamsWebCrawler, Map<String, dynamic>>(webCrawler, (value) => value.toMap()),
    };
  }

  factory GetAiSearchInstanceSourceParams.fromMap(Map<String, dynamic> map) {
    return GetAiSearchInstanceSourceParams(
      d1: pulumi.Input.fromValue(GetAiSearchInstanceSourceParamsD1.fromMap((map['d1']! as Map).cast<String, dynamic>())),
      excludeItems: pulumi.Input.fromValue((map['excludeItems'] as List).cast<String>()),
      includeItems: pulumi.Input.fromValue((map['includeItems'] as List).cast<String>()),
      prefix: pulumi.Input.fromValue(map['prefix'] as String),
      r2Jurisdiction: pulumi.Input.fromValue(map['r2Jurisdiction'] as String),
      webCrawler: pulumi.Input.fromValue(GetAiSearchInstanceSourceParamsWebCrawler.fromMap((map['webCrawler']! as Map).cast<String, dynamic>())),
    );
  }
}
