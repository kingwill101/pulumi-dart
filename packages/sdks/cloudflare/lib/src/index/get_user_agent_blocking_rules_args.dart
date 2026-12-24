// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_user_agent_blocking_rules_get_user_agent_blocking_rules_args_doc}
/// Arguments for getUserAgentBlockingRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_agent_blocking_rules_get_user_agent_blocking_rules_args_doc}
class const GetUserAgentBlockingRulesArgs({
  /// A string to search for in the description of existing rules.
  final pulumi.Input<String?>? description,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// When true, indicates that the rule is currently paused.
  final pulumi.Input<bool?>? paused,

  /// A string to search for in the user agent values of existing rules.
  final pulumi.Input<String?>? userAgent,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'userAgent': ?userAgent,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      userAgent: pulumi.decodeOptionalInput(
        map['userAgent'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
