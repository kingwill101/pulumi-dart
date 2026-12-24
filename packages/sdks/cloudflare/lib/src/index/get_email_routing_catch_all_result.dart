// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_catch_all_action.dart';
import 'get_email_routing_catch_all_matcher.dart';

/// Result data returned by getEmailRoutingCatchAll.
class const GetEmailRoutingCatchAllResult({
  /// List actions for the catch-all routing rule.
  final List<GetEmailRoutingCatchAllAction>? actions,

  /// Routing rule status.
  final bool? enabled,

  /// Identifier.
  final String? id,

  /// List of matchers for the catch-all routing rule.
  final List<GetEmailRoutingCatchAllMatcher>? matchers,

  /// Routing rule name.
  final String? name,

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
            GetEmailRoutingCatchAllAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'id': ?id,
      'matchers': ?switch (matchers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailRoutingCatchAllMatcher,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'source': ?source,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailRoutingCatchAllAction.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchers: pulumi.decodeOptional(
        map['matchers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailRoutingCatchAllMatcher.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
