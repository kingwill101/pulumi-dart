// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_rule_action.dart';
import 'get_email_routing_rule_filter.dart';
import 'get_email_routing_rule_matcher.dart';

/// Result data returned by getEmailRoutingRule.
class const GetEmailRoutingRuleResult({
  /// List actions patterns.
  final List<GetEmailRoutingRuleAction>? actions,

  /// Routing rule status.
  final bool? enabled,
  final GetEmailRoutingRuleFilter? filter,

  /// Routing rule identifier.
  final String? id,

  /// Matching patterns to forward to your actions. Creating or updating a rule requires exactly one matcher.
  final List<GetEmailRoutingRuleMatcher>? matchers,

  /// Routing rule name.
  final String? name,

  /// Priority of the routing rule.
  final double? priority,

  /// Routing rule identifier.
  final String? ruleIdentifier,

  /// Who manages the rule. `api` covers dashboard, generic API, and Terraform;
  /// `wrangler` means the rule is managed by a Worker's wrangler.jsonc. Defaults
  /// to `api` when omitted on write.
  /// Available values: "api", "wrangler".
  final String? source,

  /// Routing rule tag. (Deprecated, replaced by routing rule identifier)
  final String? tag,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailRoutingRuleAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'matchers': ?switch (matchers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailRoutingRuleMatcher,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'priority': ?priority,
      'ruleIdentifier': ?ruleIdentifier,
      'source': ?source,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GetEmailRoutingRuleAction.fromMap),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailRoutingRuleFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchers: pulumi.decodeOptional(
        map['matchers'],
        (value) =>
            pulumi.decodeObjectList(value, GetEmailRoutingRuleMatcher.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      ruleIdentifier: pulumi.decodeOptional(
        map['ruleIdentifier'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
