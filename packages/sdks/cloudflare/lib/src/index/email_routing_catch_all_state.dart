// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_routing_catch_all_action.dart';
import 'email_routing_catch_all_matcher.dart';

/// Input properties used for looking up and filtering EmailRoutingCatchAll resources.
class const EmailRoutingCatchAllState({
  /// List actions for the catch-all routing rule.
  final pulumi.Input<List<EmailRoutingCatchAllAction>?>? actions,

  /// Routing rule status.
  final pulumi.Input<bool?>? enabled,

  /// List of matchers for the catch-all routing rule.
  final pulumi.Input<List<EmailRoutingCatchAllMatcher>?>? matchers,

  /// Routing rule name.
  final pulumi.Input<String?>? name,

  /// Public tag (script_tag) of the Worker that owns this rule. Required when
  /// `source` is `wrangler`.
  final pulumi.Input<String?>? ownerWorkerTag,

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
            List<EmailRoutingCatchAllAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  EmailRoutingCatchAllAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'matchers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailRoutingCatchAllMatcher>,
            List<Map<String, dynamic>>
          >(
            matchers,
            (value) =>
                pulumi.Input.encodeList<
                  EmailRoutingCatchAllMatcher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'ownerWorkerTag': ?ownerWorkerTag,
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
            pulumi.decodeObjectList(value, EmailRoutingCatchAllAction.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      matchers: pulumi.decodeOptionalInput(
        map['matchers'],
        (value) =>
            pulumi.decodeObjectList(value, EmailRoutingCatchAllMatcher.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerWorkerTag: pulumi.decodeOptionalInput(
        map['ownerWorkerTag'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
