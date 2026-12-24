// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_routing_rule_action.dart';
import 'email_routing_rule_matcher.dart';

/// Input properties used for looking up and filtering EmailRoutingRule resources.
class const EmailRoutingRuleState({
  /// List actions patterns.
  final pulumi.Input<List<EmailRoutingRuleAction>?>? actions,

  /// Routing rule status.
  final pulumi.Input<bool?>? enabled,

  /// Matching patterns to forward to your actions. Creating or updating a rule requires exactly one matcher.
  final pulumi.Input<List<EmailRoutingRuleMatcher>?>? matchers,

  /// Routing rule name.
  final pulumi.Input<String?>? name,

  /// Public tag (script_tag) of the Worker that owns this rule. Required when
  /// `source` is `wrangler`.
  final pulumi.Input<String?>? ownerWorkerTag,

  /// Priority of the routing rule.
  final pulumi.Input<double?>? priority,

  /// Who manages the rule. `api` covers dashboard, generic API, and Terraform;
  /// `wrangler` means the rule is managed by a Worker's wrangler.jsonc. Defaults
  /// to `api` when omitted on write.
  /// Available values: "api", "wrangler".
  final pulumi.Input<String?>? source,

  /// Routing rule tag. (Deprecated, replaced by routing rule identifier)
  final pulumi.Input<String?>? tag,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailRoutingRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  EmailRoutingRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'matchers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailRoutingRuleMatcher>,
            List<Map<String, dynamic>>
          >(
            matchers,
            (value) =>
                pulumi.Input.encodeList<
                  EmailRoutingRuleMatcher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'ownerWorkerTag': ?ownerWorkerTag,
      'priority': ?priority,
      'source': ?source,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, EmailRoutingRuleAction.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      matchers: pulumi.decodeOptionalInput(
        map['matchers'],
        (value) =>
            pulumi.decodeObjectList(value, EmailRoutingRuleMatcher.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerWorkerTag: pulumi.decodeOptionalInput(
        map['ownerWorkerTag'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
