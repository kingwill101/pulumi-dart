// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_agent_blocking_rule_filter.dart';

/// {@template pulumi_index_get_user_agent_blocking_rule_get_user_agent_blocking_rule_args_doc}
/// Arguments for getUserAgentBlockingRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_agent_blocking_rule_get_user_agent_blocking_rule_args_doc}
class const GetUserAgentBlockingRuleArgs({
  final pulumi.Input<GetUserAgentBlockingRuleFilter?>? filter,

  /// The unique identifier of the User Agent Blocking rule.
  final pulumi.Input<String?>? uaRuleId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserAgentBlockingRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'uaRuleId': ?uaRuleId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetUserAgentBlockingRuleFilter.fromMap,
      ),
      uaRuleId: pulumi.decodeOptionalInput(
        map['uaRuleId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
