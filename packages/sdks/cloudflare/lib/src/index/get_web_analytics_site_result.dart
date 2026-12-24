// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_web_analytics_site_filter.dart';
import 'get_web_analytics_site_rule.dart';
import 'get_web_analytics_site_ruleset.dart';

/// Result data returned by getWebAnalyticsSite.
class const GetWebAnalyticsSiteResult({
  /// Identifier.
  final String? accountId,

  /// If enabled, the JavaScript snippet is automatically injected for orange-clouded sites.
  final bool? autoInstall,
  final String? created,
  final GetWebAnalyticsSiteFilter? filter,

  /// Identifier.
  final String? id,

  /// A list of rules.
  final List<GetWebAnalyticsSiteRule>? rules,
  final GetWebAnalyticsSiteRuleset? ruleset,

  /// Identifier.
  final String? siteId,

  /// The Web Analytics site identifier.
  final String? siteTag,

  /// The Web Analytics site token.
  final String? siteToken,

  /// Encoded JavaScript snippet.
  final String? snippet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'autoInstall': ?autoInstall,
      'created': ?created,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWebAnalyticsSiteRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ruleset': ?ruleset?.toMap(),
      'siteId': ?siteId,
      'siteTag': ?siteTag,
      'siteToken': ?siteToken,
      'snippet': ?snippet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      autoInstall: pulumi.decodeOptional(map['autoInstall'], pulumi.decodeBool),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWebAnalyticsSiteFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetWebAnalyticsSiteRule.fromMap),
      ),
      ruleset: pulumi.decodeNullableObject(
        map['ruleset'],
        GetWebAnalyticsSiteRuleset.fromMap,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      siteTag: pulumi.decodeOptional(map['siteTag'], pulumi.decodeString),
      siteToken: pulumi.decodeOptional(map['siteToken'], pulumi.decodeString),
      snippet: pulumi.decodeOptional(map['snippet'], pulumi.decodeString),
    );
  }
}
