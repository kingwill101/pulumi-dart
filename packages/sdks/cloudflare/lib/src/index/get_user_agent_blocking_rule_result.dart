// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_agent_blocking_rule_configuration.dart';
import 'get_user_agent_blocking_rule_filter.dart';

/// Result data returned by getUserAgentBlockingRule.
class const GetUserAgentBlockingRuleResult({
  /// The configuration object for the current rule.
  final GetUserAgentBlockingRuleConfiguration? configuration,

  /// An informative summary of the rule.
  final String? description,
  final GetUserAgentBlockingRuleFilter? filter,

  /// The unique identifier of the User Agent Blocking rule.
  final String? id,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "js*challenge", "managed*challenge".
  final String? mode,

  /// When true, indicates that the rule is currently paused.
  final bool? paused,

  /// The unique identifier of the User Agent Blocking rule.
  final String? uaRuleId,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration?.toMap(),
      'description': ?description,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'mode': ?mode,
      'paused': ?paused,
      'uaRuleId': ?uaRuleId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        GetUserAgentBlockingRuleConfiguration.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetUserAgentBlockingRuleFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      uaRuleId: pulumi.decodeOptional(map['uaRuleId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
