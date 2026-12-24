// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_web_analytics_sites_result_rule.dart';
import 'get_web_analytics_sites_result_ruleset.dart';

class const GetWebAnalyticsSitesResult({
  /// If enabled, the JavaScript snippet is automatically injected for orange-clouded sites.
  required final pulumi.Input<bool> autoInstall,
  required final pulumi.Input<String> created,

  /// The Web Analytics site identifier.
  required final pulumi.Input<String> id,

  /// A list of rules.
  required final pulumi.Input<List<GetWebAnalyticsSitesResultRule>> rules,
  required final pulumi.Input<GetWebAnalyticsSitesResultRuleset> ruleset,

  /// The Web Analytics site identifier.
  required final pulumi.Input<String> siteTag,

  /// The Web Analytics site token.
  required final pulumi.Input<String> siteToken,

  /// Encoded JavaScript snippet.
  required final pulumi.Input<String> snippet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoInstall': autoInstall,
      'created': created,
      'id': id,
      'rules':
          pulumi.Input.mapInputValue<
            List<GetWebAnalyticsSitesResultRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetWebAnalyticsSitesResultRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleset':
          pulumi.Input.mapInputValue<
            GetWebAnalyticsSitesResultRuleset,
            Map<String, dynamic>
          >(ruleset, (value) => value.toMap()),
      'siteTag': siteTag,
      'siteToken': siteToken,
      'snippet': snippet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoInstall: pulumi.decodeInput(map['autoInstall'], pulumi.decodeBool),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWebAnalyticsSitesResultRule.fromMap,
        ),
      ),
      ruleset: pulumi.decodeObjectInput(
        map['ruleset'],
        GetWebAnalyticsSitesResultRuleset.fromMap,
      ),
      siteTag: pulumi.decodeInput(map['siteTag'], pulumi.decodeString),
      siteToken: pulumi.decodeInput(map['siteToken'], pulumi.decodeString),
      snippet: pulumi.decodeInput(map['snippet'], pulumi.decodeString),
    );
  }
}
