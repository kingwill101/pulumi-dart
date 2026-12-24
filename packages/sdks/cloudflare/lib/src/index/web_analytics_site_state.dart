// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_analytics_site_rule.dart';
import 'web_analytics_site_ruleset.dart';

/// Input properties used for looking up and filtering WebAnalyticsSite resources.
class const WebAnalyticsSiteState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// If enabled, the JavaScript snippet is automatically injected for orange-clouded sites.
  final pulumi.Input<bool?>? autoInstall,
  final pulumi.Input<String?>? created,

  /// Enables or disables RUM. This option can be used only when autoInstall is set to true.
  final pulumi.Input<bool?>? enabled,

  /// The hostname to use for gray-clouded sites.
  final pulumi.Input<String?>? host,

  /// If enabled, the JavaScript snippet will not be injected for visitors from the EU.
  final pulumi.Input<bool?>? lite,

  /// A list of rules.
  final pulumi.Input<List<WebAnalyticsSiteRule>?>? rules,
  final pulumi.Input<WebAnalyticsSiteRuleset?>? ruleset,

  /// The Web Analytics site identifier.
  final pulumi.Input<String?>? siteTag,

  /// The Web Analytics site token.
  final pulumi.Input<String?>? siteToken,

  /// Encoded JavaScript snippet.
  final pulumi.Input<String?>? snippet,

  /// The zone identifier.
  final pulumi.Input<String?>? zoneTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'autoInstall': ?autoInstall,
      'created': ?created,
      'enabled': ?enabled,
      'host': ?host,
      'lite': ?lite,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAnalyticsSiteRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  WebAnalyticsSiteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleset':
          ?pulumi.Input.mapOptionalInputValue<
            WebAnalyticsSiteRuleset,
            Map<String, dynamic>
          >(ruleset, (value) => value.toMap()),
      'siteTag': ?siteTag,
      'siteToken': ?siteToken,
      'snippet': ?snippet,
      'zoneTag': ?zoneTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      autoInstall: pulumi.decodeOptionalInput(
        map['autoInstall'],
        pulumi.decodeBool,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      lite: pulumi.decodeOptionalInput(map['lite'], pulumi.decodeBool),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, WebAnalyticsSiteRule.fromMap),
      ),
      ruleset: pulumi.decodeOptionalObjectInput(
        map['ruleset'],
        WebAnalyticsSiteRuleset.fromMap,
      ),
      siteTag: pulumi.decodeOptionalInput(map['siteTag'], pulumi.decodeString),
      siteToken: pulumi.decodeOptionalInput(
        map['siteToken'],
        pulumi.decodeString,
      ),
      snippet: pulumi.decodeOptionalInput(map['snippet'], pulumi.decodeString),
      zoneTag: pulumi.decodeOptionalInput(map['zoneTag'], pulumi.decodeString),
    );
  }
}
