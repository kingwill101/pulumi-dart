// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'ai_search_instance_source_params_d1.dart';
import 'ai_search_instance_source_params_web_crawler.dart';

class AiSearchInstanceSourceParams {
  /// D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  final pulumi.Input<AiSearchInstanceSourceParamsD1?>? d1;
  /// List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>?>? excludeItems;
  /// List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  final pulumi.Input<List<String>?>? includeItems;
  final pulumi.Input<String?>? prefix;
  final pulumi.Input<String?>? r2Jurisdiction;
  final pulumi.Input<AiSearchInstanceSourceParamsWebCrawler?>? webCrawler;

  /// Creates a new [AiSearchInstanceSourceParams].
  /// [d1] D1 source configuration. Required when creating a d1 instance and ignored for other types. For d1, include*items and exclude*items match each row's item key, `&lt;id&gt;.md`; a submitted source*params replaces both lists (an omitted list is cleared), so omit source*params to keep them.
  /// [excludeItems] List of path patterns to exclude. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /admin/** matches /admin/users and /admin/settings/advanced). Most accounts have a limit of 10 rules; contact support to raise it.
  /// [includeItems] List of path patterns to include. Uses micromatch glob syntax: * matches within a path segment, ** matches across path segments (e.g., /blog/** matches /blog/post and /blog/2024/post). Most accounts have a limit of 10 rules; contact support to raise it.
  /// [prefix] Optional.
  /// [r2Jurisdiction] Optional.
  /// [webCrawler] Optional.
  const AiSearchInstanceSourceParams({
    this.d1,
    this.excludeItems,
    this.includeItems,
    this.prefix,
    this.r2Jurisdiction,
    this.webCrawler,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'd1': ?pulumi.Input.mapOptionalInputValue<AiSearchInstanceSourceParamsD1, Map<String, dynamic>>(d1, (value) => value.toMap()),
      'excludeItems': ?excludeItems,
      'includeItems': ?includeItems,
      'prefix': ?prefix,
      'r2Jurisdiction': ?r2Jurisdiction,
      'webCrawler': ?pulumi.Input.mapOptionalInputValue<AiSearchInstanceSourceParamsWebCrawler, Map<String, dynamic>>(webCrawler, (value) => value.toMap()),
    };
  }

  factory AiSearchInstanceSourceParams.fromMap(Map<String, dynamic> map) {
    return AiSearchInstanceSourceParams(
      d1: (() { final guardedValue = map['d1']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiSearchInstanceSourceParamsD1.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      excludeItems: (() { final guardedValue = map['excludeItems']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      includeItems: (() { final guardedValue = map['includeItems']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      prefix: (() { final guardedValue = map['prefix']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      r2Jurisdiction: (() { final guardedValue = map['r2Jurisdiction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      webCrawler: (() { final guardedValue = map['webCrawler']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AiSearchInstanceSourceParamsWebCrawler.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
